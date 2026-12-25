#!/usr/bin/env node
// Descarga un archivo público de Gofile (https://gofile.io/d/<code>).
//
// La API de listado de Gofile ahora es solo para cuentas Premium, así que aquí
// se abre la página con Playwright, se captura el enlace directo que la propia
// web recibe (eventos de red) y se descarga en streaming con las cookies de la
// sesión del navegador.
//
// Uso:
//   node scripts/gofile_download.mjs https://gofile.io/d/CUDbV7Jm original.ipa

import { chromium } from 'playwright';
import { createWriteStream, statSync } from 'node:fs';
import { pipeline } from 'node:stream/promises';
import { Readable } from 'node:stream';

const [, , pageUrl, output] = process.argv;

if (!pageUrl || !output) {
  console.error('Uso: node scripts/gofile_download.mjs <url> <salida>');
  process.exit(1);
}

const STORE_RE = /https:\/\/store[^"'\s\\]+gofile\.io\/download[^"'\s\\]+/;
const LINK_RE = /"link"\s*:\s*"(https:[^"]+)"/;

function clean(url) {
  return url.replace(/\\u002F/g, '/').replace(/\\\//g, '/');
}

function scan(value, found) {
  if (!found.value && typeof value === 'string') {
    const m = value.match(STORE_RE);
    if (m) found.value = clean(m[0]);
  } else if (value && typeof value === 'object') {
    for (const v of Object.values(value)) scan(v, found);
  }
  if (!found.value) {
    const text = JSON.stringify(value);
    if (text) {
      const m = text.match(LINK_RE);
      if (m) found.value = clean(m[1]);
    }
  }
}

async function main() {
  const browser = await chromium.launch();
  const context = await browser.newContext();
  const page = await context.newPage();
  const found = { value: null };

  page.on('response', async (response) => {
    const url = response.url();
    if (!url.includes('api.gofile.io/contents')) return;
    try {
      const body = await response.json();
      scan(body, found);
    } catch (error) {
      /* respuesta no JSON, se ignora */
    }
  });

  page.on('request', (request) => {
    const url = request.url();
    if (!found.value && STORE_RE.test(url) && request.method() === 'GET') {
      found.value = url;
    }
  });

  await page.goto(pageUrl, { waitUntil: 'domcontentloaded', timeout: 120000 });

  const deadline = Date.now() + 120000;
  while (!found.value && Date.now() < deadline) {
    const button = page.locator('button:has-text("Download")').first();
    if (await button.count()) {
      await button.click({ timeout: 5000 }).catch(() => {});
    }
    await page.waitForTimeout(2500);
  }

  if (!found.value) {
    await browser.close();
    throw new Error('No se encontró el enlace de descarga de Gofile');
  }

  console.log('Enlace directo: ' + found.value);

  const cookies = await context.cookies('https://gofile.io');
  const cookieHeader = cookies.map((c) => `${c.name}=${c.value}`).join('; ');
  const userAgent = await page.evaluate(() => navigator.userAgent);
  const baseHeaders = {
    Cookie: cookieHeader,
    Referer: pageUrl,
    'User-Agent': userAgent,
  };

  const attempts = 5;
  for (let attempt = 1; attempt <= attempts; attempt++) {
    let start = 0;
    try {
      start = statSync(output).size;
    } catch (error) {
      start = 0;
    }

    const headers = { ...baseHeaders };
    if (start > 0) headers.Range = `bytes=${start}-`;

    try {
      const response = await fetch(found.value, { headers });
      if ((!response.ok && response.status !== 206) || !response.body) {
        throw new Error('HTTP ' + response.status);
      }
      const append = start > 0 && response.status === 206;
      await pipeline(
        Readable.fromWeb(response.body),
        createWriteStream(output, { flags: append ? 'a' : 'w' })
      );
      await browser.close();
      console.log('Descargado: ' + output);
      return;
    } catch (error) {
      console.error(`Intento ${attempt}/${attempts} fallido: ${error.message}`);
      if (attempt === attempts) {
        await browser.close();
        throw error;
      }
      await page.waitForTimeout(3000);
    }
  }
}

main().catch((error) => {
  console.error(error);
  process.exit(1);
});

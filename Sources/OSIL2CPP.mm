#import <Foundation/Foundation.h>
#import <dlfcn.h>
#import <stdint.h>
#import <stdlib.h>
#import <string.h>

#import "OSIL2CPP.h"
#import "Generated/GameNames.h"

namespace {

typedef struct {
    void *(*domain_get)(void);
    void **(*domain_get_assemblies)(void *, size_t *);
    void *(*assembly_get_image)(void *);
    void *(*class_from_name)(void *, const char *, const char *);
    void *(*class_get_field_from_name)(void *, const char *);
    size_t (*field_get_offset)(void *);
    void *(*class_get_method_from_name)(void *, const char *, int);
    void *(*resolve_icall)(const char *);
    const char *(*class_get_name)(void *);
    size_t (*image_get_class_count)(void *);
    void *(*image_get_class)(void *, size_t);
    void *(*class_get_type)(void *);
    void *(*type_get_object)(void *);
    void *(*class_get_parent)(void *);
    bool (*class_is_subclass_of)(void *, void *, bool);
    void *(*object_get_class)(void *);
    uint32_t (*array_length)(void *);
    void *(*string_new)(const char *);
    void *(*field_get_type)(void *);
    const char *(*type_get_name)(const void *);
    bool ready;
} OSApi;

OSApi gApi = {};

bool resolveApi(void) {
    if (gApi.ready) return true;

    void *handle = RTLD_DEFAULT;
    gApi.domain_get = (void *(*)(void))dlsym(handle, "il2cpp_domain_get");
    gApi.domain_get_assemblies = (void **(*)(void *, size_t *))dlsym(handle, "il2cpp_domain_get_assemblies");
    gApi.assembly_get_image = (void *(*)(void *))dlsym(handle, "il2cpp_assembly_get_image");
    gApi.class_from_name = (void *(*)(void *, const char *, const char *))dlsym(handle, "il2cpp_class_from_name");
    gApi.class_get_field_from_name = (void *(*)(void *, const char *))dlsym(handle, "il2cpp_class_get_field_from_name");
    gApi.field_get_offset = (size_t(*)(void *))dlsym(handle, "il2cpp_field_get_offset");
    gApi.class_get_method_from_name = (void *(*)(void *, const char *, int))dlsym(handle, "il2cpp_class_get_method_from_name");
    gApi.resolve_icall = (void *(*)(const char *))dlsym(handle, "il2cpp_resolve_icall");
    gApi.class_get_name = (const char *(*)(void *))dlsym(handle, "il2cpp_class_get_name");
    gApi.image_get_class_count = (size_t(*)(void *))dlsym(handle, "il2cpp_image_get_class_count");
    gApi.image_get_class = (void *(*)(void *, size_t))dlsym(handle, "il2cpp_image_get_class");
    gApi.class_get_type = (void *(*)(void *))dlsym(handle, "il2cpp_class_get_type");
    gApi.type_get_object = (void *(*)(void *))dlsym(handle, "il2cpp_type_get_object");
    gApi.class_get_parent = (void *(*)(void *))dlsym(handle, "il2cpp_class_get_parent");
    gApi.class_is_subclass_of = (bool (*)(void *, void *, bool))dlsym(handle, "il2cpp_class_is_subclass_of");
    gApi.object_get_class = (void *(*)(void *))dlsym(handle, "il2cpp_object_get_class");
    gApi.array_length = (uint32_t(*)(void *))dlsym(handle, "il2cpp_array_length");
    gApi.string_new = (void *(*)(const char *))dlsym(handle, "il2cpp_string_new");
    gApi.field_get_type = (void *(*)(void *))dlsym(handle, "il2cpp_field_get_type");
    gApi.type_get_name = (const char *(*)(const void *))dlsym(handle, "il2cpp_type_get_name");

    gApi.ready = gApi.domain_get && gApi.domain_get_assemblies && gApi.assembly_get_image &&
                 gApi.class_from_name && gApi.class_get_field_from_name && gApi.field_get_offset &&
                 gApi.class_get_method_from_name && gApi.class_get_name;
    if (!gApi.ready) {
        static bool logged = false;
        if (!logged) {
            logged = true;
            NSLog(@"[OneState] il2cpp símbolos: domain=%d assemblies=%d image=%d class=%d field=%d offset=%d method=%d icall=%d name=%d",
                  gApi.domain_get != NULL, gApi.domain_get_assemblies != NULL, gApi.assembly_get_image != NULL,
                  gApi.class_from_name != NULL, gApi.class_get_field_from_name != NULL,
                  gApi.field_get_offset != NULL, gApi.class_get_method_from_name != NULL,
                  gApi.resolve_icall != NULL, gApi.class_get_name != NULL);
        }
    }
    return gApi.ready;
}

size_t assemblyCount(void) {
    if (!resolveApi()) return 0;
    void *domain = gApi.domain_get();
    if (!domain) return 0;
    size_t count = 0;
    gApi.domain_get_assemblies(domain, &count);
    return count;
}

void **assemblyImages(size_t *outCount) {
    if (!resolveApi()) return NULL;
    void *domain = gApi.domain_get();
    if (!domain) return NULL;
    size_t count = 0;
    void **assemblies = gApi.domain_get_assemblies(domain, &count);
    if (!assemblies || count == 0) return NULL;

    static void **cache = NULL;
    static size_t cacheCount = 0;
    if (cache && cacheCount == count) {
        if (outCount) *outCount = cacheCount;
        return cache;
    }
    if (cache) free(cache);
    cache = (void **)calloc(count, sizeof(void *));
    if (!cache) return NULL;
    size_t found = 0;
    for (size_t i = 0; i < count; i++) {
        void *image = gApi.assembly_get_image(assemblies[i]);
        if (image) cache[found++] = image;
    }
    cacheCount = found;
    if (outCount) *outCount = cacheCount;
    return cache;
}

int candidateCount(const char *const *candidates) {
    if (!candidates) return 0;
    int count = 0;
    while (candidates[count]) count++;
    return count;
}

}  // namespace

extern "C" bool os_il2cpp_available(void) {
    return resolveApi() && assemblyCount() > 0;
}

extern "C" int os_il2cpp_assembly_count(void) {
    return (int)assemblyCount();
}

extern "C" void *os_il2cpp_class_from_name(const char *namespaze, const char *name) {
    if (!resolveApi() || !name) return NULL;
    size_t count = 0;
    void **images = assemblyImages(&count);
    if (!images) return NULL;
    const char *ns = namespaze ? namespaze : "";
    for (size_t i = 0; i < count; i++) {
        void *klass = gApi.class_from_name(images[i], ns, name);
        if (klass) return klass;
    }
    return NULL;
}

extern "C" void *os_il2cpp_class_any_namespace(const char *name) {
    if (!resolveApi() || !name) return NULL;

    // Un candidato puede venir como "Espacio.Nombre|Clase" desde GameNames.h.
    const char *bar = strchr(name, '|');
    if (bar) {
        char ns[320];
        size_t len = (size_t)(bar - name);
        if (len >= sizeof(ns)) len = sizeof(ns) - 1;
        memcpy(ns, name, len);
        ns[len] = '\0';
        return os_il2cpp_class_from_name(ns, bar + 1);
    }

    // Las clases de Unity y de sistema viven en estos espacios de nombres.
    static const char *const namespaces[] = {
        "", "UnityEngine", "UnityEngine.Rendering", "UnityEngine.Rendering.Universal",
        "UnityEngine.UI", "UnityEngine.Events", "UnityEngine.SceneManagement",
        "UnityEngine.TextCore.Text", "System", "System.Collections",
        "System.Collections.Generic", "TMPro", NULL
    };
    for (int i = 0; namespaces[i]; i++) {
        void *klass = os_il2cpp_class_from_name(namespaces[i], name);
        if (klass) return klass;
    }

    // Como último recurso, recorrer todas las clases de cada imagen.
    if (!gApi.image_get_class_count || !gApi.image_get_class) return NULL;
    size_t count = 0;
    void **images = assemblyImages(&count);
    if (!images) return NULL;
    for (size_t i = 0; i < count; i++) {
        size_t classCount = gApi.image_get_class_count(images[i]);
        for (size_t j = 0; j < classCount; j++) {
            void *candidate = gApi.image_get_class(images[i], j);
            if (!candidate) continue;
            const char *candidateName = gApi.class_get_name(candidate);
            if (candidateName && strcmp(candidateName, name) == 0) {
                return candidate;
            }
        }
    }
    return NULL;
}

extern "C" void *os_il2cpp_class_from_candidates(const char *const *candidates) {
    if (!candidates) return NULL;
    for (int i = 0; candidates[i]; i++) {
        void *klass = os_il2cpp_class_any_namespace(candidates[i]);
        if (klass) return klass;
    }
    return NULL;
}

extern "C" long os_il2cpp_field_offset(void *klass, const char *fieldName) {
    if (!resolveApi() || !klass || !fieldName) return -1;
    void *field = gApi.class_get_field_from_name(klass, fieldName);
    if (!field) return -1;
    return (long)gApi.field_get_offset(field);
}

extern "C" void *os_il2cpp_method_from_name(void *klass, const char *methodName, int argCount) {
    if (!resolveApi() || !klass || !methodName) return NULL;
    return gApi.class_get_method_from_name(klass, methodName, argCount);
}

extern "C" void *os_il2cpp_method_pointer(void *klass, const char *methodName, int argCount) {
    void *method = os_il2cpp_method_from_name(klass, methodName, argCount);
    if (!method) return NULL;
    // El primer campo de MethodInfo es el puntero de código.
    return *(void **)method;
}

extern "C" void *os_il2cpp_resolve_icall(const char *name) {
    if (!resolveApi() || !name) return NULL;
    return gApi.resolve_icall(name);
}

extern "C" const char *os_il2cpp_class_name(void *klass) {
    if (!resolveApi() || !klass) return NULL;
    return gApi.class_get_name(klass);
}

extern "C" void *os_il2cpp_type_object(void *klass) {
    if (!resolveApi() || !klass || !gApi.class_get_type || !gApi.type_get_object) return NULL;
    void *type = gApi.class_get_type(klass);
    if (!type) return NULL;
    return gApi.type_get_object(type);
}

extern "C" void *os_il2cpp_class_parent(void *klass) {
    if (!resolveApi() || !klass || !gApi.class_get_parent) return NULL;
    return gApi.class_get_parent(klass);
}

extern "C" bool os_il2cpp_class_is_subclass(void *klass, void *parent) {
    if (!resolveApi() || !klass || !parent || !gApi.class_is_subclass_of) return false;
    return gApi.class_is_subclass_of(klass, parent, false);
}

extern "C" void *os_il2cpp_object_class(void *object) {
    if (!resolveApi() || !object || !gApi.object_get_class) return NULL;
    return gApi.object_get_class(object);
}

extern "C" int os_il2cpp_array_length(void *array) {
    if (!array) return 0;
    if (resolveApi() && gApi.array_length) {
        return (int)gApi.array_length(array);
    }
    // Il2CppArray: cabecera de 16 bytes, bounds (8) y max_length en 24.
    return *(int32_t *)((char *)array + 24);
}

extern "C" void *os_il2cpp_array_get(void *array, int index) {
    int length = os_il2cpp_array_length(array);
    if (length <= 0 || index < 0 || index >= length) return NULL;
    // En arrays de referencias los elementos empiezan tras 32 bytes de cabecera.
    return *(void **)((char *)array + 32 + (size_t)index * sizeof(void *));
}

extern "C" void *os_il2cpp_string_new(const char *utf8) {
    if (!resolveApi() || !utf8 || !gApi.string_new) return NULL;
    return gApi.string_new(utf8);
}

extern "C" void *os_il2cpp_field_from_name(void *klass, const char *name) {
    if (!resolveApi() || !klass || !name) return NULL;
    return gApi.class_get_field_from_name(klass, name);
}

extern "C" const char *os_il2cpp_field_type_name(void *field) {
    if (!resolveApi() || !field || !gApi.field_get_type || !gApi.type_get_name) return NULL;
    const void *type = gApi.field_get_type(field);
    if (!type) return NULL;
    return gApi.type_get_name(type);
}

static void logCategory(const char *label, const char *const *candidates) {
    int total = candidateCount(candidates);
    NSString *category = [NSString stringWithUTF8String:label];
    if (total == 0) {
        NSLog(@"[OneState] %@: sin candidatos en GameNames.h", category);
        return;
    }
    void *klass = os_il2cpp_class_from_candidates(candidates);
    if (klass) {
        const char *found = os_il2cpp_class_name(klass);
        NSString *foundName = found ? [NSString stringWithUTF8String:found] : @"?";
        NSLog(@"[OneState] %@: %@ (de %d candidatos)", category, foundName, total);
    } else {
        NSLog(@"[OneState] %@: ninguna de las %d clases candidatas existe en este binario", category, total);
    }
}

extern "C" void os_il2cpp_log_status(void) {
    if (!os_il2cpp_available()) {
        NSLog(@"[OneState] il2cpp no disponible todavía (UnityFramework sin cargar o símbolos no exportados)");
        return;
    }
    NSLog(@"[OneState] il2cpp listo: %d ensamblados", os_il2cpp_assembly_count());
    logCategory("Player", OSPlayerClassNames);
    logCategory("Vehicle", OSVehicleClassNames);
    logCategory("Camera", OSCameraClassNames);
    logCategory("Weapon", OSWeaponClassNames);
    logCategory("Health", OSHealthClassNames);
    logCategory("Money", OSMoneyClassNames);
    logCategory("Account", OSAccountClassNames);
    logCategory("Ban", OSBanClassNames);
}

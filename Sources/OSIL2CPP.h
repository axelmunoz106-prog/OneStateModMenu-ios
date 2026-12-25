#ifndef OS_IL2CPP_H
#define OS_IL2CPP_H

#include <stdbool.h>
#include <stddef.h>

#ifdef __cplusplus
extern "C" {
#endif

/// Resuelve los símbolos de il2cpp de UnityFramework con dlsym.
/// Devuelve false si Unity todavía no los ha cargado.
bool os_il2cpp_available(void);

/// Escribe en el log si il2cpp está listo y qué clases candidatas encuentra.
void os_il2cpp_log_status(void);

/// Busca una clase por espacio de nombres y nombre.
void *os_il2cpp_class_from_name(const char *namespaze, const char *name);

/// Busca una clase por nombre recorriendo los espacios de nombres.
void *os_il2cpp_class_any_namespace(const char *name);

/// Prueba una lista de nombres candidatos (terminada en NULL) hasta dar con una
/// clase que exista.
void *os_il2cpp_class_from_candidates(const char *const *candidates);

/// Desplazamiento del campo dentro del objeto, o -1 si no existe.
long os_il2cpp_field_offset(void *klass, const char *fieldName);

/// Método de la clase (MethodInfo*) o NULL.
void *os_il2cpp_method_from_name(void *klass, const char *methodName, int argCount);

/// Puntero de código del método o NULL.
void *os_il2cpp_method_pointer(void *klass, const char *methodName, int argCount);

/// Resuelve una función interna de Unity por su nombre (icall).
void *os_il2cpp_resolve_icall(const char *name);

/// Nombre de la clase y número de ensamblados cargados.
const char *os_il2cpp_class_name(void *klass);
int os_il2cpp_assembly_count(void);

/// Objeto System.Type de una clase (para Object.FindObjectsOfType).
void *os_il2cpp_type_object(void *klass);

/// Herencia de clases y clases de un objeto.
void *os_il2cpp_class_parent(void *klass);
bool os_il2cpp_class_is_subclass(void *klass, void *parent);
void *os_il2cpp_object_class(void *object);

/// Arrays de il2cpp (listas devueltas por los métodos del juego).
int os_il2cpp_array_length(void *array);
void *os_il2cpp_array_get(void *array, int index);

/// Crea una cadena administrada de il2cpp a partir de UTF-8.
void *os_il2cpp_string_new(const char *utf8);

/// Campo por nombre y nombre del tipo del campo ("System.Single", etc.).
void *os_il2cpp_field_from_name(void *klass, const char *name);
const char *os_il2cpp_field_type_name(void *field);

/// Puntero al campo de un objeto a partir de su desplazamiento.
static inline void *os_il2cpp_field_ptr(void *object, long offset) {
    if (!object || offset < 0) return NULL;
    return (void *)((char *)object + offset);
}

#ifdef __cplusplus
}
#endif

#endif

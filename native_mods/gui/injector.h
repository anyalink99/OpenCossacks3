// injector.h — поиск cossacks.exe и инжект DLL через CreateRemoteThread.
//
// Адаптация loader/loader.cpp под GUI: возвращает успех/ошибку
// текстом в err_buf вместо printf'а в stdout.

#pragma once

#include <windows.h>
#include <stddef.h>

namespace injector {

// Возвращает PID процесса по имени (case-insensitive). 0 = не найден.
DWORD find_pid_by_name(const char *exe_name);

// True only while this exact PID still belongs to the requested executable.
bool is_process_named(DWORD pid, const char *exe_name);

// Возвращает PID cossacks.exe или 0 если игра не запущена.
inline DWORD find_cossacks_pid() { return find_pid_by_name("cossacks.exe"); }

// Инжектит DLL в процесс. Возврат: true = инжект ОК.
// При failure пишет человекочитаемое сообщение в err_buf.
bool inject_dll(DWORD pid, const char *dll_path,
                 char *err_buf, size_t err_buf_len);

// Проверяет, загружена ли DLL с базовым именем (например "c3patch.dll")
// в процесс. Полезно для status-bar'а: "host injected" / "not injected".
bool is_dll_loaded(DWORD pid, const char *dll_basename);

// Checks module basenames by case-insensitive prefix. Used to avoid loading a
// second controller build into a process that already contains another one.
bool is_dll_loaded_prefix(DWORD pid, const char *dll_prefix);

}  // namespace injector

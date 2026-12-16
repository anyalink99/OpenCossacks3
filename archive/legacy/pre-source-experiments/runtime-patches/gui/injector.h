// injector.h - locate cossacks.exe and inject a DLL via CreateRemoteThread.
//
// GUI adaptation of loader/loader.cpp: reports success/error text into
// err_buf instead of printing to stdout.

#pragma once

#include <windows.h>
#include <stddef.h>

namespace injector {

// Returns PID of process matching exe_name (case-insensitive), or 0 if not found.
DWORD find_pid_by_name(const char *exe_name);

// True only while this exact PID still belongs to the requested executable.
bool is_process_named(DWORD pid, const char *exe_name);

// Returns PID of cossacks.exe or 0 if the game is not running.
inline DWORD find_cossacks_pid() { return find_pid_by_name("cossacks.exe"); }

// Injects a DLL into the target process. Returns true on success.
// On failure writes a human-readable error message to err_buf.
bool inject_dll(DWORD pid, const char *dll_path,
                 char *err_buf, size_t err_buf_len);

// Checks whether a DLL with the given basename (e.g. "c3patch.dll") is
// loaded in the process. Used by the status bar: "host injected" / "not injected".
bool is_dll_loaded(DWORD pid, const char *dll_basename);

// Checks module basenames by case-insensitive prefix. Used to avoid loading a
// second controller build into a process that already contains another one.
bool is_dll_loaded_prefix(DWORD pid, const char *dll_prefix);

}  // namespace injector

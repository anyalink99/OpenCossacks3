#pragma once

#include <cstdarg>

namespace RuntimeLog {

enum class Level : int {
    Off = 0,
    Error = 1,
    Warn = 2,
    Info = 3,
    Debug = 4,
    Trace = 5,
};

enum class Fix : int {
    RefreshRate,
    MinimizedHostLag,
    MultipleInstances,
    Anticheat,
};

// [Logging] Level is the default. Core controls the startup entry independently.
// Per-fix keys use Inherit by default.
Level ParseLevel(const char* value);
Level ResolveLevel(Level global, const char* overrideValue);
bool Allows(Level configured, Level message);
bool Enabled(Level message);
bool Enabled(Fix fix, Level message);
// Reads [Features] ScriptModule (default: 1).
bool ScriptModuleEnabled();
// Creates a fresh per-process log and writes the startup, fixes, and features
// entries if Core allows Info. A later enabled write also initializes the log.
void Start();
void Write(Level message, const char* format, ...);
void WriteV(Level message, const char* format, va_list args);
void Write(Fix fix, Level message, const char* format, ...);
void WriteV(Fix fix, Level message, const char* format, va_list args);

} // namespace RuntimeLog

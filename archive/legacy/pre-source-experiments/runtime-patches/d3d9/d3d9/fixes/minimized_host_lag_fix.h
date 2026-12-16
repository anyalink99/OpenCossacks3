#pragma once

#include <cstdint>

using MinimizedHostLagLog = void (*)(const char* format, ...);

// The proxy starts a short bootstrap worker outside the loader lock. The
// installed call-site hooks and window subclass live for the process lifetime.
void StartMinimizedHostLagFixModule();

bool StartMinimizedHostLagFix(uintptr_t exeBase, uint32_t imageSize,
                              bool enabled, uint32_t minimizedShadowHz,
                              MinimizedHostLagLog log);
void SetMinimizedHostLagWindowMinimized(bool minimized);

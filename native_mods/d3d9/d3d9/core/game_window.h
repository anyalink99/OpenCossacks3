#pragma once

#define WIN32_LEAN_AND_MEAN
#include <Windows.h>

// Returns the selected top-level game window, or nullptr until it exists.
HWND FindGameMainWindow();

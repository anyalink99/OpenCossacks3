#pragma once

#include <string>

// Blocks the calling game thread until Continue is chosen; Exit ends the process.
void ShowScriptErrorWindow(const std::string& error, const std::string& context,
                           int selectionStart, int selectionEnd);

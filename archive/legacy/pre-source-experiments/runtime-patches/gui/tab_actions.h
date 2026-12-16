// tab_actions.h - "Actions" UI tab. One-shot operation buttons:
// inject c3patch.dll, force-flush DebugDraw/Text, open log/ini in Explorer.

#pragma once

namespace tab_actions {

void init(const char *host_dll_path, const char *ini_path);
void draw();

}  // namespace tab_actions

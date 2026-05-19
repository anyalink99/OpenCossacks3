// tab_actions.h — UI «Действия». Кнопки одноразовых операций:
// инжект c3patch.dll, force-flush DebugDraw/Text, open log/ini в проводнике.

#pragma once

namespace tab_actions {

void init(const char *host_dll_path, const char *ini_path);
void draw();

}  // namespace tab_actions

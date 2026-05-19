// tab_plugins.h — UI «Плагины». Schema-driven: для каждого плагина
// захардкожен список полей с типом и подписями, draw() рендерит
// collapsible-секцию с checkbox'ом + контролами по типу поля.
// Auto-save в INI при IsItemDeactivatedAfterEdit (т.е. когда юзер
// отпускает slider / клавишу).

#pragma once

namespace tab_plugins {

void init();   // загрузить текущие значения из INI
void draw();   // ImGui draw call

}  // namespace tab_plugins

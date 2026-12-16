// tab_plugins.h - "Plugins" UI tab. Schema-driven: renders a collapsible
// section with checkbox + typed controls for each plugin's fields.
// Auto-saves to INI on IsItemDeactivatedAfterEdit (when the user releases
// a slider or finishes editing).

#pragma once

namespace tab_plugins {

void init();   // load current values from INI
void draw();   // ImGui draw call

}  // namespace tab_plugins

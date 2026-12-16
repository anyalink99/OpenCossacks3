// tab_scripts.h - Inline DWS Pascal script editor.
// Multiline editor + Run button. On Run, writes code to dist/inline_script.dws;
// host picks it up and evaluates via safe_eval. Output goes to c3patch.log
// (visible in the Log tab).

#pragma once

namespace tab_scripts {

void init(const char *dist_dir);
void draw();

}  // namespace tab_scripts

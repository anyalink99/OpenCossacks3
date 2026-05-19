// tab_scripts.h — Inline DWS-pascal script editor.
// Multiline editor + Run button. На Run пишем код в dist/inline_script.dws,
// host подхватывает и eval'ит через safe_eval. Output идёт в c3patch.log
// (видно в Лог-вкладке).

#pragma once

namespace tab_scripts {

void init(const char *dist_dir);
void draw();

}  // namespace tab_scripts

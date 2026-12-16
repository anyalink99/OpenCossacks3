// tab_log.h - "Log" UI tab. Live tail of c3patch.log with per-plugin filter.

#pragma once

namespace tab_log {

void init(const char *log_path);
void draw();
void shutdown();

}  // namespace tab_log

// tab_log.h — UI «Лог». Live tail c3patch.log с фильтром по плагину.

#pragma once

namespace tab_log {

void init(const char *log_path);
void draw();
void shutdown();

}  // namespace tab_log

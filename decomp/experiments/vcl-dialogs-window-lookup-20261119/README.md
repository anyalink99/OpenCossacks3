# Общие диалоги и поиск окон VCL

В локальный Pascal-проект включены `Dialogs.DialogHook`, `ExplorerHook`, `CallDefWndProc`, `TCommonDialog.MessageHook`, `Controls.FindControl` и `IsDelphiHandle`. Шесть функций занимают 519 уникальных байтов. [Доказательство](proof.json) · [Отбор](forecast.json)

Диалоговые обработчики заимствуют текущий `TCommonDialog`, передают управление прежней оконной процедуре и обслуживают зарегистрированные сообщения. Свидетельство сверяет сохранение `Self` в `TaskModalDialog`, чтение той же ячейки в обоих callbacks и инициализацию `HelpMsg`, `FindMsg` и `WndProcPtrAtom` через Win32 в обоих образах. Controls проверяет дескрипторы и возвращает заимствованную ссылку. Нативные адреса состояния и инициализация остаются зависимостями. `TFindDialog.MessageHook` и `TWinControl.CreateSubClass` остались за границей доказанного слоя из-за дополнительных операндов.

Свежий `verify.py` через guarded run проверяет CFG, ABI, relocation и побайтовый replay на одном DLL/MAP. Для проверки правки требуются рабочая копия [Pascal-проекта](../../recovered/README.md), полный образ и запуск принадлежащего участнику процесса с вызовом обычного, файлового и справочного диалогов. Source-edit и GUI остаются отдельными этапами.

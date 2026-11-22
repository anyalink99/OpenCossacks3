# RegExpr, GLScene и Delphi RTL/VCL

36 claims покрывают 10 544 байта 62 тел и 2 879 байт данных. Пакет объединяет восемь локальных веток. Исходники, MAP и proof каждой партии сохранены в `decomp/recovered` и `decomp/experiments`. Сборка RegExpr использует доказанные поля `source_typed_fields` и `source_strings`. Delphi VCL и RTL используют отдельные блоки таблиц с доказанными смещениями и ширинами. Два слота UTF-8 System заменяют соответствующие слоты stock DCU.

Для полной проверки используйте `runner.py validate --claim UUID --storage PATH --cache PATH --workers 4` в клоне интегратора. Размещайте хранилище и кэш внутри клона. Checkpoint проверяет свежие verifiers из ledger, сохранность принятых входов, побайтовый эталон EXE и карту покрытия. Отдельная проверка `test_transition.py` заменяет байты шаблона и проверяет точный прирост данных при неизменных телах Pascal.

Для правок используйте соответствующий Pascal-носитель с указанными unit и MAP из proof модуля, затем соберите `python decomp/decomp.py mixed build --project recovered --allow-changes`. Для изменений ABI, виртуальных слотов, владения managed-данными и Delphi startup-таблиц обновите контракт и конкретный proof. Проверки правок и поведения в игре для объединённой партии ожидаются.

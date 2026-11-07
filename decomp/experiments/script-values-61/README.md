# Script values61: полные исходники, ABI и проверяемая правка

Приняты **816 новых тел /50 261 indexed +86 outside-index =50 347 full bytes**:
755 script API и61 связанных native value service. Исходники установлены в
основной `recovered/project.json`. [API, типы и владение](../../recovered/pascal-script-values/README.md).
Существующий stock RTL/DCU `Classes.TCollection.GetCount` исключён: его7 байт
не дают прироста и не создают второй main output range.

Уникальное покрытие: **528 909 →579 170 /2 997 258**, то есть
**17,646428836% →19,323328189% (+1,676899353 п.п.)**. Всего5 821 полное
Pascal-тело /591 605 full bytes, из которых12 435 вне фиксированного индекса.
Main содержит5 741 тело /574 344 indexed /586 779 full bytes =19,162314355%.
Знаменатель, старые checkers и исторические frozen artifacts сохранены.

## Доказательства

- `build.py` заново компилирует фактические Pascal-файлы. Native index,
  полные MAP/CFG bounds, scalar-SEH1, relocation bindings и `prove_body`
  проверяются неизменными профилями. Никакие carrier, VMT, marker/data table,
  stub, ASM или повторный DCU entry не получают source credit.
- `verify.py` проверяет независимые исходные объявления755 script API,
  исходные registration-pointer sites, borrowed VMT slots, все field layouts,
  отсутствие пересечений с accepted ledger и каждым существующим main layer.
- **4 952 отрицательных проверки**: truncation, opcode/native opcode,
  MAP cut, удалённый RET с обязательным полным byte proof, повреждённые targets,
  SEH frame count/tail, чужой segment и повторная stock-RTL identity.
- **1 777 owned Win32 CPU checks**, включая1 270 layout checks. Три script API
  проверяются на обычном пути, missing owner и callback exception; возврат строк
  имеет настоящий caller scope. Два native enum-name API проверяют собственные
  строки, младшие ordinal bits и восстановление refcounts.
- Сохранённая Ghidra-база дала четыре совпавшие32-байтовые выборки. Selected
  decompile entry недоступен; повторного анализа базы не было. Это ограничение
  записано в `provenance.json`, а не заменено заявлением об успешном decompile.

`proof.json` содержит полный положительный/отрицательный отчёт;
`inputs-sha256.json` — фактические новые и неизменные транзитивные входы.
Обычный и mapped edit demos используют отдельные owned workspaces и locks:
`values61-edit` и `values61-mapped-edit`. Поэтому обязательные параллельные
свежие проверки не конкурируют за один изменяемый проект; timeout cache54
и проверки обоих frozen результатов сохраняются без изменений.
Классификация existing main targets — snapshot принятия, чтобы последующие
непересекающиеся восстановления не переписывали исторический отчёт. Live
проверка main-overlap остаётся обязательной.

## Pascal → полный EXE → поведение

`edit_demo.py` меняет только guard `Input0<0` → `Input0<=0` у
`GetLightPatternID`: индекс0 получает пустую строку. Baseline имеет исходные
5 768 048 байт и SHA256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
Edited EXE отличается одним `JL` → `JLE`; SHA256
`014183b5a908f7946653b2bba0a6414847e9b2b5427e350fe77745f6a054045c`.
Поведенческая fixture повторно компилирует изменённый Pascal и проверяет
обновлённые ожидания, layouts и неизменный String cleanup.

`mapped_edit.py` дополнительно запускает **настоящие101 байт getter из каждого
полного EXE** в двух owned процессах: **540 baseline /492 edited CPU checks**,
48 →32 item lookups. Строго проверены отсутствие абсолютных relocations/data
операндов, замкнутые branch bounds и ровно пять разрешённых call targets.
Пять callback-границ заменяются только в owned memory, выбранное тело остаётся
неизменным до/после исполнения. Файлы EXE проверяются по SHA и не патчатся.
Остальная mapped image не объявляется rebased/executable; PE entry, imports
initialization, игровая VM и native owning objects не запускаются.

`edit-demo.json` и `mapped-edit-demo.json` не добавляют покрытие повторно.
При проверке они воспроизводятся свежими командами. Installed game, Steam,
mods, profile и assets не изменяются; natural frames/rendering не доказаны.

Все candidate/survey claims этой порции освобождены. Точный full-range claim
оставлен для локальной передачи. Исходные коммиты не пушатся в origin; main не меняется.
Следующий связанный фронтир — managed state/collection iteration и сложные
state logic routines. Scripting, GUI, группы и native VM остаются незавершёнными.

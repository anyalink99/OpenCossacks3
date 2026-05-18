# starting_resources/ — Phase 2 mod (PARTIAL)

Попытка №1 native-мода: умножить стартовые ресурсы игрока на 10×.
**Не работает для random maps** — объяснение ниже. Хук-механизм
полностью валидирован (DLL грузится, байты патчатся, jmp в нашу
функцию построен) — но выбранная функция-цель не на правильном
codepath'е для random maps.

## Что хукнуто

`ParserGetIntValueByKeyByHandle(parser: Integer, akey: String): Integer`
@ `0x006eabd4` (см. [decompiled/parser/get.c](../../decompiled/parser/get.c)).

5-байтный relative jmp поверх первых 5 байт пролога + 2 nop'а чтобы
полностью перекрыть инструкцию `mov ebx, [ebp+8]`. Trampoline
аллоцируется в RWX-памяти, содержит скопированный 7-байтный пролог +
jmp обратно на `target+7`.

Логика хука: если `akey` ∈ {food, wood, stone, gold, iron, coal},
возвращаем `orig × 10`, иначе passthrough.

## Почему НЕ работает на random maps

Random map стартует через `data/scripts/common.inc/initmapgen.inc`,
который раздаёт ресурсы **bytecode-литералом** в case-statement:

```pascal
case gMap.settings.gen.resourcestart of
   0: _res_SetResToPlayerByIndex(i, j, 1000);
   1: _res_SetResToPlayerByIndex(i, j, 4000);
   2: _res_SetResToPlayerByIndex(i, j, 5000);   // дефолт «Тысячи»
   ...
```

`_res_SetResToPlayerByIndex` — **Pascal-скрипт-процедура** (не native),
а число `5000` — литерал в DWS-bytecode. Никакой native-функции с
именем 'food'/'wood'/etc. на этом пути не зовётся.

`ParserGetIntValueByKeyByHandle` с ключами 'food'/'wood' зовётся
ТОЛЬКО из `dogenerate.inc` для **scenarios** с явным `addresources`
блоком в starting setting. Random maps до этой ветки не доходят.

Эмпирически: 5 минут активного матча в random map, `g_call_count = 0`
в hook'е (heartbeat-thread проверял каждую секунду до зависания —
см. ниже про file-lock issue).

## Lessons learned

### Steam-mutex blocks `inject.py` для уже запущенной игры

Cossacks через Steam держит mutex на одиночный процесс. Если
`CreateProcess(cossacks.exe)` запускать когда игра уже работает —
spawned stub-процесс мгновенно умирает (mutex check), Windows
переключает фокус на старое окно. Наша DLL загружается в умирающий
stub, hook ставится в его memory — но stub помирает и реальная игра
остаётся нетронутой. Видимый side effect: пользователю кажется что
ничего не произошло (просто alt-tab на старое окно).

Решение: [hello_inject/attach.py](../hello_inject/attach.py) —
ищет PID работающего cossacks через Toolhelp32 и инжектит в него
напрямую через `OpenProcess` + `WriteProcessMemory` +
`CreateRemoteThread(LoadLibraryA)`. Используется когда игра уже запущена.

### `CreateThread` ломает CRT в /MT static-linked DLL

Heartbeat-thread, созданный через `CreateThread`, не может безопасно
вызывать CRT-функции (`fopen_s` и т. д.) с `/MT` линковкой — CRT
per-thread state не инициализируется. Замена на `_beginthreadex`
исправляет это; впрочем, log_line всё равно зависал после 2-3
вызовов, причина не доисследована (возможно file-lock interaction
с tail -F или что-то с самим DLL lifecycle в attached процессе).

### Native-RE-карта (Ghidra named_functions.json) корректна

Pass-2 Ghidra-скрипт правильно находит зарегистрированный native-указатель
через паттерн `MOV ECX, <code_addr>; MOV EDX, <signature>; CALL [ESI+0x30]`.
То есть когда DWS зовёт named-функцию, она действительно идёт на
указанный адрес — хук бы сработал, если бы функция реально вызывалась.

### `_player_*`, `_res_*` и т. п. — это скрипт-процедуры, не native

Несмотря на названия с подчёркиванием (как у Delphi RTL), функции типа
`_res_AddResToPlayerByIndex`, `_player_GetOrCreateGamePlayerByIndex` —
это **Pascal-процедуры в скриптах** (`data/scripts/lib/*.script`),
скомпилированные в DWS-bytecode. Они НЕ являются native-функциями и
их нельзя хукнуть JMP-патчем в `cossacks.exe`. Native-уровневые хуки
доступны только для функций, зарегистрированных через DWS-API
(их 4 856 штук, список в `derived/named_functions.json`).

## Что делать дальше (план на след. сессию)

Чтобы реально модифицировать стартовые ресурсы random map, нужно
одно из трёх:

1. **Патч bytecode-литерала 5000 в DWS constants pool в памяти.**
   После компиляции скрипта (`initmapgen.inc`), литералы 1000/4000/
   5000/10000/... лежат в каком-то buffer'е в памяти. Найти их сканом
   + заменить. Требует понимания DWS-bytecode формата (см.
   bitbucket.org/egrange/dwscript).

2. **DWS Eval API из нашей DLL.** Native-функция, эвалюирующая
   произвольный pascal-скрипт в активном context'е. Должна
   существовать в `cossacks.exe` (DWS её предоставляет). Найти, хукнуть
   game-start event, после него вызвать Eval с скриптом
   `gPlayer[0].setres[gc_resource_type_gold] := not 999999;`.

3. **Хук на нативу из критического пути random map setup.**
   `initmapgen.inc` зовёт: `GetPlayerHandleByIndex`,
   `ClearPlayerGameObjectsByHandle`, `AddPlayerEnemyPlayerByHandle`,
   и т. д. Если найти native, через которую можно повлиять на
   ресурсы (например, какой-то resource-setter, которого мы пока
   не идентифицировали), хук пойдёт через неё.

Вариант 2 — самый элегантный и универсальный (можем потом любые моды
писать на pascal-скриптах внутри нашей DLL).

## Файлы

| Файл | Назначение |
|---|---|
| `start_resources.cpp` | DLL с хуком (компилируется через build.bat) |
| `build.bat` | MSVC 2022 vcvars32 + cl /LD /MT /O2 → 32-bit DLL |

## Запуск

```sh
# 1. Запустить cossacks.exe через Steam (обычно)
# 2. Когда игра в главном меню:
python C:\projects\other\cossacks-deep\native_mods\hello_inject\attach.py \
    --dll C:\projects\other\cossacks-deep\native_mods\starting_resources\start_resources.dll
# 3. Проверить C:\Temp\cossacks_inject.log — должна быть запись
#    "[hook] Installed target=0x006EABD4 ..."
```

Для scenarios с addresources блоком хук *должен* сработать и в
лог пойдут записи `[hook] RESOURCE key='food' orig=N -> N*10`.
Эмпирически не проверено.

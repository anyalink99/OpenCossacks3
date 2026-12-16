# Журнал и технический справочник модификаций движка *Cossacks 3* (Акт 2)

> **Назначение документа:** живой сводный справочник **всех** архитектурных, платформенных, графических, скриптовых, звуковых и интерфейсных изменений, внесённых в исходный движок *Cossacks 3* (`cossacks.exe`) после завершения 100,000% декомпиляции Акта 1.
>
> **База сверки:** реальная история коммитов Git (`ca50bab7f..004edb5c1`) и текущее состояние дерева [`src/`](../src/) и [`tools/`](../tools/).

---

## Содержание

1. [Обзор проекта (Акт 1 → Акт 2)](#1-обзор-проекта-акт-1--акт-2)
2. [Платформа, сборка, 64-битный порт и стабильность памяти](#2-платформа-сборка-64-битный-порт-и-стабильность-памяти)
3. [Скриптовый движок и нативный JIT-компилятор x86-64 (`XScriptJIT64` + `XScriptBytecodeVM`)](#3-скриптовый-движок-и-нативный-jit-компилятор-x86-64-xscriptjit64--xscriptbytecodevm)
4. [Дисплей, герцовка (>85 Гц), камера и ввод](#4-дисплей-герцовка-85-гц-камера-и-ввод)
5. [Отзывчивость юнитов, поиск пути и симуляция](#5-отзывчивость-юнитов-поиск-пути-и-симуляция)
6. [Графика, рендерер и FPS-оптимизации](#6-графика-рендерер-и-fps-оптимизации)
7. [Ускорение загрузки карты, паттернов, сериализатора и ассетов](#7-ускорение-загрузки-карты-паттернов-сериализатора-и-ассетов)
8. [Аудио (Bit-Accurate OpenAL Soft 64-bit)](#8-аудио-bit-accurate-openal-soft-64-bit)
9. [Система реплеев, UI в стиле «Казаков 3» и Настройки порта](#9-система-реплеев-ui-в-стиле-казаков-3-и-настройки-порта)
10. [Инструменты разработки, песочница и диагностика (`tools/`)](#10-инструменты-разработки-песочница-и-диагностика-tools)
11. [Все новые модули `src/engine_ext/` (26 модулей)](#11-все-новые-модули-srcengine_ext-26-модулей)
12. [В работе / Ближайшие крупные апгрейды](#12-в-работе--ближайшие-крупные-апгрейды)

---

## 1. Обзор проекта (Акт 1 → Акт 2)

| Этап | Цель и артефакт | Текущее состояние |
| --- | --- | --- |
| **Акт 1 (заморожен)** | Побайтовое восстановление эталонного DRM-free `cossacks.exe` | **100,000000%** (`5 621 248 / 5 621 248` байт, `0` байт остатка; `1 607` слоёв + `12` `data-layers`, `27 784` функций). Зафиксировано в [`recovery/anchor.json`](../recovery/anchor.json) и [`docs/ACT1_ARCHIVE.md`](ACT1_ARCHIVE.md). Верификация через `source-inventory-v13` (`< 1 с`) и `delta_exe_build` (`~0,39 с`). |
| **Акт 2 — Win32 Standalone** | Самостоятельная сборка [`src/engine.dpr`](../src/engine.dpr) через `DCC32.EXE` без `opaque.bin`, Wine и Docker | **Готово.** Сборка за **~7 с** ([`tools/build_standalone.py`](../tools/build_standalone.py)), **11/11** PE-проверок, автоматический VCL-патч `Graphics.pas` (`BI_RGB`), полный запуск игры и матчей в изолированной песочнице. |
| **Акт 2 — Win64 Native (`cossacks64.exe`)** | Нативный 64-битный порт `x86_64-win64` на **Free Pascal 3.2.2 (`-O3`, SSE2)** + **Lazarus 3.8 LCL** | **Полноценно собирается, запускается и играбелен.** `358+` модулей с `0` ошибок, нативный PE32+ `AMD64` (`cossacks64.exe`), полностью снят 2 ГБ лимит RAM 32-битного процесса, портированы все **230+ inline x86 `asm`-блоков** в чистый 64-битный Pascal, работают `XScriptJIT64`, `XScriptBytecodeVM`, OpenAL Soft x64, OpenGL x64, сохранения/загрузки, реплеи с перемоткой и нативные настройки порта. |

### Сводка по ключевым слоям кодовой базы Акта 2

- [`src/engine.dpr`](../src/engine.dpr) — единая точка входа для Win32 (`DCC32`) и Win64 (`ppcx64`).
- [`src/framework/`](../src/framework/) — ядро OSW / GLScene, рендерер, математика, сериализатор, VFS/PAK, скрипты (`dsCompiler`/`dsProgram`), аудио и ввод.
- [`src/game/`](../src/game/) — игровая симуляция, ИИ, `XDScript*`-биндинги (20 юнитов), UI, реплеи, террейн, туман войны, миникарта.
- [`src/compat/`](../src/compat/) — **12** Win64/LCL-совместимых шимов (`ScktComp`/WinSock2, `IdUDP*`, `JPEG`, `AppEvnts`, `PsAPI`, `TlHelp32`, `Consts`, [`XLCLFormCompat.pas`](../src/compat/XLCLFormCompat.pas) для `14/14` `.dfm`, [`XSteamStub64.pas`](../src/compat/XSteamStub64.pas)).
- [`src/engine_ext/`](../src/engine_ext/) — **26** новых модулей модернизации движка (с подробной таблицей в [разделе 11](#11-все-новые-модули-srcengine_ext-26-модулей)).

---

## 2. Платформа, сборка, 64-битный порт и стабильность памяти

Оригинальный `cossacks.exe` 2016 года (Delphi 7, Win32) опирался на предположение `SizeOf(Pointer) = SizeOf(Integer) = 4`, ручную генерацию 32-битного машинного кода для скриптов (`x64_*` — на деле 32-битный x86 JIT DelphiScript), 32-битные `fmod.dll`/`OpenAL32.dll` и VCL-внутренности Windows 32-bit. Ниже приведена сводка всех платформенных и 64-битных исправлений.

### Полная таблица Win64-фиксов и платформенных исправлений

| Подсистема / Модули | Исходная проблема | Внесённое исправление |
| --- | --- | --- |
| **31-битная таблица хендлов (`XScriptHandleTable`)** — [`XScriptHandleTable.pas`](../src/engine_ext/XScriptHandleTable.pas) + все 20 `XDScript*.pas` (`18` объектных биндингов + `XDScriptDebug`/`XDScriptEnviroment`) + `XGui`, `XStateMachine`, `XDMScript`, `XFOWRender`, `XAIRegion`, `XProperty`, `XParticleFX`, `XBehaviours`, `XGameObject`, `XGroup`, `XPlayer`, `XResource`, `XObjectEffect`, `XUserProfile`, `OSWGui`, `OSWAtmosphere`, `OSWThorFX`, `WinMain`, `frmConfig` | Скрипты *Cossacks 3* передают и хранят указатели на объекты движка в 32-битном типе `Integer`. На Win64 старшие 32 бита адреса терялись (обрезание `Pointer → Integer`), вызывая мгновенные Access Violation. | Внедрена потокобезопасная генерационная 31-битная таблица хендлов (`RegisterObject` / `GetOrRegisterHandle` / `ResolveObject` / `UnregisterObject`, `~12 нс/оп`). На неё переведены все 37 модулей ядра и скриптовых мостов (`XDScriptBehaviour`, `XDScriptCamera`, `XDScriptEditor`, `XDScriptGUI`, `XDScriptGameObject`, `XDScriptGroup`, `XDScriptLan`, `XDScriptMap`, `XDScriptMisc`, `XDScriptParser`, `XDScriptPlayer`, `XDScriptProject`, `XDScriptQueryMachine`, `XDScriptSound`, `XDScriptStateMachine`, `XDScriptSteamAPP`, `XDScriptTrigger`, `XDScriptUser` и др.). |
| **Специфические 64-битные обрезания указателей** — [`XFOWRender.pas`](../src/game/XFOWRender.pas), [`XAIRegion.pas`](../src/game/XAIRegion.pas), [`XProperty.pas`](../src/game/XProperty.pas), [`XParticleFX.pas`](../src/game/XParticleFX.pas), [`XPHDRToneMapShader.pas`](../src/game/XPHDRToneMapShader.pas) | `XFOWRender.TLOSData.GetDOV` возвращал/передавал сырой `Integer(Obj)`, вызывая чёрный туман войны и миникарту на Win64; `XAIRegion`, `XProperty`, `XParticleFX` и `FGammaTexture` в `XPHDRToneMapShader` усекали 64-битные указатели в `Integer`. | `GetDOV` переведён на `XScriptHandleTable` (чёрный FoW/миникарта полностью исправлены); в `XAIRegion`, `XProperty`, `XParticleFX` и `XPHDR*` заменены все 32-битные приведения на `PtrUInt` / `TObject` / `XScriptHandleTable`. |
| **64-битная сериализация скриптов и сохранений** — [`XDMScript.pas`](../src/game/XDMScript.pas), [`XDScriptStateMachine.pas`](../src/game/XDScriptStateMachine.pas), [`OSWPersistentClasses.pas`](../src/framework/OSWPersistentClasses.pas), [`dsBase.pas`](../src/framework/dsBase.pas), [`XTopology.pas`](../src/game/XTopology.pas) | При сохранении/загрузке карт и матчей на Win64: 8-байтный `TValueType` вместо 1-байтного, несовпадение 10-байтного x87 `Extended` (FPC x64 использует 8-байтный `Double`), 64-битный `TypeSize`, поломка `TXSerialProcInfo` / `CallProcBeforeSerial`..`CallProcFinalUnserial` / `AddrToPointer` (передача указателей на функции скриптов и поля через `Integer` при вызове обработчиков сериализации). | Исправлены все `CRITICAL-1..4` форматы бинарной сериализации (1B `TValueType`, байт-в-байт совместимый 10B x87 `Extended`, 32-битный `TypeSize` скриптовых типов, совместимость `XTopology`), а в `XDMScript.pas` и `XDScriptStateMachine.pas` реализована полноценная 64-битная диспетчеризация `TXSerialProcInfo`, `CallProc*Serial`/`CallProc*Unserial` и `AddrToPointer` через байткод/JIT-дескрипторы. |
| **64-битный FFI и исполнение скриптов** — [`XScriptBytecodeVM.pas`](../src/engine_ext/XScriptBytecodeVM.pas), [`XScriptWin64FFI.pas`](../src/engine_ext/XScriptWin64FFI.pas), [`dsCompiler.pas`](../src/framework/dsCompiler.pas), [`dsProgram.pas`](../src/framework/dsProgram.pas) | Оригинальный компилятор `dsCompiler` порождал 32-битный x86-код и вызывал 4 854 `stdcall`-функций через 32-битный стек. | В `dsCompiler`/`dsProgram` встроен бэкенд портативного байткода (38 правил `AddRule_*`) + трамплин Microsoft x64 ABI `XScriptWin64FFI` (до 32 ABI-слотов, маршрутизация `RCX..R9`/`XMM0..XMM3`, 32B shadow space, выравнивание RSP по 16 байт, скрытый возврат `AnsiString`) + нативный `XScriptJIT64`. |
| **64-битный VRAM через DXGI** — [`XHardwareInfo.pas`](../src/game/XHardwareInfo.pas) | Устаревшие 32-битные запросы VRAM возвращали 0 или переполнялись на современных видеокартах (> 4 ГБ VRAM). | Добавлен динамический запрос через `dxgi.dll` (`CreateDXGIFactory1` → `IDXGIAdapter1.GetDesc1` → `QueryDXGIAdapterInfo`), корректно возвращающий 64-битный `Int64` объём `DedicatedVideoMemory`. |
| **Курсоры Win64 и LCL `TBitmap`** — [`XCursor.pas`](../src/game/XCursor.pas) | Обрезание 64-битного `HCURSOR` до `Integer` и уничтожение содержимого битмапа при смене `TBitmap.PixelFormat` в Lazarus LCL (вызов `FreeImage`). | Хендлы курсоров переведены на нативный `HCURSOR` / `DestroyCursor`, устранён конфликт с `TBitmap.PixelFormat` в LCL. |
| **64-битная сортировка и рост векторов** — [`OSWVectorLists.pas`](../src/framework/OSWVectorLists.pas) | Сортировка и арифметика смещений в `TBaseVectorList` / `TIntegerList` использовали 32-битные типы и линейный/мелкий шаг роста. | Исправлена 64-битная адресная арифметика и сортировка, внедрён геометрический рост буферов (`Capacity`) для сокращения реаллокаций. |
| **Маскирование SSE/FPU исключений** — [`engine.dpr`](../src/engine.dpr) | FPC Win64 по умолчанию оставляет часть SSE/x87 исключений размаскированными, вызывая краши внутри OpenGL-драйверов и игровой математики на `NaN`/денормалах. | На старте вызывается `SetExceptionMask([exInvalidOp, exDenormalized, exZeroDivide, exOverflow, exUnderflow, exPrecision])`, совпадая с поведением Delphi/OpenGL IEEE-754. |
| **Одно окно на панели задач, выход без зомби-процессов, фикс VEH deadlock, «Не отвечает» и двойного `SC_RESTORE`** — [`engine.dpr`](../src/engine.dpr), [`WinMain.pas`](../src/game/WinMain.pas), [`OSWWin32Viewer.pas`](../src/framework/OSWWin32Viewer.pas), [`OSWCadencer.pas`](../src/framework/OSWCadencer.pas) | (1) LCL создавал второе скрытое окно на панели задач. (2) При выходе висящие потоки OpenAL/NVIDIA/LCL оставляли процесс-зомби или кидали FPC `RunError 217`. (3) VEH (`AddVectoredExceptionHandler`) вызывал deadlock при срабатывании внутри загрузчика/FPC-исключений. (4) `Classes.AllocateHWnd` в FPC падал с `RunError 211`. (5) Долгий `InitMap` или `WMPaint` вызывали статус Windows «Не отвечает». (6) Вызов `ShowWindow(SW_RESTORE)` поверх `DefWindowProc` делал двойной restore (сброс развёрнутого окна в `1280×768`). | (1) `Application.MainFormOnTaskBar := True; Application.TaskBarBehavior := tbSingleButton;`. (2) Явное освобождение `gAppMutex`, закрытие лога и чистый `Windows.ExitProcess(0)` в конце `engine.dpr`. (3) В `CrashCfg`: `EnableVectoredHandler := False; CatchFirstChanceFatal := False; WriteMiniDump := True;`. (4) Перевод `OSWCadencer` на `LCLIntf.AllocateHWnd`. (5) Регулярная прокачка очереди Win32-сообщений и корректный цикл `PostTick`/`OnAppIdle` без зависания окна. (6) Удалён дублирующий `ShowWindow(SW_RESTORE)` — обработку `SC_MINIMIZE`/`SC_RESTORE` выполняет один раз LCL + `DefWindowProc`. |
| **Совместимость `.dfm` и `TntUnicode` с LCL** — [`XLCLFormCompat.pas`](../src/compat/XLCLFormCompat.pas), [`src/vendor/tntunicode/`](../src/vendor/tntunicode/) | Несоответствие свойств VCL/Tnt-компонентов и загрузчика форм LCL (`.dfm`/`.lfm`), падения `CreateDynamic`. | Регистрация всех `Tnt*`-классов, адаптеры LCL UTF-8, `InstallLCLFormCompat` покрывает `14/14` форм движка; в `OSWWin32Viewer` выделен собственный `CS_OWNDC` OpenGL-вьювер. |
| **Win32 Standalone: фикс `Graphics.pas` `TBitmap.ReadDIB` (`BI_RGB`)** — [`tools/build_standalone.py`](../tools/build_standalone.py), [`OSWGraphicsFormats.pas`](../src/framework/OSWGraphicsFormats.pas) | Оригинальный *Cossacks 3* содержит ~237 несжатых `BI_RGB` BMP-файлов (курсоры, шрифты) с некорректным `biSizeImage`. Стандартный VCL Delphi 7.1 кидал `EReadError('Stream read error')` при их чтении. | `build_standalone.py` автоматически компилирует пропатченный `Graphics.dcu` (патч GSC в `TBitmap.ReadDIB`: `if bmiHeader.biCompression = BI_RGB then` всегда пересчитывает `biSizeImage`) + резервная защита в `OSWGraphicsFormats.pas`. |

---

## 3. Скриптовый движок и нативный JIT-компилятор x86-64 (`XScriptJIT64` + `XScriptBytecodeVM`)

Оригинальный скриптовый движок (`dsCompiler` / `dsProgram` / `XDMScript`) выполнял ~90% игровой логики (генерация карты `InitMap`, ИИ, интерфейс, экономика, миссии) через самописный 32-битный x86-компилятор. В Акте 2 на Win64 создан двухъярусный 64-битный движок: портативная байткод-ВМ [`XScriptBytecodeVM.pas`](../src/engine_ext/XScriptBytecodeVM.pas) + нативный x86-64 JIT-компилятор [`XScriptJIT64.pas`](../src/engine_ext/XScriptJIT64.pas), включённый **по умолчанию**.

### Нативный x86-64 JIT-компилятор ([`XScriptJIT64.pas`](../src/engine_ext/XScriptJIT64.pas))

- **Архитектура исполнения:**
  - Выделение исполняемых слабов кода по **256 КБ** (`VirtualAlloc(..., PAGE_EXECUTE_READWRITE)` + `FlushInstructionCache`), полное освобождение в `Destroy`.
  - Строгое соблюдение **Microsoft x64 ABI**: сохранение `RBX, RBP, RDI, RSI, R12..R15` (используются только volatile `XMM0..XMM2`), 16-байтное выравнивание `RSP` и 32-байтный shadow space перед каждым `CALL`.
  - Закреплённые регистры горячего состояния: `R12 = PJITContext`, `R13 = CurLocalsPtr`, `R14 = EvalSP`, `R15 = GlobalsPtr`, `RDI = StackBasePtr`, `RBX = Budget` (1-тактный декремент бюджета без RMW-столлов в L1).
  - **Двухвходовая модель (`CEntry` + `FastEntry`):** прямые вызовы `opCallScript` (включая прямую `rel32` саморекурсию) идут из JIT в JIT без возврата в Pascal.
  - Безопасные явные ловушки: деление на ноль, `nil`-указатель, выход за границы массива, переполнение стека/глубины вызовов, обёртка `try..except` вокруг хост-коллбеков (исключения никогда не пересекают JIT-фреймы).
- **Покрытие ISA:** компилирует **все опкоды байткода** (исходный набор 57 + расширенные строковые/аренные/внешние опкоды — всего **65** опкодов в `TXScriptOpCode`, с cold-path C-ABI хелперами для строк и сложного FFI, так что 100% скриптовых функций компилируются без отказов).
- **Послотовый анализ raw-локалов (`AnalyzeModuleOnce`, `IsRawLocalSlot`, `IsProvablyRawInstr`):** статический проход по функции вычисляет, какие локальные слоты гарантированно никогда не содержат `AnsiString`, позволяя генерировать прямые 1–2-инструкционные обращения к памяти без проверок refcount и с динамическим апгрейдом (`UpgradeFuncToStrings`) при обнаружении внешней записи строки.
- **Peephole-суперинструкции (18 локальных + 2 стековых = 20 слияний, защищённых картой целей переходов):**
  - Работа с массивами: `P_ArrLoadCmpJmp`, `P_ArrIdxShiftLoad`, `P_ArrStore`, `P_ArrLoadStore`, `P_ArrLoad`.
  - SSE2 float и FMA-цепочки: `P_FMA`, `P_F1`, `P_F2`, `P_F5`.
  - Побитовые и арифметические слияния: `P_BitImmStore`, `P1..P10` (например, `LoadLocal + PushInt32 + CmpI + Jz/Jnz` сворачивается из 4 опкодов в **2 инструкции x86-64**).
- **17 встроенных SSE2 / x86-64 math-интринсиков (`EmitTryInlineMathHost`):** прямое инлайнирование вызовов без пролога/эпилога и FFI — `Abs`, `Sqr`, `Sqrt`, `Trunc`, `Round`, `Floor`, `Ceil`, `Min`, `Max`, `MinFloat`, `MaxFloat`, `ClampInt`, `IsInRangeInt`, `Clamp`, `Lerp`, `VectorLength`, `VectorDistance`.
- **15 быстрых без-FFI хост-диспетчеров (`ClassifyHostFastKind` + `JITHelper_CallHost`):** прямой вызов типизированных `stdcall`-указателей без управляемых локалов и без захода в общий FFI-трамплин (`hfkRetF_0`, `hfkRetF_F1`, `hfkRetF_I1`, `hfkRetF_F2`, `hfkRetF_I2`, `hfkRetF_F6`, `hfkVoid_I2F1`, `hfkVoid_VarF3`, `hfkVoid_I1F3`, `hfkVoid_F2I1F1I1`, `hfkVoid_I3F4`, `hfkVoid_I3VarF4`, `hfkRetI_F1`, `hfkRetI_F2I1`, `hfkRetI_F2I2`).
- **Измеренный эффект:** ускорение вычислений скриптов **до 41×** относительно интерпретатора; время выполнения `InitMap` на реальной карте сокращено до **`1,36 с`**.

### Ускорения байткод-ВМ и обвязки ([`XScriptBytecodeVM.pas`](../src/engine_ext/XScriptBytecodeVM.pas), [`dsProgram.pas`](../src/framework/dsProgram.pas), [`dsCompiler.pas`](../src/framework/dsCompiler.pas))

- **`O(1)` `IsBytecodeEntryPoint`:** проверка 64-битной сигнатуры `XSCRIPT_BYTECODE_MAGIC` (`'CSBVM64'#0`) без линейного поиска по таблицам.
- **IEEE-754 `opDivF`:** корректное 32-битное Single-деление с проверкой деления на ноль.
- **Встроенные строковые опкоды (без FFI-оверхеда):** `opPushStr`, `opStrConcat`, `opStrCopy` (4 подрежима), `opStrCmp`, `opStrClear`, `opStrLen`, `opStrSetChar`, `opStrAppendPtr`, `opStrClearPtr`, `opStrPos`, `opStrCharAt` + косвенная работа с `indAnsiString` (`opLoadInd`/`opStoreInd`).
- **256 КБ bump-арена (`FScratchArena`, `cDefaultScratchBytes = 256 * 1024`):** опкоды `opAllocFrame` / `opFreeFrame` выделяют временные агрегатные буферы (записи/массивы) за `O(1)` с мгновенным откатом по `ScratchMark` на возврате из фрейма, без аллокаций в куче.
- **`FastScalarCall`:** быстрый путь для 0..4 скалярных/указательных `stdcall`-коллбеков хоста без сборки FFI-фрейма.
- **Прямой межмодульный вызов `opCallExternal`** внутри единой ВМ без переупаковки аргументов.
- **Lock-free `threadvar`-контексты в [`dsProgram.pas`](../src/framework/dsProgram.pas)** и ускоренная обработка переменных компилятором/рантаймом (устранены лишние глобальные блокировки и аллокации при частых скриптовых коллбеках).

---

## 4. Дисплей, герцовка (>85 Гц), камера и ввод

### Снятие ограничения 85 Гц и поддержка Ultrawide (`21:9` / `32:9`)

| Модуль | Изменение |
| --- | --- |
| [`src/framework/OSWScreen.pas`](../src/framework/OSWScreen.pas) | Поле `MaxFrequency` расширено с `Byte` (приводило к багу/усечению на высоких частотах и лимиту 85 Гц в логике выбора) до **`Word`**, реализовано чистое перечисление режимов через `EnumDisplaySettings` с поддержкой мониторов **120 / 144 / 165 / 240 / 360+ Гц** и добавлена функция `OSWGetCurrentRefreshRate` для точного определения нативной частоты рабочего стола. |
| [`src/framework/OSWFullScreenViewer.pas`](../src/framework/OSWFullScreenViewer.pas) | Обновлён `TOSWFullScreenViewer.SetScreenMode` для корректного выбора максимальной/заданной частоты обновления и работы в режиме Borderless Fullscreen. |
| [`src/game/XDScriptProject.pas`](../src/game/XDScriptProject.pas) | Перечисление видеорежимов для меню настроек теперь сохраняет полную `MaxFrequency` (приоритет нативной герцовки рабочего стола `DesktopFreq`) и поддерживает современные сверхширокие соотношения сторон **`21:9`** и **`32:9`**. |
| [`src/game/WinMain.pas`](../src/game/WinMain.pas) | Исправлен вызов `Project.FViewer.SetRefreshRate(0)` (режим `0` = автовыбор нативной максимальной герцовки монитора вместо жёсткого отката на 60/85 Гц). |

### Borderless Fullscreen и Per-Monitor v2 DPI

- [`src/game/WinMain.pas`](../src/game/WinMain.pas) + [`src/engine_ext/XDisplayModern.pas`](../src/engine_ext/XDisplayModern.pas) + [`src/engine.dpr`](../src/engine.dpr):
  - На старте включается **Per-Monitor v2 DPI Awareness** (`EnableModernDpiAwareness`, отключаемо флагом `-nodpi`) — убирает мыльное масштабирование Windows на 125%–200% DPI.
  - Полноценный **Borderless Fullscreen** (`-borderless` или переключатель в «Настройках порта Win64»): мгновенный Alt-Tab без мигания монитора и без сброса OpenGL-контекста.

### Расширенный зум камеры

- [`src/game/XCamera.pas`](../src/game/XCamera.pas) + [`src/engine_ext/XCameraModern.pas`](../src/engine_ext/XCameraModern.pas) + [`src/engine_ext/XPortSettings.pas`](../src/engine_ext/XPortSettings.pas):
  - Опция `ExtendedCameraZoom` (включена по умолчанию) и настраиваемая скорость зума `CameraZoomSpeed` (`0.5..3.0`, по умолчанию `1.2`).
  - Разблокировка высоты отдаления камеры с автоматическим динамическим расширением дальности отсечения (`DepthOfView` / `HDepthOfView`), чтобы карта и горизонт не «обрезались» на больших высотах.

### Ввод (кириллица и клавиатура)

- [`src/framework/OSWGui.pas`](../src/framework/OSWGui.pas): исправлен ввод кириллицы под LCL на Windows (корректная конвертация `CP_ACP` / `WideCharToMultiByte`) и нормализованы LCL-маски модификаторов `TShiftState` для горячих клавиш и текстовых полей.
- [`src/framework/OSWKeyboard.pas`](../src/framework/OSWKeyboard.pas): старый цикл на 256 итераций с вызовами `GetKeyState` (до ~512 системных вызовов `win32u.dll` за кадр!) заменён на единый снимок `Windows.GetKeyboardState` с **4-миллисекундным кэшем**.

---

## 5. Отзывчивость юнитов, поиск пути и симуляция

В оригинальных *Cossacks 3* задержка отклика юнитов на клик игрока достигала `300–600 мс` даже в одиночной игре из-за искусственных `Sleep` в потоках поиска пути, `TXProgressPlayers` и редкого тикания `FStateInterval`.

| Модуль | Узкое место оригинала | Реализованное улучшение |
| --- | --- | --- |
| [`src/game/XCollisionMask.pas`](../src/game/XCollisionMask.pas) + [`src/game/XWorld.pas`](../src/game/XWorld.pas) | Поток поиска пути `TPathDataThread` спал через **`Sleep(300)`** в простое **и каждые 5 юнитов**, а также делал двойной `Synchronize` на каждый готовый путь, ставя главный поток и юнитов в очередь ожидания. | Полностью удалены `Sleep(300)` и двойной `Synchronize`. Внедрены нативные события Win32 **`CreateEvent` / `SetEvent`** (`FWakeEvent`, `FIdleEvent`) с временем пробуждения **`< 0,05 мс`** и пакетный перенос готовых маршрутов **`FlushCompletedPaths`** на главном потоке (`FAST_UNIT_RESPONSE_WIN64`). |
| [`src/game/XPlayer.pas`](../src/game/XPlayer.pas) | Поток `TXProgressPlayers` вызывал `Sleep(1)` / `Sleep(10)` + `Synchronize`, добавляя до ~140 мс паразитной задержки на обновление приказов/состояний игроков. | Устранён избыточный обход через спящий `TXProgressPlayers` + `Synchronize` при активной опции `FastUnitResponse`, экономя ~140 мс отклика. |
| [`src/game/XGameObject.pas`](../src/game/XGameObject.pas) | После получения нового приказа юнит ждал истечения текущего таймера `FStateInterval` до следующей смены состояния. | В одиночной игре реализовано мгновенное пробуждение `FStateInterval` при приказе игрока. **В реплеях и мультиплеере сохранено строгое оригинальное поведение (100% lockstep-детерминизм).** |
| [`src/game/XPath.pas`](../src/game/XPath.pas) + [`src/engine_ext/XPathfindMT.pas`](../src/engine_ext/XPathfindMT.pas) | `TXAStarList` использовал линейный поиск минимума `F = G + H` и переобнулял крупные массивы на каждый запрос A*. | `TXAStarList` переведён на бинарную кучу (`HeapPush` / `HeapPop`), плоские массивы и счётчики поколений — ускорение A* в **50–200×**; дополнительно подключён многопоточный модуль [`XPathfindMT.pas`](../src/engine_ext/XPathfindMT.pas) (до **19,58×** на многоядерных CPU). |
| [`src/game/XWorld.pas`](../src/game/XWorld.pas), [`src/game/XMap.pas`](../src/game/XMap.pas), [`src/game/XAIRegion.pas`](../src/game/XAIRegion.pas), [`src/game/XTrackNode.pas`](../src/game/XTrackNode.pas), [`src/game/XGroup.pas`](../src/game/XGroup.pas), [`src/game/XBehaviours.pas`](../src/game/XBehaviours.pas) | Линейные поиски по имени (`GetTrackNodeByName`), лишние пересчёты занятости клеток, 32-битные приведения и частые проверки RTTI/строк в горячих циклах симуляции. | Индексирование/быстрый поиск трек-нодов с сохранением точной семантики первого совпадения, ранняя проверка изменения проходимости клетки в `XWorld`, оптимизации горячих циклов в `XMap`, `XAIRegion`, `XGroup` и `XBehaviours`. |

---

## 6. Графика, рендерер и FPS-оптимизации

Большая часть оптимизаций этого раздела выполнена по результатам **живого CPU-профилирования** реальных матчей через [`tools/profile_win64_perf.py`](../tools/profile_win64_perf.py) (коммиты `d64cbae9e` и `004edb5c1`).

### Главный цикл кадра и контекст OpenGL

- **[`OSWCadencer.pas`](../src/framework/OSWCadencer.pas) + [`OSWWin32Viewer.pas`](../src/framework/OSWWin32Viewer.pas) + [`OSWFullScreenViewer.pas`](../src/framework/OSWFullScreenViewer.pas):**
  - Устранён 15-мс `SetTimer` и постоянная спячка главного потока в `NtUserMsgWaitForMultipleObjectsEx` (отъедавшие львиную долю фреймтайма на >60 Гц мониторах).
  - Цикл переведён на горячий `PostTick` с `OnAppIdle` (`AsFirst = True`, `Done := False`) и периодической отдачей кванта `TApplication.Idle` раз в `100 мс` для `ReleaseComponents` и `ProcessAsyncCallQueue`.
  - Введён строгий **1:1 цикл «симуляция → рендер»** через `FlushPendingViewerPaints` (убирает двойные перерисовки при 1000 Гц мыши), коалесинг повторных `NotifyChange` в пределах одного тика и кэширование `HWND`.
- **[`OSWWin32Context.pas`](../src/framework/OSWWin32Context.pas):**
  - Убран принудительный сброс контекста **`wglMakeCurrent(0, 0)`** в конце каждого кадра (драйвер NVIDIA/AMD делал дорогой flush + перепривязку на каждый кадр).
  - Устранён повторный вызов `ReadContextExtensions` (парсинг `GL_EXTENSIONS`) на каждый кадр — экономия **~17% общего CPU-времени**.

### Туман войны (`XFOWRender`) — с 18–45% до ~1% CPU

- **[`src/game/XFOWRender.pas`](../src/game/XFOWRender.pas):**
  - Перевод структур видимости на плоские непрерывные массивы.
  - Предрасчитанная таблица расстояний **`65×65`** (`InitFowDistLUT`) — исключены десятки тысяч `Sqrt` / возведений в квадрат за кадр.
  - Отслеживание активного **dirty-прямоугольника** обновляемой области вместо перерисовки всей карты.
  - **Скользящее окно `3×3`** для сглаживания тумана войны вместо квадратичных проходов — потребление CPU снижено с **18–45% до ~1%**.
  - Добавлена опциональная поддержка отсечения скрытых секторов.

### Батчинг юнитов, скиннинг, тени, миникарта и кэш состояний OpenGL

| Модуль | Оптимизация |
| --- | --- |
| [`src/game/XLODActor.pas`](../src/game/XLODActor.pas) | Внедрён **1024-слотовый кэш скиннинга** (`cPoolSkinCacheSize = 1024`, `FastPoolSkinnedFrameToDrawArrays` / `FastPoolSkinnedLerpFrameToDrawArrays`) для переиспользования поз одинаковых юнитов в одном кадре; порог сброса вершинного батча увеличен в 4 раза — с `65 000` до **`262 144` вершин** (`cPoolBatchFlushVertices`). |
| [`src/game/XMiniMap.pas`](../src/game/XMiniMap.pas) | Точки/маркеры юнитов и наложения миникарты объединены в единый пакетный **`glDrawArrays`** вместо тысяч одиночных вызовов `glBegin`/`glEnd`. |
| [`src/framework/OSWState.pas`](../src/framework/OSWState.pas) | Устранены синхронные драйверные столлы **`glGetFloatv`** в горячем рендере; кэширование параметров материалов (`Emission`/`Ambient`/`Diffuse`/`Specular`) и состояний OpenGL. |
| [`src/game/XLightShader.pas`](../src/game/XLightShader.pas) | Кэширование шейдерных программ, локаций и значений `TXDynamicUniforms` (устранение избыточных `glUniform*` и сравнений строк каждый кадр). |
| [`src/game/XSpacePartition.pas`](../src/game/XSpacePartition.pas) | Предвычисленные булевы флаги `FIsGameObject` / `FIsDecal` на узлах `TXSpaceChild` вместо тысяч проверок RTTI `is TXGameObject` / `is TXDecal` за кадр; прямой доступ к `List^[I]` вместо виртуального `Get(I)`; ускорение обхода `DoRenderMatPool` / `DoRenderMeshPool` / `DoRenderDecalPool`. |
| [`src/framework/OSWScene.pas`](../src/framework/OSWScene.pas) | `inline` горячих методов (`MatrixAsAddress`, `AbsolutePositionAsAddress`, `Get`, `GetCount`, `IsUpdating`, `GetBehaviour`, `GetEffect`), прямая проверка `FParent.ClassType = TOSWSceneRootObject` и `FCount > 0` без лишних виртуальных вызовов. |
| [`src/game/XShadowMap.pas`](../src/game/XShadowMap.pas), [`src/game/XRenderer.pas`](../src/game/XRenderer.pas), [`src/framework/OSWTexture.pas`](../src/framework/OSWTexture.pas), [`src/game/XPHDR.pas`](../src/game/XPHDR.pas), [`src/framework/OSWOpenGLTokens.pas`](../src/framework/OSWOpenGLTokens.pas) | Кэширование состояний теневого прохода и текстурных привязок; вызов хуков живого оверлея (`XReplayLiveOverlay`) и панели настроек (`XNativeSettingsInjector`) в конце кадра; исправлены 64-битные OpenGL-типы (`GLintptr`/`GLsizeiptr`, `GLsync`, `HPBUFFERARB`) и `XPHDR`/`XShadowMap` под Win64. *(Базовые модули `XShaderLOD.pas` и `XLODProxyActor.pas` сохранены с полной ABI-совместимостью и работают через ускоренные `XSpacePartition`/`XLODActor`/`XLightShader`.)* |

---

## 7. Ускорение загрузки карты, паттернов, сериализатора и ассетов

| Модуль | Оригинальная проблема | Реализованная оптимизация |
| --- | --- | --- |
| [`src/game/XPattern.pas`](../src/game/XPattern.pas) | Файл `pattern.lib` (~30 МБ) перепарсивался **3 раза** при загрузке, все бинарные `.pattern`-маски читались с диска синхронно заранее, а поиск паттернов шёл линейно. | **Однопроходная загрузка `pattern.lib`** (разбор `Objects`/`Decals`/`Waters` за один проход), **ленивая подгрузка `.pattern`** по требованию (`LoadBin` внутри `GetMaskValue`), и **`O(1)` FNV-1a хеш-индекс** имён паттернов. |
| [`src/game/XTerrain.pas`](../src/game/XTerrain.pas) | При генерации карты движок выполнял до **~320 000 холостых перестроек** скал/прокси-квадов для пустых клеток и неэффективно вычислял диапазоны высот. | Быстрая проверка пустых скальных клеток (`IsCellEmptyCliff`, `CellCliffBlockID`), устранение ~320 000 избыточных вызовов `UpdateCliffProxy`, и ускорение `GetMinMaxHeightInQuad`. |
| [`src/framework/OSWSerializer.pas`](../src/framework/OSWSerializer.pas) | Поиск секций и дочерних полей в текстовых/бинарных структурах шёл линейным перебором со сравнением строк. | Внедрены регистронезависимые хеш-индексы (`SerializerHashCI`, `InsertSectionIntoHash`, `InsertChildIntoHash`) — ускорение поиска и загрузки структур в **38–75×**. |
| [`src/framework/OSWPak.pas`](../src/framework/OSWPak.pas) | Линейный поиск файлов внутри `.pak`-архивов при каждой подгрузке ассета. | Хеш-индекс `PakHashAsciiCI` поверх оглавления архивов — ускорение поиска ресурсов в **15–35×**. |
| [`src/framework/OSWGeometry.pas`](../src/framework/OSWGeometry.pas) | 144 старых 32-битных x86 `asm`-блока. | Все блоки переписаны в чистый 64-битный Pascal с **255 директивами `inline;`** — компилятор FPC 3.2.2 `-O3` генерирует прямой скалярный **SSE2**-код без оверхеда вызовов. |
| [`src/framework/OSWBitmapFont.pas`](../src/framework/OSWBitmapFont.pas) | Разбор тегов форматирования текста (`%tag(...)%`) через тяжёлый регулярный движок с аллокациями на каждую строку HUD. | Заменён на специализированный **zero-allocation парсер** тегов форматирования. |
| [`src/game/XDScriptMisc.pas`](../src/game/XDScriptMisc.pas) + [`src/game/XCastleGenerator.pas`](../src/game/XCastleGenerator.pas) | Попиксельное чтение/запись изображений карт и замков через медленный GDI `Canvas.Pixels[x, y]`. | Перевод на прямой доступ к памяти растра (`TBitmap.RawImage` со своевременной синхронизацией GDI-канвы). |
| [`src/framework/OSWFileOSS.pas`](../src/framework/OSWFileOSS.pas), [`src/framework/OSWFileStream.pas`](../src/framework/OSWFileStream.pas), [`src/framework/OSWGraphics.pas`](../src/framework/OSWGraphics.pas), [`src/framework/OSWApplicationFileIO.pas`](../src/framework/OSWApplicationFileIO.pas) | Многочисленные мелкие чтения из потоков и отсутствие RAM-кэша VFS на Win64. | Ускоренное буферизованное чтение `.oss`/потоков/текстур; в `OSWApplicationFileIO.pas` интегрирован 64-битный zero-copy кэш ассетов [`XAssetCache.pas`](../src/engine_ext/XAssetCache.pas) (1 ГБ по умолчанию на Win64). |

---

## 8. Аудио (Bit-Accurate OpenAL Soft 64-bit)

Оригинальный *Cossacks 3* (Win32) использовал устаревшую Creative Labs `OpenAL32.dll` (1.1) и 32-битную `fmod.dll`, а все 325 игровых `.ogg`-ассетов являются 100% стерео-дорожками, сведёнными под прямой стерео-панпот.

| Модуль / Файл | Внесённое изменение |
| --- | --- |
| [`src/vendor/glscene-audio/openal.pas`](../src/vendor/glscene-audio/openal.pas) | Добавлены константы и настройка расширений OpenAL Soft (`ALC_HRTF_SOFT`, `ALC_HRTF_STATUS_SOFT`, `ALC_OUTPUT_LIMITER_SOFT = 1`, `ALC_STEREO_HRTF_SOFT`). При создании контекста принудительно отключается авто-KEMAR HRTF (который на наушниках приглушал и искажал стерео-музыку/UI/SFX) и включается прозрачный output limiter против клиппинга в крупных битвах. |
| `alsoft.ini` (генерируется [`tools/fetch_win64_runtime_dlls.py`](../tools/fetch_win64_runtime_dlls.py), [`tools/run_win64_sandbox.py`](../tools/run_win64_sandbox.py) и [`XPortSettings.pas`](../src/engine_ext/XPortSettings.pas)) | Чистый профиль OpenAL Soft: `stereo-mode = speakers`, `stereo-encoding = panpot`, `hrtf = false`, `output-limiter = true`, `sources = 256`. |
| [`src/framework/OSWSMOpenAL.pas`](../src/framework/OSWSMOpenAL.pas) + [`src/framework/OSWSoundFileObjects.pas`](../src/framework/OSWSoundFileObjects.pas) | Расширен лимит одновременных каналов с 32 до **128 стерео-источников** (`OAL64_DEFAULT_MAX_CHANNELS = 128`) с безопасным пробингом лимита драйвера; очистка флага ошибок OpenAL без утечки невыброшенных `Exception`; мьют источника перед стартом воспроизведения для исключения стартовых щелчков на асинхронном WASAPI-потоке; исправлена обработка буферов и `EOF` при декодировании `.ogg`. |
| [`src/game/XSound.pas`](../src/game/XSound.pas) + [`src/vendor/glscene-audio/oggvorbis.pas`](../src/vendor/glscene-audio/oggvorbis.pas) | На Win64 полностью заблокирована попытка загрузки 32-битной `fmod.dll` (маршрутизация на OpenAL Soft x64); исправлена логика эмбиентных потоков при высоком FPS (>60 Гц) и 64-битные сигнатуры `oggvorbis`. |
| **Проверка точности** | Проведена автоматическая сверка декодирования и рендера: **`DiffRMS = 0,5`** относительно Win32-эталона, **`325 / 325`** игровых `.ogg`-файлов проходят без единой ошибки и без щелчков. |

---

## 9. Система реплеев, UI в стиле «Казаков 3» и Настройки порта

### Двунаправленная перемотка реплеев без микрофризов

- **[`src/engine_ext/XReplayScrubber.pas`](../src/engine_ext/XReplayScrubber.pas) + [`src/game/XRecordManager.pas`](../src/game/XRecordManager.pas) + [`src/game/XProject.pas`](../src/game/XProject.pas):**
  - **Мгновенная перемотка назад и вперёд** (`-10с`, `-30с`, клик по таймлайну, покадровый шаг `±1` тик, скорости `0.25×..32×`, пауза/пуск).
  - **Динамические снапшоты (`FReplayFastDynamicSnapshot`, `DynamicOnly = True`):** при снятии и восстановлении ключевых кадров реплея не пересохраняется и не перестраивается неизменная статика террейна/карты — восстановление занимает миллисекунды вместо секунд.
  - **Фоновое сжатие без статтеров (`AddKeyframeStreamAsync` / `AddKeyframeOwnedStreamAsync`):** чистый Pascal **FastLZ + RLE** (`~5,48×` сжатие) + двойной **CRC32** выполняются в отдельном фоновом потоке, освобождая главный игровой цикл от фризов.
  - **64-битный FNV-1a хеш состояния (`StateHash: QWord`):** вычисляется для каждого ключевого кадра как технологический задел под детектор рассинхронизаций (OOS) и **авто-ресинк в мультиплеере**.
  - **Кулдаун по реальному времени (`ReplaySnapshotMinRealSec`, по умолчанию `25 с`):** предотвращает спам снапшотами при ускоренной промотке `8×`–`32×`.
  - **Ручной снимок (`RequestManualReplaySnapshot` / кнопка «Снимок»):** позволяет мгновенно зафиксировать ключевой момент сражения вручную.
  - **Умное прореживание памяти (`TKeyframeStore`):** при достижении лимита памяти (по умолчанию `48` снимков / `512 МБ` на Win64) сохраняет якорь старта (`Tick 0`) и последний кадр, плавно прореживая промежуточные (`15с → 30с → 60с`), сохраняя перематываемость всего многочасового матча.

### Нативный UI в стиле *Cossacks 3*, FPS HUD и панель «Настройки порта Win64»

- **[`src/engine_ext/XReplayLiveOverlay.pas`](../src/engine_ext/XReplayLiveOverlay.pas):**
  - Встроенный OpenGL 2D UI-движок в аутентичной стилистике *Cossacks 3*: кэшированный GDI TrueType шрифт **`Georgia`** (13px / 15px / 19px Bold) с полной **кириллицей** и **табличными цифрами** (не «прыгают» по ширине), процедурные текстуры состаренного пергамента и тёмного дуба, кованые бронзово-стальные рамки и кожаные кнопки.
  - **Недёргающийся FPS / Perf HUD:** троттлинг обновления текста раз в **`250 мс`** (режимы: Выкл / `FPS` / `FPS + ms + RAM`, выбор любого из 4 углов экрана).
  - **Сворачиваемая панель управления реплеем:** таймлайн с маркерами снятых снапшотов, перематывание кликом/перетаскиванием, кнопки `-30с`/`-10с`/`Пауза`/`+10с`/`Снимок`, выбор скорости и кнопка сворачивания (`ReplayOverlayCollapsed`).
- **[`src/engine_ext/XNativeSettingsInjector.pas`](../src/engine_ext/XNativeSettingsInjector.pas):**
  - Точное обнаружение нативного экрана настроек игры (`IsNativeSettingsOpen`: GUI-элемент `'Settings'` и его дочерний диалог `'main'`) с автоматической стыковкой пергаментной боковой панели **«Настройки порта Win64»** прямо рядом с окном настроек, плюс быстрый вызов по **`F10`** в любом месте игры.
  - 10 живых параметров прямо в игре: Borderless Fullscreen, режим FPS HUD, угол FPS HUD, быстрый отклик юнитов, авто-снапшоты реплеев, интервал снапшотов, панель реплея, `XScriptJIT64`, VSync (Off/On/Adaptive), лимит FPS.
- **[`src/engine_ext/XPortSettings.pas`](../src/engine_ext/XPortSettings.pas) + [`src/game/frmConfig.pas`](../src/game/frmConfig.pas) + [`CONFIG_COSSACKS64.bat`](../CONFIG_COSSACKS64.bat):**
  - Централизованное хранилище `TPortSettings` с полиглот-совместимым сохранением в **`cossacks64.ini`** (сохраняет нативные блоки `section.begin ... section.end` *Cossacks 3*, секцию `[Win64Port]`, синхронизирует `[FastBoot] SkipHelloScreen` и автоматически перегенерирует `alsoft.ini` при изменении аудионастроек).
  - Расширенный лаунчер-конфигуратор `frmConfig` и ярлык [`CONFIG_COSSACKS64.bat`](../CONFIG_COSSACKS64.bat) для настройки порта до запуска игры.

---

## 10. Инструменты разработки, песочница и диагностика (`tools/`)

| Инструмент / Скрипт | Назначение и ключевые возможности |
| --- | --- |
| [`tools/build_win64.py`](../tools/build_win64.py) | Сборка `src/engine.dpr` локальным тулчейном **FPC 3.2.2 + Lazarus 3.8 LCL** (`.local/fpc64`, без загрязнения глобального `PATH`) в `.local/build_win64/exe/cossacks64.exe` (`-O3`, `-Xm` генерация `.map`, `--clean`, `--opt 0..3`, `--debug`, `--json` диагностика). |
| [`tools/build_standalone.py`](../tools/build_standalone.py) | Однокомандная сборка Win32 `src/engine.dpr` через `DCC32.EXE` за ~7 с + автоматический VCL-патч `Graphics.pas` (`BI_RGB`) + **11/11** PE-проверок (`--verify-pe`, `--map`, `--incremental`, `--json`). |
| [`tools/run_win64_sandbox.py`](../tools/run_win64_sandbox.py) | Изолированный запуск `cossacks64.exe` поверх установленной игры через **NTFS junctions** (безопасное удаление только через `rmdir`, без касания Steam-папки и `Documents\cossacks`), автоматическая генерация `alsoft.ini`, двусторонняя синхронизация реплеев, режимы `--smoke`, `--diag-smoke`, снятие скриншотов и парсинг логов. |
| [`tools/run_win32_sandbox.py`](../tools/run_win32_sandbox.py) | Аналогичная изолированная песочница для проверки Win32 standalone-сборки (`cossacks.exe`) и сравнения паритета Win32 ↔ Win64. |
| [`tools/profile_win64_perf.py`](../tools/profile_win64_perf.py) | **Read-only live CPU семплирующий профайлер** на чистом Python + Win32 `ctypes`: подключается к живому процессу (`--pid`) с правами только `PROCESS_QUERY_INFORMATION \| PROCESS_VM_READ`, семплирует `RIP` и стек главного и рабочих потоков, резолвит точные символы по `.local/build_win64/exe/cossacks64.map` с учётом ASLR и формирует отчёт/JSON по горячим подсистемам (есть также `--launch-sandbox` и `--self-test`). |
| [`tools/test_engine_suite.py`](../tools/test_engine_suite.py) | Единый автоматический тест-сьют проверки Win32, Win64 и dual-target самотестов модулей `src/engine_ext/` (`--all --strict-win64-engine`). |
| [`tools/bench_engine.py`](../tools/bench_engine.py) | Автоматический прогон микробенчмарков и нагрузочных тестов всех модулей `engine_ext` (Win64 и Win32). |
| [`tools/configure_engine.py`](../tools/configure_engine.py) | Конфигуратор INI-пресетов (`potato`, `balanced`, `ultra`, `esports`, `replay`, `c3ai`). |
| [`tools/fetch_win64_runtime_dlls.py`](../tools/fetch_win64_runtime_dlls.py) | Загрузка и верификация 64-битных runtime-библиотек (`OpenAL32.dll` / OpenAL Soft x64, `libogg`, `libvorbis`, `libvorbisfile`, генерация и проверка `alsoft.ini`). |
| [`tools/install_steam_win64.py`](../tools/install_steam_win64.py) · [`INSTALL_TO_STEAM.bat`](../INSTALL_TO_STEAM.bat) · [`RESTORE_STEAM_ORIGINAL.bat`](../RESTORE_STEAM_ORIGINAL.bat) | Безопасная и полностью обратимая интеграция Win64-сборки прямо в Steam: бэкапит оригинальный Win32 `cossacks.exe` в `cossacks.exe.steam_backup`, раскладывает 64-битные `OpenAL32.dll`, `ogg.dll`, `vorbis.dll`, `vorbisfile.dll`, `alsoft.ini` и `steam_api64.dll` в изолированную подпапку `win64\` (не трогая 32-битные DLL, `editor.exe`, `config.exe`, `modman.exe`, `data/`, `dlcs/` и `mods/`) и ставит Win64 `cossacks.exe` для запуска кнопкой **«Играть»** в Steam (откат за 1 секунду через `RESTORE_STEAM_ORIGINAL.bat`). |
| [`PLAY_COSSACKS64.bat`](../PLAY_COSSACKS64.bat) · [`PLAY_COSSACKS32.bat`](../PLAY_COSSACKS32.bat) · [`CONFIG_COSSACKS64.bat`](../CONFIG_COSSACKS64.bat) | Удобные Windows-лаунчеры в корне репозитория для мгновенного запуска Win64-песочницы, Win32-песочницы и окна конфигурации порта. |

---

## 11. Все новые модули `src/engine_ext/` (26 модулей)

Все модули написаны на чистом Object Pascal с поддержкой **FPC 3.2.2 (`x86_64-win64`, `-Mdelphi`)** и **Delphi 7.1 (`i386-win32`)** (либо лёгкой Win32-заглушкой для Win64-специфичных модулей).

| № | Модуль | Строк | Назначение | Статус интеграции |
| :-: | --- | --: | --- | --- |
| 1 | [`XScriptJIT64.pas`](../src/engine_ext/XScriptJIT64.pas) | 8 017 | Нативный x86-64 JIT-компилятор байткода скриптов (65 опкодов, 20 peephole-слияний, 17 SSE2/x64 math-интринсиков, 15 быстрых хост-диспетчеров, анализ raw-локалов, до 41×) | **Вшит и включён по умолчанию** (`dsProgram`, `XProject`) |
| 2 | [`XScriptBytecodeVM.pas`](../src/engine_ext/XScriptBytecodeVM.pas) | 5 342 | Портативная 64-битная регистрово-стековая байткод-ВМ (65 опкодов, `O(1)` `IsBytecodeEntryPoint`, 11+ строковых опкодов, 256 КБ bump-арена, `FastScalarCall`, `173,9M` опк/с) | **Вшит** (`dsCompiler`, `dsProgram`, `XDMScript`, `XStateMachine`) |
| 3 | [`XReplayScrubber.pas`](../src/engine_ext/XReplayScrubber.pas) | 4 434 | Двунаправленная перемотка реплеев, FastLZ+RLE сжатие в фоновом потоке, 64-битный FNV-1a `StateHash`, динамические снапшоты, умное прореживание и закладки | **Вшит** (`XRecordManager`, `XProject`) |
| 4 | [`XReplayLiveOverlay.pas`](../src/engine_ext/XReplayLiveOverlay.pas) | 3 916 | OpenGL 2D UI-движок в стиле «Казаков 3» (`Georgia` кириллица + табличные цифры, пергамент/дуб), zero-jitter FPS HUD (`250 мс`) и сворачиваемая панель реплея | **Вшит** (`XProject`, `XRenderer`) |
| 5 | [`XFastBoot.pas`](../src/engine_ext/XFastBoot.pas) | 3 636 | Бинарный кэш индекса VFS/PAK `'C3BC'` (`50k` записей за `8,76 мс`) + 8-поточный предзагрузчик ассетов (`607,9 MiB/s`) | Готов и проверен тестами (dual-target PASS) |
| 6 | [`XSpatialGridFast.pas`](../src/engine_ext/XSpatialGridFast.pas) | 3 242 | Zero-alloc плоская SoA пространственная сетка (`20k` юнитов за `0,121 мс`, `63,5×` быстрее) + тайм-слайсинг планировщик ИИ `TAIBudgetScheduler` | Готов и проверен тестами (dual-target PASS) |
| 7 | [`XReplayHudController.pas`](../src/engine_ext/XReplayHudController.pas) | 3 206 | Профессиональный Observer HUD для реплеев (вкладки F1–F8: экономика, армия, POV, графики, сравнения игроков) | Готов и проверен тестами (dual-target PASS) |
| 8 | [`XAssetCache.pas`](../src/engine_ext/XAssetCache.pas) | 3 066 | Потокобезопасный 64-битный LRU RAM-кэш ассетов VFS с zero-copy потоками чтения (до `64 GiB`, `3,64M ops/s`) | **Вшит** (`OSWApplicationFileIO`) |
| 9 | [`XFastFowTerrain.pas`](../src/engine_ext/XFastFowTerrain.pas) | 2 847 | SWAR `GL_R8` ускоритель тумана войны (`0,260 мс/кадр`) и чанковый кэш террейна (`5,3 мкс/чанк`) | Готов и проверен тестами (dual-target PASS) |
| 10 | [`XInputModern.pas`](../src/engine_ext/XInputModern.pas) | 2 796 | Современная раскладка ввода: QWER Grid, SC2 Steal-groups, быстрый каст и ремаппинг клавиш | Готов и проверен тестами (dual-target PASS) |
| 11 | [`XHardwareScaler.pas`](../src/engine_ext/XHardwareScaler.pas) | 2 779 | Универсальный авто-тюнер качества графики (от встроек Potato до 4K 240 Гц RTX) с анти-фликер динамическим масштабированием | Готов и проверен тестами (dual-target PASS) |
| 12 | [`XModBridgeAPI.pas`](../src/engine_ext/XModBridgeAPI.pas) | 2 724 | 60 Гц Named-Pipe JSON-RPC мост для `c3ai` + C-ABI интерфейс для нативных DLL-модов | Готов и проверен тестами (dual-target PASS) |
| 13 | [`XBatchRenderer.pas`](../src/engine_ext/XBatchRenderer.pas) | 2 580 | 64-байтный GPU-инстансинг пайплайн (`TUnitInstanceData`), 6-плоскостной frustum culling и LOD-группировка (`20k` юнитов за `0,791 мс`, `201×` меньше draw calls) | Готов к фазе GPU Instancing (dual-target PASS) |
| 14 | [`XAudioModern.pas`](../src/engine_ext/XAudioModern.pas) | 2 409 | Менеджер микшера OpenAL Soft (128–256 голосов, приоритетный voice-stealing, плавные рампы при Alt-Tab и дакинг голоса) | Готов и проверен тестами (dual-target PASS) |
| 15 | [`XPathfindMT.pas`](../src/engine_ext/XPathfindMT.pas) | 2 329 | Многопоточный пул поиска пути JPS / A* (`19,58×`, `7 747 путей/с`) с побитовым детерминизмом Win32 == Win64 | **Вшит** (`XPath`) |
| 16 | [`XDesyncInspector.pas`](../src/engine_ext/XDesyncInspector.pas) | 2 320 | Потиковый детектор рассинхронизаций (FNV64 + CRC32) с атрибуцией виновной подсистемы | Готов и проверен тестами (dual-target PASS) |
| 17 | [`XPerfProfiler.pas`](../src/engine_ext/XPerfProfiler.pas) | 2 316 | Встроенный инструментальный профайлер с экспортом в Perfetto JSON (`62 нс/пара`) | Готов и проверен тестами (dual-target PASS) |
| 18 | [`XModManager.pas`](../src/engine_ext/XModManager.pas) | 2 254 | Менеджер модов: граф зависимостей, порядок загрузки, обнаружение конфликтов и песочница оверлеев | Готов и проверен тестами (dual-target PASS) |
| 19 | [`XEngineExtHub.pas`](../src/engine_ext/XEngineExtHub.pas) | 2 161 | Единый координатор жизненного цикла и INI-конфигурации расширений (`0` байт утечек под `HeapTrc`) | Готов и проверен тестами (dual-target PASS) |
| 20 | [`XScriptHandleTable.pas`](../src/engine_ext/XScriptHandleTable.pas) | 1 807 | Генерационная 31-битная таблица хендлов для безопасного моста 64-битных указателей в 32-битные скриптовые `Integer` (`12 нс/оп`) | **Вшит повсеместно** (`37` юнитов ядра и скриптов) |
| 21 | [`XCrashGuard.pas`](../src/engine_ext/XCrashGuard.pas) | 1 792 | Перехватчик критических ошибок и генератор `dbghelp.dll` MiniDump + диагностических логов (`logs/`) | **Вшит** (`engine.dpr`) |
| 22 | [`XCameraModern.pas`](../src/engine_ext/XCameraModern.pas) | 1 387 | Плавная камера с разблокированной высотой зума (до `8000`) и ultrawide Hor+ FOV | **Вшит** (`XCamera`) |
| 23 | [`XDisplayModern.pas`](../src/engine_ext/XDisplayModern.pas) | 1 337 | Per-Monitor v2 DPI, мгновенный Borderless Fullscreen и гибридный QPC frame pacer | **Вшит** (`engine.dpr`, `WinMain`) |
| 24 | [`XNativeSettingsInjector.pas`](../src/engine_ext/XNativeSettingsInjector.pas) | 892 | Нативная пергаментная боковая панель «Настройки порта Win64» внутри игрового экрана `'Settings'` + `F10` | **Вшит** (`XProject`, `XRenderer`) |
| 25 | [`XPortSettings.pas`](../src/engine_ext/XPortSettings.pas) | 878 | Централизованные настройки Win64-порта (`cossacks64.ini`, `[Win64Port]`, `[FastBoot]`, синхронизация `alsoft.ini`) | **Вшит** (`WinMain`, `frmConfig`, `XProject`, `XRecordManager`, `XCollisionMask`, `XGameObject`, `XPlayer`) |
| 26 | [`XScriptWin64FFI.pas`](../src/engine_ext/XScriptWin64FFI.pas) | 744 | Microsoft x64 ABI FFI-трамплин для всех `4 854` `XDScript*` + `18` `dsTypeString` `stdcall`-коллбеков (до 32 ABI-слотов) | **Вшит** (`dsCompiler`, `XScriptBytecodeVM`, `XScriptJIT64`) |

---

- **GPU Hardware Instancing внутри родных GLSL-шейдеров `TXLightShader` и потоковые VBO ([XGPUInstancer.pas](../src/engine_ext/XGPUInstancer.pas), [XLightShader.pas](../src/game/XLightShader.pas), [XLODActor.pas](../src/game/XLODActor.pas), [XSpacePartition.pas](../src/game/XSpacePartition.pas)):**
  - Новый модуль `XGPUInstancer.pas`: кэш статических GPU VBO+IBO (32-байт выровненные вершины + опциональный компаньон-VBO вершинных цветов `ColorVboId` для деревьев), аппаратный инстанс-батчер на `glDrawElementsInstanced` + `glVertexAttribDivisor` (строго на атрибутах `4..7`, не конфликтующих с `gl_Vertex`/`gl_Normal`/`gl_Color`/`gl_MultiTexCoord0`), 4-слотовый кольцевой потоковый `GL_STREAM_DRAW` VBO (`GpuStreamDrawPooledArrays` в `EndPoolRenderDrawArrays`) и строгое сохранение/восстановление состояния OpenGL.
  - Авто-генерация инстанс-вариантов вертексных шейдеров в `TXCustomShader` (`GenerateInstancedVertexSource` + `GetOrCreateInstancedProgram` + `UploadInstancedUniforms` с точным кофакторным `_instNormalMat()` и оригинальным нетронутым фрагментным шейдером): **100% деревьев (`tree.pvl/ppl.id6` с `GotColors`), скал/пропов и зданий (`build.pvl/ppl.sm.id7` с группировкой по `custColor` цветов наций и сохранением дочерних флагов/дыма)** рисуются батчами `glDrawElementsInstanced` (снижение числа draw-call'ов на 95–99%).
  - Поддержка обоих классов `TXGameObject` (`FActor: TXLODProxyActor`) и прямых `TXLODProxyActor` в `TXSpacePartition.DoRenderMatPool`.
- **Статические GPU VBO для террейна ([XHeightField.pas](../src/game/XHeightField.pas)):**
  - Замена устаревших OpenGL 1.1 display-листов (`glNewList`/`glCallList`) на нативные `TOSWVBOArrayBufferHandle` (`DetailVBO` 56 Б/вершина + `DepthVBO` 48 Б/вершина) с сохранением мультитекстурирования, скальных нормалей и строгой изоляцией состояния OpenGL + геометрический рост `AddQuad` и 8× меньше вызовов `GetCliffProxy`.
- **Исправление обрезки и синего тумана на отдалении ([XProject.pas](../src/game/XProject.pas), [XEnvironment.pas](../src/game/XEnvironment.pas), [XFOWRender.pas](../src/game/XFOWRender.pas)):**
  - `ExtendedCameraZoom` синхронно масштабирует `Cam.DepthOfView`, `FogStart`/`FogEnd`/`GL_FOG_DENSITY` прямо в `TXEnvironment.DoUpdate` + `ApplyFog(False)` в `TXEnvironment.DoRender`.
  - В `TOSWFOWRender.BuildList` отключается `stFog` на время отрисовки чёрного тумана войны, чтобы неразведанная область оставалась чёрной, а не синела на любом зуме.
- **Побитовая перемотка реплеев назад/вперёд (строго в RAM) и 1440p/4K масштабирование UI ([XProject.pas](../src/game/XProject.pas), [XRecordManager.pas](../src/game/XRecordManager.pas), [XReplayLiveOverlay.pas](../src/engine_ext/XReplayLiveOverlay.pas)):**
  - Динамические снапшоты всегда сохраняют/восстанавливают `DMScript` (`FastDynScriptBegin..End`), точную таблицу UID `SpacePartition` (`FUniqueObjects.Count`, `FUniqNullIndex`, `FUseUniqNullIndex`, `FUniqIdCounter`) и `DateTimeManager` (`ReplaySnapMetaBegin..End`), полностью устраняя `created invalid uid` и `EAccessViolation` при откате.
  - Перед восстановлением снапшота синхронно очищаются `PathDataThreadClean`, `FDestructionQueue` и `FQueuedPackages`.
  - Панель реплея (`840×78` база → `1120×104` на 1440p, `1260×117` на 4K) и FPS-плашка автоматически масштабируются под высокое разрешение.
- **Детерминированное 60× ускорение генерации карт (ноль кэшей на диске, [XDScriptMap.pas](../src/game/XDScriptMap.pas), [XDScriptMisc.pas](../src/game/XDScriptMisc.pas), [XMapGenerator.pas](../src/game/XMapGenerator.pas)):**
  - `DScriptMapDrawCollision`: пакетный `UpdateRectPathCellChanged` вместо 256× пересчётов на 16×16 блок (**~256× ускорение** на очистке карты, минус 417 млн лишних проходов) + fast-path для `radius <= 1`.
  - `DScriptGetBitmapPixel`/`SetBitmapPixel`: 4-слотовый прямой указатель на сырые пиксели + `gByteToUnitSingle` LUT (без `try..except`, `SRWLOCK` и GDI `GetDIBits` на каждый из 3–4 млн пикселей).
  - `DScriptGetMapCollisionTag`/`InRadius` (6.4–15 млн вызовов), `DScriptMapGetTileIndexByTileBlock` (O(1) 64-слотовый кэш вместо 25–50 млн `SameText`), `CopyTileMapToTerrain`/`MapReplaceTiles` (минус 1.6 млн ложных `DoRayCast`), без-аллокационные `StrPos`/`IntToStr` и быстрые `GenerateHills`/`GenerateAngleMap`/`MakeThermalErosion`.
- **Реальный 64-битный мост Steamworks (`steam_api64.dll`), Steam Workshop, side-by-side интеграция `win64\` в Steam и многоядерный пул потоков ([XSteamStub64.pas](../src/compat/XSteamStub64.pas), [steamwrap.pas](../src/game/steamwrap.pas), [OSWSMOpenAL.pas](../src/framework/OSWSMOpenAL.pas), [XBatchRenderer.pas](../src/engine_ext/XBatchRenderer.pas)):**
  - `XSteamStub64.pas` + `steamwrap.pas`: динамическая загрузка `win64\steam_api64.dll` (AppID `333420` через переменные окружения в RAM, живое подключение к `steamclient64.dll` и 64-битному оверлею `gameoverlayrenderer64.dll`, прозрачный оффлайн-фолбэк при отсутствии DLL). В `BindSteamWrapStubs` привязаны все **171** указателя Steamworks (`0` незаполненных из `152` используемых игрой), включая `SteamUser_GetAuthSessionTicket`/`BeginAuthSession`, полный `SteamUGC` (`RequestUGCDetails`, `SubscribeItem`, `UnsubscribeItem`, `GetItemInstallInfo` с обнулением буфера `Folder`), `SteamFriends`, `SteamUserStats`, `SteamMatchmaking`, `SteamNetworking`, `SteamApps` и `SteamAppList` — полностью устранены `EAccessViolation` в `SteamPrepareWorkshop` и загрузке модов Steam Workshop.
  - `OSWSMOpenAL.pas`: приоритетный поиск 64-битных `OpenAL32.dll`, `ogg.dll`, `vorbis.dll`, `vorbisfile.dll` в подпапке `win64\` рядом с exe с проверкой PE AMD64 (`0x8664`) и автоматической установкой `ALSOFT_CONF` на `win64\alsoft.ini` — позволяет запускать Win64 `cossacks.exe` прямо из папки Steam без конфликта с 32-битными DLL оригинала и утилит (`editor.exe`, `modman.exe`).
  - `XBatchRenderer.pas`: постоянный многоядерный пул `TFrameWorkerPool` (`FramePoolParallelFor`, до 9 потоков, пробуждение за **~4 мкс**, `30/30` тестов PASS под Win64 и Win32).
- **Оптимизации материалов, ShaderLOD, ProxyActor, Terrain MinMax и 2D SAT (`OSWTexture.pas`, `XShaderLOD.pas`, `XLODProxyActor.pas`, `XTerrain.pas`, `XSpacePartition.pas`):**
  - `OSWTexture.pas`: убран двойной `Disable/Enable(stAlphaTest)` на деревьях/листве и 18 лишних fixed-function GL-вызовов в `TOSWShaderTexEx.Apply/UnApply` при активном GLSL.
  - `XShaderLOD.pas` и `XLODProxyActor.pas`: убрана 5-уровневая цепочка указателей в `ToPoolFast*` и лишние пересчёты анимации для статических деревьев/зданий.
  - `XTerrain.pas`: 2-слотовый LRU-кэш `GetMinMaxHeightInQuad` (`FarQuad` + `VisibleQuad`) с прямым обходом `BlockBounds` (`4.37% → ~0%` CPU).
  - `XSpacePartition.pas` + `XFOWRender.pas`: точный 2D SAT-тест секторов (`TFastQuad2D`), линейный обход памяти секторов, инлайн `FastListAdd`/`FastAddShaderLOD*`, кэш `FCachedInsideFrustum` и безопасное отсечение полностью чёрных неразведанных секторов (запас +2/+4 клетки).

---

## 12. В работе / Ближайшие крупные апгрейды

Следующий этап модернизации опирается на уже готовые фундаментные модули и подробный аудит [`docs/OPENGL_MODERNIZATION_PLAN.md`](OPENGL_MODERNIZATION_PLAN.md) / [`docs/NETCODE_MODERNIZATION_PLAN.md`](NETCODE_MODERNIZATION_PLAN.md):

1. **GPU Hardware Instancing (`glDrawElementsInstanced` + статические VBO/IBO):**
   - Подключение готового [`XBatchRenderer.pas`](../src/engine_ext/XBatchRenderer.pas) к `TXSpacePartition` / `TXLODActor` для переноса матричных трансформаций и скиннинга юнитов с CPU на GPU.
   - Отказ от передачи миллионных client-side массивов через PCIe на каждый кадр (цель: сокращение draw calls и CPU-нагрузки в битвах на 10 000–30 000+ юнитов в разы).
2. **Многопоточный frustum culling и сборка GPU-инстансов:**
   - Параллельный обход секторов `TXSpacePartition`, отсечение по пирамиде видимости, выбор LOD и упаковка 64-байтных буферов `TUnitInstanceData` на рабочих потоках CPU.
3. **VBO-батчинг террейна и отказ от legacy OpenGL Display Lists:**
   - Перенос чанков [`XTerrain.pas`](../src/game/XTerrain.pas) и воды с `glCallList` / клиентских массивов в статические и динамические VBO/VAO (интеграция чанкового кэша [`XFastFowTerrain.pas`](../src/engine_ext/XFastFowTerrain.pas)), а также снятие устаревшего запрета MSAA FBO на современных видеокартах AMD/NVIDIA.
4. **Дальнейшее подключение готовых модулей `src/engine_ext/` в основной игровой цикл:**
   - `XFastBoot` (ускорение холодного старта за счёт `'C3BC'` кэша и MT-предзагрузки), `XSpatialGridFast` (ускорение поиска целей ИИ в крупных сражениях), `XModBridgeAPI` (живой 60 Гц мост для `c3ai` и нативных DLL-модов) и `XDesyncInspector` + авто-ресинк мультиплеера на базе уже готовых 64-битных `StateHash` снапшотов.

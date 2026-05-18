# native_mods/ — DLL-моды через инъекцию

Здесь живут нативные (C/C++) моды для Cossacks 3, которые подгружаются
в игру через классический Windows-инжектор: `CreateProcess(SUSPENDED)` +
`CreateRemoteThread(LoadLibrary)`.

В отличие от скриптовых модов (`data/scripts/*.script`), нативные моды
могут:

- хукать произвольные функции внутри `cossacks.exe` (через MinHook /
  detour-патчинг);
- читать/писать любые глобалы (`DAT_xxx` адреса из cossacks-deep);
- логировать game state в реальном времени без модификации экзешника
  на диске.

⚠ Распространять эти моды публично нельзя — они работают за счёт RE
найденных адресов, что может попадать под DMCA. Это инструментарий
для частного исследования.

## Содержимое

| Поддиректория | Назначение |
|---|---|
| `hello_inject/` | Минимальный POC: DLL пишет в `C:\Temp\cossacks_inject.log` строку про `DLL_PROCESS_ATTACH`. Цель — доказать, что инъекция работает end-to-end. |

Следующие итерации (после `hello_inject`) будут содержать:

- `starting_resources/` — хук точки выдачи стартовых ресурсов, чтобы
  модифицировать множитель (например, давать игроку 10× обычного
  старта).
- `event_logger/` — хук на сериализатор сетевых событий, чтобы дампить
  каждый посланный/принятый пакет с человеко-читаемой расшифровкой.

## Требования

- **MSVC 2022 Community** (или Build Tools) с workload «Desktop
  development with C++» — нужен `cl.exe` x86 и `vcvars32.bat`.
- **Python 3.x** (64-bit или 32-bit — инжектор работает в обоих режимах).
- Cossacks 3 установлен через Steam (`C:\Program Files (x86)\Steam\
  steamapps\common\Cossacks 3\cossacks.exe`).

## Пайплайн разработки нового мода

1. Скопировать `hello_inject/` под новым именем.
2. Заменить `hello.cpp` на нужную логику (использовать MinHook для
   хуков, см. секцию ниже).
3. Перебилдить через `build.bat`.
4. Запустить через `inject.py` (опционально с аргументами игры).

## Инжектор (`inject.py`)

Универсальный — работает и для cossacks.exe, и для любого 32-bit exe.

```sh
# Запустить cossacks.exe с инъекцией hello.dll
python hello_inject/inject.py

# Указать другой target (например, для отладки на ping)
python hello_inject/inject.py C:\Windows\SysWOW64\ping.exe -n 30 127.0.0.1
```

Внутренний алгоритм:

1. `CreateProcessA(... CREATE_SUSPENDED ...)` — порождаем целевой процесс,
   главный поток создан, но **приостановлен** (suspend count = 1).
2. (Только когда инжектор 64-bit, а target 32-bit) Кратковременно
   `NtResumeProcess` → `Sleep(100ms)` → `SuspendThread(mainThread)`,
   чтобы WOW64 успел загрузить 32-битный `kernel32.dll` в адресное
   пространство target'а. Без этого `CreateToolhelp32Snapshot`
   возвращает `ERROR_PARTIAL_COPY (299)`. Важно: re-suspend идёт
   **только главному потоку**, не всему процессу — иначе loader
   helper-потоки, спавнящиеся за время WOW64-init'а, замораживаются
   удерживая loader lock, и следующий remote `LoadLibraryA` намертво
   вешается в ожидании этого lock'а.
3. `VirtualAllocEx(target, ..., PAGE_READWRITE)` — выделяем буфер
   внутри target-процесса под путь к DLL.
4. `WriteProcessMemory` — пишем путь.
5. **Резолвим `LoadLibraryA` в target-процессе.** Это самая хитрая
   часть для 64→32 инъекций: в нашем (64-bit) Python `kernel32.dll`
   загружен по совершенно другому адресу, чем 32-битный `kernel32`
   в target'е. Решение:
   - находим базу target-овского `kernel32.dll` через
     `CreateToolhelp32Snapshot(TH32CS_SNAPMODULE | TH32CS_SNAPMODULE32)`;
   - парсим `C:\Windows\SysWOW64\kernel32.dll` на диске (мини PE-парсер
     прямо в `inject.py`, без `pefile`-зависимости) — достаём RVA
     `LoadLibraryA`;
   - суммируем: `target_loadlib = target_kernel32_base + LoadLibraryA_RVA`.
6. `CreateRemoteThread(target, ..., target_loadlib, dll_path_buf, ...)`
   — стартует удалённый поток, который вызывает `LoadLibraryA(dll_path)`,
   что триггерит `DllMain(DLL_PROCESS_ATTACH)` в нашей DLL.
7. `WaitForSingleObject` — ждём пока `LoadLibrary` отработает.
8. `ResumeThread(pi.hThread)` — отпускаем главный поток target'а,
   game/ping начинает нормальную работу.

Когда инжектор 32-bit (`py -3.x-32`), цикл `NtResumeProcess`/PE-парсинг
не нужен — наш `kernel32` идентичен target'овскому, и обычный
`GetModuleHandleA + GetProcAddress` работает. Код в `inject.py`
автоматически детектит это через `ctypes.sizeof(c_void_p)`.

## Подводные грабли (на которых наступили)

- **`ctypes` без `restype`/`argtypes` на 64-bit Python.** Дефолтный
  `restype = c_int` обрезает указатели старше 4 GB → `GetProcAddress`
  возвращает фальшивый 0. Все WinAPI вызовы в `inject.py` имеют
  явные типы.
- **`ERROR_PARTIAL_COPY (299)` от `CreateToolhelp32Snapshot`.** На
  свежезаспавненный 32-битный процесс из 64-битного кода. Лечится
  кратковременным `NtResumeProcess` для WOW64-инициализации.
- **Target с быстрым exit (`ping.exe` без аргументов).** За 100 ms
  WOW64-cycle процесс успевает выпечатать help и закрыться → следующий
  `VirtualAllocEx` падает с `ACCESS_DENIED`. Передавать target'у
  аргументы, чтобы он не помер сразу.
- **Loader-lock deadlock при `NtSuspendProcess`.** Первая версия
  использовала `NtSuspendProcess` для re-suspend после WOW64-init.
  Внутри `cossacks.exe` (но не `ping.exe`) loader спавнит helper-потоки,
  которые в момент re-suspend могли держать loader lock; remote
  `LoadLibraryA` потом висел в `WaitForSingleObject` навсегда. Лечение —
  re-suspend только главного потока через `SuspendThread`, helper-потокам
  даём добежать.

## Что дальше — Phase 2 (хуки в cossacks.exe)

`hello_inject` подтверждает что DLL грузится. Следующий шаг — хукнуть
конкретную функцию внутри `cossacks.exe`. Минимальная схема:

```cpp
// в DllMain после DLL_PROCESS_ATTACH:
HMODULE host = GetModuleHandleA(nullptr);  // = базовый адрес cossacks.exe
uintptr_t base = (uintptr_t)host;
uintptr_t target = base + 0xXXXXXX;  // RVA нужной функции

// MinHook (https://github.com/TsudaKageyu/minhook) — header-only,
// 32-bit поддерживается:
MH_Initialize();
MH_CreateHook((void*)target, &our_replacement, (void**)&original_call);
MH_EnableHook((void*)target);
```

После этого все вызовы target'а пойдут через `our_replacement`. Внутри
делаем что хотим, потом (опционально) зовём `original_call` чтобы вернуть
control исходному коду.

**Бонус: ASLR в `cossacks.exe` выключен** (`DllCharacteristics = 0x0000`,
Delphi-дефолт без `/DYNAMICBASE`). Image base всегда `0x00400000`, потому
адреса из Ghidra/IDR (типа `0x00685948` для `RecordSynchEnd`) можно
жёстко прибивать как **абсолютные** — без `GetModuleHandleA(nullptr)+RVA`
математики. POC `hello_inject` это подтвердил: `base=0x00400000` в логе.

| DllCharacteristic | Значение | Эффект |
|---|---|---|
| `DYNAMIC_BASE (0x0040)` | **off** | image base зафиксирован |
| `NX_COMPAT (0x0100)` | **off** | DEP опционально выключаем флагом |
| `HIGH_ENTROPY (0x0020)` | **off** | (не релевантно для x86) |

## Перекрёстные ссылки

- `findings/meta/data_globals_registry.md` — список DAT_xxx адресов
  глобалов, которые можно читать/писать через инъекцию.
- `findings/systems/replay_storage.md` §«Mod-уровневое исправление» —
  пример где инъекция была бы полезна (forced flush replay'я).
- `findings/meta/decompilation_handbook.md` §11 — методология
  наименования функций, чтобы найти точку хука по имени, а не по
  адресу.

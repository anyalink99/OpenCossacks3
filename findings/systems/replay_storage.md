# Replay storage — RAM buffer vs disk streaming (feasibility)

Статус: feasibility study для модификации «писать повтор сразу на диск».
**Текущая реализация: replay полностью в RAM**, dump на диск только при
явном `UserProfileSaveReplay` от скрипта.

## TL;DR

| Что | Сейчас | Хочется (предложение игрока) |
|---|---|---|
| Replay-буфер во время игры | RAM (TMemoryStream-like, растёт через `_Stream_WriteBytes` → `FUN_005b4334` resize) | TFileStream, инкрементальная запись |
| RAM-расход за 1 час игры | ~50-200 MB | ~постоянный (буфер только текущего тика) |
| Сохранение в файл | Только при `UserProfileSaveReplay()` от скрипта (на game-end) | Continuous (файл уже на диске) |
| Поведение при крэше | Replay **полностью теряется** | Сохраняется до последнего flush'а |

## Текущая архитектура

### RecordManager + streams

(см. `systems/record_sync.md`, `meta/global_state.md` §2)

```
DMScriptRoot.submanager (TGameSubManager)
  └─ +0x6c → record_manager (TRecordManager)
       ├─ +0x118 → write_stream  ← THE RAM buffer
       └─ +0x128 → read_stream
```

Каждый `RecordCustomWrite*` (Integer/Float/Boolean/String/PackedFloat/
Buffer и т. д.) — пишет через `_Stream_WriteBytes`
(`0x005b4620`), который:

1. Если текущий `position` + `length` > `buffer_size` — вызывает
   `FUN_005b4334` (resize) с удвоением capacity.
2. `memcpy` данных в `buffer + position`.
3. Инкрементирует `position`.

То есть **стандартный Delphi TMemoryStream-паттерн**: один аллоцированный
блок памяти, который **геометрически растёт по мере записи**.

### Save-to-file

DWS-native `UserProfileSaveReplay(name, originalMap)` (`0x006c7c1c`) —
вызывается из скрипта (вероятно, из end-game/save hooks). Делает:

```c
// Псевдокод декомпиляции:
char *fullPath = ResolveProfilePath(name);                     // FUN_00738834
StopReplayRecording(submanager, /*save=*/1);                   // FUN_00712e88
fullPath = ResolveProfilePath(name);                           // дублирует — atomic write
WriteReplayToFile(submanager, fullPath, originalMap);          // FUN_007145d4 ← THE I/O
CleanupProfilePath(submanager.+0x190);                         // FUN_00738260
```

`FUN_007145d4` (WriteReplayToFile):

```c
SuspendUI(submanager);
_PathThread_Suspend(pathPool);              // pause workers (data race avoid)
fileHelper = CreateFileWriter(name, 0xffff, 0);    // FUN_004c32fc
WriteWholeReplay(submanager, fileHelper, originalMap);   // FUN_00714660 ← dump
_TObject_Free(fileHelper);
_PathThread_Resume(pathPool);
ResumeUI(submanager);
```

Это **single shot**: весь буфер из RAM пишется одним атомарным актом.
Никакой incremental flush.

## Почему это «плохо» (точка зрения игрока)

1. **RAM-расход растёт линейно с длительностью матча.** Buffer удваивается
   по необходимости, никогда не освобождается. Для 2-3 часового матча
   на 8 игроков — сотни мегабайт.
2. **Crash = total loss replay'а.** Замёрз драйвер, OOM, ctrl+alt+del —
   ничего не сохранилось.
3. **На младших ПК давление на page-file / swap.** Сам replay-buffer
   competes за RAM с remaining game state.

## Можно ли модом починить?

### Вариант A — Binary patch (полное решение)

**Что нужно:**
- В точке создания write_stream (RecordManager constructor / Init)
  заменить `TMemoryStream.Create` на `TFileStream.Create(path, fmCreate)`.
- Удалить (или обнулить) ресайз-логику `FUN_005b4334`.
- В `UserProfileSaveReplay` (= `FUN_007145d4`) заменить `WriteWholeReplay`
  на `FlushAndClose` (поскольку файл уже на диске).
- Управление именем файла: писать сначала во временное имя, на
  `UserProfileSaveReplay` — rename'ить в финальное.

**Что препятствует:**
- Это правка `cossacks.exe`. Чисто-DWS-мод НЕ покрывает.
- TFileStream ≠ TMemoryStream по интерфейсу для всех `_Stream_*`
  primitives. Возможно сработает (Delphi TStream is base), но требует
  тестирования на всех 30+ RecordCustomWrite* call sites.
- Нужно решать вопрос с `read_stream` (+0x128) — он используется для
  load'а, по той же RAM-логике. Менять и его — больше работы.

**Достижимо**, но это **engine-patch**, не мод-проект.

### Вариант B — Script-side rolling autosave

**Что:** дёрнуть `UserProfileSaveReplay` из скрипта раз в N секунд
(например, в `_misc_DoAlarm` тике или похожем callback'е).

```pascal
// псевдокод DWS:
if g_sec mod 30 == 0:
    UserProfileSaveReplay('autosave_' + matchid, originalMap);
```

**Что это даёт:**
- Каждые 30 секунд `WriteReplayToFile` дампит ВЕСЬ накопленный буфер в
  файл. Игровая ставится на паузу на доли секунды (UI-suspend +
  path-thread suspend).
- Если crash — `autosave_<id>.rep` сохранил состояние до последнего
  flush'а.

**Что это НЕ даёт:**
- **RAM не освобождается.** Буфер всё ещё растёт. Save копирует
  буфер на диск, но не truncate'ит RAM.
- **Геометрические I/O-проблемы.** Запись каждые 30 сек → каждый раз
  пишется ВЕСЬ growing buffer. После часа игры каждый autosave пишет
  100+ MB. SSD-write-amplification неприятная.
- **UI-frame-drop.** SuspendUI + PathThread_Suspend → pause 100-500ms.
  Игроки заметят.

**Достижимо без binary patch**, но **не решает RAM проблему**, а только
crash-recovery.

### Вариант C — Hybrid (только crash recovery, без RAM-fix)

Маленький DWS-таймер, который вызывает `UserProfileSaveReplay` только
**однажды** — на закрытии lobby (когда матч начат, через `OnMatchStart`-
эквивалент). Это создаёт `pending_<id>.rep` файл с пустым содержимым,
который потом периодически перезаписывается. По завершении matched —
переименовывается.

**Достижимо**, минимальные изменения, но **не trues решение** проблемы
RAM-роста.

## Что я бы порекомендовал

**Краткосрочно (мод-уровень):** **Вариант B** с разумным интервалом
(каждые 2-3 минуты, не 30 секунд). Решает crash-recovery без big
I/O-нагрузки. RAM-проблема не лечится, но crash-loss уменьшается до
2-3 минут.

**Среднесрочно (binary patch):** **Вариант A** даст true решение, но
требует engine-RE усилий + регрессия-тестирование на:
- Multiplayer-замените MemoryStream → FileStream означает, что
  `read_stream` тоже надо менять, иначе будет рассинхрон между
  write/read семантикой.
- Save/Load games — могут использовать тот же RecordManager.

**Долгосрочно:** **обратиться к GSC** с merge request'ом / bug report —
это очевидное улучшение, и сделать его в исходниках Delphi на порядок
проще чем в бинаре.

## Открытые follow-up'ы

1. **Подтвердить через runtime profiling**, что write_stream — это
   TMemoryStream (вызов `WriteBuffer` → `Resize`). По offset'ам и
   паттерну записей это почти точно так, но не проверено.
2. **Найти момент создания stream'а** — где конкретно instantiate'ится
   TMemoryStream при game-start. Если найти — отдельная точка для
   binary patch (один call site вместо разворачивания по всем
   RecordCustom*).
3. **`UserProfileSaveCustom*` /`SaveMap*`** — связанные функции,
   возможно используют тот же механизм. Если да — лучше понимать их,
   прежде чем менять stream-класс.

## Перекрёстные ссылки

- `systems/record_sync.md` — структура RecordManager + sync-packet format
- `meta/global_state.md` §2 — chain `submanager.+0x6c.+0x118` = write_stream
- `meta/struct_layouts.md` §8 — TStream layout (buffer ptr, position,
  bit accumulator)

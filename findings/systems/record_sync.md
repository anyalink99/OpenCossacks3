# RecordManager / RecordCustom / RecordSynch — система синхронизации и записи

Статус: первый проход на основе `decompiled/record.c` (69 функций).
Дата: 2026-05-18.

## Кратко

`RecordManager` — это **универсальный сериализатор**, который Cossacks 3
использует в трёх режимах одновременно:

1. **Замёрзшие state-снимки** (object sync) — через `RecordSynch*` API.
   Сериализует поля объекта по имени/индексу. Поддерживает delta-варианты
   (`TestChanges`) — пишет только изменившиеся поля.
2. **Произвольные state-машины** (custom serialization) — через
   `RecordCustomBegin*/End` + Read/Write набор примитивов. Используется
   когда нужно сериализовать SM-state, GUI-state, кастомные структуры.
3. **Воспроизводимые реплеи** (replay recording) — те же буферы пишутся
   на диск как `.osw`-файлы. Через `RecordPackages*` есть introspection
   количества и размеров пакетов.

Это и есть тот самый «бинарный sync-пакет» (EconomyPackage), который
известен по публичной документации (`internals/engine/server_sync_packet_format.md`).

## Архитектура

```
DMScriptRoot
  └─ +0x4c  главный суб-менеджер
       └─ +0x6c  RecordManager  ← второй по горячему обращений chain (144 usages)
            ├─ +0x118  current write stream (ptr; nil если writing off)
            ├─ +0x130  recordEnabled (bool)
            ├─ +0x131  recordGroupEnabled (bool)
            ├─ +0x132  recordInitializeEnabled (bool)
            └─ +0xf1   gameMode (byte; record/replay/off?)
```

`RecordManager` — это **второй по важности** sub-manager после
PathDataThread pool (358 vs 144 usages в 2-level chains). Понимание этой
системы критично для replay-parser'а и для anti-cheat.

## RecordCustom — произвольная сериализация по типам

Полный набор примитивов (write/read зеркальные):

| Тип | Запись | Чтение | Размер |
|---|---|---|---|
| `Bit` | `WriteBit(value: Boolean)` | `ReadBit` | 1 бит |
| `Boolean` | `WriteBoolean` | `ReadBoolean` | 1 байт |
| `Byte` | `WriteByte` | `ReadByte` | 1 байт |
| `Word` | `WriteWord` | `ReadWord` | 2 байт |
| `SmallInt` | `WriteSmallInt` | `ReadSmallInt` | 2 байт со знаком |
| `Integer` | `WriteInteger` | `ReadInteger` | 4 байт |
| `Int24` | `WriteInt24` | `ReadInt24` | **3 байт** — для значений, помещающихся в 24 бита |
| `Float` | `WriteFloat` | `ReadFloat` | 4 байт |
| `PackedFloat` | `WritePackedFloat` | `ReadPackedFloat` | переменно — упакованное представление float'а с потерями |
| `String` | `WriteString` | `ReadString` | переменно — длина + UTF-8 |
| `ShortString` | `WriteShortString` | `ReadShortString` | переменно — Pascal-style ShortString (длина в 1 байт) |
| `Buffer` | `WriteBuffer(buf, size)` | `ReadBuffer` | переменно — raw bytes |

**Bit-fields** — отдельный механизм для упаковки нескольких bool в один
байт:

- `RecordCustomWriteBeginBitFields()` — открыть battle-pack
- `RecordCustomWriteBit(value)` — добавить 1 бит
- `RecordCustomWriteEndBitFields()` — закрыть, выровнять до байта
- На чтении симметрично: `BeginReadBitFields` / `ReadBit` / `EndReadBitFields`

**Контексты записи (Begin/End):**

| Begin-функция | Контекст |
|---|---|
| `RecordCustomBegin(state: String)` | Current SM state |
| `RecordCustomBeginGUI(state: String)` | GUI SM state |
| `RecordCustomBeginMap(state: String)` | Map SM state |
| `RecordCustomBeginStateMachine(handle, state)` | Конкретный SM по handle |
| `RecordCustomBeginTagObject(...)` | GameObject (`taghandle`) — самая большая, 198 байт body, 7 callees. Сериализует объект целиком. |
| `RecordCustomEnd()` | Закрыть текущий контекст |

`RecordCustomBeginTagObject` — самый большой и сложный entry-point.
Скорее всего, **это и есть основной механизм по которому Cossacks
сериализует state юнита** для сетевой sync'и и для replay-снимков.

**Диагностика размеров:**

- `RecordCustomGetReadPackageSize(): Integer`
- `RecordCustomGetWritePackageSize(): Integer`

## RecordSynch — synced object-state mirror

Это **более высокоуровневый** API: вместо явной Read/Write по типам,
сериализует переменные по имени / по индексу из текущего SM.

**Begin / End:**

- `RecordSynchBegin()` / `End()` — текущий SM
- `RecordSynchBeginByHandle(handle, ...)` — SM по handle. **135 байт body, 6 callees** — самая сложная
- `RecordSynchBeginGUI(state)` — GUI
- `RecordSynchBeginMAP(state)` — Map
- `RecordSynchState(state)` — переключение state в процессе sync'а

**Регистрация полей** (для делта-sync'а):

- `RecordSynchIntRegister(name, ...)`
- `RecordSynchFloatRegister(name, ...)`
- `RecordSynchStringRegister(name, ...)`

**Stack-based передача значений** (push-pull через стек):

| Функция | Семантика |
|---|---|
| `RecordSynchStackIntByIndex(ind, value)` | Push int по индексу в стек sync'а |
| `RecordSynchStackIntByIndexTestChanges(ind, value)` | То же, но **отметить как dirty** и отправить только если изменилось |
| `RecordSynchStackIntByName(name, value)` | Push по имени |
| `RecordSynchStackIntByNameTestChanges(name, value)` | + dirty-проверка |
| `RecordSynchStackFloat/String*` | Аналоги для Float / String |

**`TestChanges`-варианты** — это **delta-encoding**: значение пишется в
поток только если оно отличается от предыдущего. Это экономит трафик на
полях, которые меняются редко (имя игрока, его нация, и т. д.).

Это то, как Cossacks 3 достигает разумных размеров sync-пакетов даже
для тысяч юнитов одновременно: большинство полей не меняются между
тиками, и `TestChanges` их не пишет.

## Replay introspection

| Функция | Что |
|---|---|
| `RecordPackagesCount(): Integer` | Количество накопленных пакетов |
| `RecordPackagesCursor(): Integer` | Текущая позиция в потоке |
| `RecordPackagesSize(ind, ...): Integer` | Размер N-го пакета |
| `RecordPackagesTotalSize(): Integer` | Сумма размеров всех пакетов |

То есть RecordManager **держит буфер всех packets** в памяти, и через
эти геттеры можно диагностировать что-там накопилось. Replay-файл
(`.osw`) — это вероятно дамп этого буфера на диск.

## Контроль recording'а

- `GetRecordEnabled / SetRecordEnabled(bool)` — глобальный switch
- `GetRecordGroupEnabled / SetRecordGroupEnabled(bool)` — recording для групп
- `GetRecordInitializeEnabled / SetRecordInitializeEnabled(bool)` — recording для init-фазы матча
- `GetRecordManagerGameMode(): Integer` — текущий режим (3 значения, не разобраны: вероятно `none=0`, `record=1`, `replay=2`)
- `ClearRecordManager()` — полная очистка буфера

## Что это значит для расследования рассинхронов и replay'я

1. **Replay-парсер** должен знать **точные форматы** Read/Write
   примитивов. Из имён функций и body sizes можно определить:
   - `Int24` — 3 байта (важная нестандартная длина)
   - `PackedFloat` — переменное число байт (lossy)
   - `BitFields` — выравнивание до байта при `End`
2. **`RecordCustomBeginTagObject`** — главный entry-point для
   сериализации юнита. Декомпилировать его подробно — даст layout
   всех полей `TGameObject`, которые передаются по сети.
3. **`RecordSynch*TestChanges`** — это **то самое delta-sync** что
   мы предполагали из публичных reverse-инженерных работ. Подтверждено
   на уровне бинаря.
4. **`gameMode` byte** на `+0xf1` — runtime flag, который переключает
   recording между записью, воспроизведением и off. Если в момент
   sync'а gameMode разный на двух клиентах — это симптом более глубокой
   проблемы (может быть один в режиме replay, другой в обычной игре).

## Формат `PackedFloat` — разоблачён

`RecordCustomWritePackedFloat(value, minfloat, maxfloat)` через
`_Stream_WritePackedFloat` (0x005b46e0):

```c
normalized = (value - min) / (max - min);   // в [0, 1]
if (normalized > 1.0) normalized = 1.0;
if (normalized < 0.0) normalized = 0.0;
uint16_repr = float_to_uint16(normalized);  // через FUN_004a6a5c, ≈ uint16(x * 65535)
WriteBytes(stream, &uint16_repr, 2);
```

То есть **PackedFloat = 2 байта uint16**, представляющие value в
диапазоне `[min, max]` с ~16 битами точности. Используется в network
sync для полей где не нужна полная 32-бит точность (углы, дроби,
нормированные значения).

**Decode в replay-парсере:**
```python
raw = read_uint16_le(stream)
value = minfloat + (raw / 65535.0) * (maxfloat - minfloat)
```

**Важная тонкость:** `min/max` **не записываются в поток** — они
**подразумеваются** контекстом. Каждый use-site передаёт свои min/max
константы. То есть для парсинга конкретного PackedFloat-поля нужно
**знать его семантический диапазон**, который определяется тем, какой
именно вызов `RecordCustomWritePackedFloat` его записывал. Парсер
должен знать соответствие «поле X в state Y → min=N, max=M».

Внутреннее представление в RecordManager:
- `+0x118` = current **write** stream pointer
- `+0x128` = current **read** stream pointer (отдельный от write)

## Открытое

1. **Точный формат `FUN_004a6a5c`** (float→uint16 конвертация) — нужен
   для bit-perfect воспроизведения. Скорее всего `int(x * 65535 + 0.5)`
   или похожее округление, требует empirical проверки.
2. **Декомпилировать `RecordCustomBeginTagObject`** (`0x685c6c`, 198
   байт, 7 callees) — получим список полей `TGameObject`, идущих по
   сети.
3. **Декомпилировать `FUN_005b4760`/`FUN_005b468c`/...** (RTL/stream-внутренние
   функции на адресах `0x5b4xxx`) — это implementation Read/Write
   примитивов на уровне buffer-streamer'а. Возможно, там видны
   alignment, byte-order, и точная семантика `PackedFloat`.
4. **Что такое `+0x114` или похожее (read stream)?** Все Write*
   используют `+0x118` (write stream). Read* должны использовать другой
   указатель — нужно проверить.
5. **Откуда берётся `RecordPackagesCount`?** Это очередь пакетов в
   памяти; нужно понять как пакеты создаются и flush'атся на диск.

## Перекрёстные ссылки

- Публичный `internals/engine/server_sync_packet_format.md` — что мы знали
  про формат пакетов из открытых источников. Теперь подтверждено
  декомпиляцией.
- Публичный `internals/data/replay_format.md` — формат `.osw`-файла,
  который теперь понятен на уровне источника (буфер `RecordManager`).
- `findings/systems/state_machine.md` — RecordCustom использует SM как
  context (`Begin(state: String)`).
- `findings/meta/struct_layouts.md` — `+0x4c → +0x6c` это RecordManager
  chain.

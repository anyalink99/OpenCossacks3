# Desync — каталог известных источников рассинхрона

Сводный документ: где в архитектуре C3 могут зародиться различия в
картинке между хостом и клиентами. Большинство пунктов уже разобраны в
других findings — здесь они **связаны воедино** с указанием механизма и
относительной частоты.

## Архитектурный контекст

C3 — **server-authoritative**, не lockstep. То есть хост принимает решения
по физике/AI/RNG, а клиенты получают broadcast-обновления и
синхронизируют свой state по ним. Расхождения возникают когда:

1. У хоста и клиента **разные входные данные** для одного и того же
   решения (например, разный seed RNG).
2. У клиента state дрейфует и **не успевает синхронизироваться** к
   следующему server-tick.
3. Сообщение **теряется** или **приходит с опозданием** → клиент видит
   старую картинку дольше чем нужно.

## Источники desync — каталог

### A. Race condition в pathfind'е

**Где:** [`systems/pathfinding.md`](pathfinding.md) §«Главное для расследования рассинхронов»

**Механизм:** `TPathDataThread` — асинхронный пул A*-worker'ов. Если
main thread читает результат пути ДО того как worker дописал результат,
последовательность операций зависит от планировщика OS. На двух
машинах с разным CPU это даёт разные timings → разные state'ы.

**Митигация в engine:** `PathDataThreadSafeClean()` — barrier. Если
скрипты дёргают результат БЕЗ barrier — race условий реален.

**Частота:** редко (только при flood'е path-запросов), но **гарантированный
desync-кандидат**.

### B. Random в не-нужных местах

**Где:** [`systems/rng_implementation.md`](rng_implementation.md) §7

**Механизм:** В C3 **четыре независимых seed-хранилища**:
- `System.RandSeed` (DAT_008f2008) — используется `Random()`, **не**
  контролируется `SetRandomKey`.
- `RandomKey64` (DAT_009048d4/d8) — используется `RandomExt()`,
  управляется `SetRandomKey`/`SetRandomExtKey64`.
- `MapGenState.seed` — для генерации карты.
- `GlobalMapGenState.seed` — отдельная история.

Если **gameplay-критический путь** использует `Random()` (не
`RandomExt`), его seed (`System.RandSeed`) **не синхронизирован между
клиентами** — каждый клиент исполняет с локально-эволюционирующим
seed'ом. Любая ветка через `Random()` → мгновенный desync.

**Подозреваемые callsites:** 30+ caller'ов `_System_Random` (видно в его
xref'ах). Из gameplay-релевантных: `FUN_007c5594`, `FUN_007c57c4`
(коллизия/анимация GameObject?), `FUN_007d496c` (pathfinding-area).
**Не верифицировано** — нужна целевая RE этих функций.

**Частота:** зависит от сценария; на форумах desync'и часто привязаны
к специфическим действиям (постройка определённых юнитов, использование
заклинаний/способностей) — это согласуется с гипотезой «Random в
gameplay-коде».

### C. Quantum tunneling из-за переменного dt

**Где:** [`systems/collision_and_cadencer.md`](collision_and_cadencer.md)

**Механизм:** На слабом ПК cadencer-`dt` растёт. `SetGameObjectPosition`
пишет позицию **безусловно** (без pre-check). Юнит «проскакивает»
коллайдер если `speed × dt > collision_radius`. Хост и клиент с разной
производительностью получают **разные позиции** в один и тот же
game-tick → визуальный desync.

**Митигация:** Cadencer-cap (`+0x60 max_step`) ограничивает dt. Но если
скрипт не выставил cap (или выставил слишком большой) — overshoot
возможен.

**Частота:** часто на mixed-spec lobby (один игрок на 13900K, другой на
i3-7100).

### D. Stale topology graph → разные пути

**Где:** [`systems/pathfinding.md`](pathfinding.md) §«Причина А: stale topology graph»

**Механизм:** Когда строится здание, `TopologyUpdate(bbox)` должен
пересчитать zone-граф. Если скрипт не вызвал, или вызвал с маленьким
bbox, граф остаётся inconsistent — у хоста one path, у клиента (где
graph пересчитался по-другому) — другой.

**Частота:** во время массовой стройки. Видимо в moments густой
застройки — юниты идут разными маршрутами.

### E. Recorder asymmetry (false desync)

**Где:** [`reference_replay_recorder_vs_host`](https://github.com/anyalink99/cossacks-3-almanac) (public)

**Это НЕ настоящий desync**, но часто принимается за него: replay
содержит ОДНОВРЕМЕННО outgoing intents recorder'а и server-broadcast'ы.
При просмотре replay'я разные клиенты «видят» разное, и можно
неверно интерпретировать как desync.

В реальном multiplayer'е — клиенты НЕ видят чужие outgoing intents, только
server broadcasts. Так что это **артефакт анализа replay'ев**, не самого
gameplay'а.

### F. Дроп пакетов на UDP/TCP-стороне

**Где:** [`systems/threading_model.md`](threading_model.md) §«Connection workers»

**Механизм:** Если `TConnectionWorkerThread` для конкретного клиента
отстаёт обрабатывать пакеты (слабый ПК → CPU starved → worker не успевает
консумировать сетевые data), packet'ы накапливаются в OS-buffer'е, а
после переполнения **дропаются TCP/UDP-стеком**. Клиент пропускает
sync-packet → его картинка отстаёт.

**Частота:** только на host-side и только на слабом host'е.

### G. Различные «scripted random» через таблицу

**Подозрение, не верифицировано.** Некоторые юниты имеют random в
поведении (например, civilian wandering). Если их state machine
вызывает `Random()` (классический Delphi), а не `RandomExt()` —
рассинхрон уже встроен. Это объяснило бы вечное наблюдение «у меня
крестьянин пошёл налево, у тебя направо».

**Где смотреть:** `lib/unit.script` для каждого юнит-класса, грепать на
`random`.

## Что НЕ-источник desync (для исключения)

- **Map generation** — после первоначальной генерации (или загрузки)
  карта одинакова у всех. `MapGenState.seed` синхронизирован при
  начале матча.
- **Replay parsing на клиенте** — replay'и пишутся локально, не
  передаются между клиентами в реальном времени.
- **AI decisions хоста** — это server-side, ничего на клиентах не
  компьютится.

## Ранжирование по частоте (моя оценка по RE-наблюдениям)

| # | Источник | Частота | Действие игрока |
|---|---|---|---|
| 1 | **C: quantum tunneling** | очень часто | играть на одном tier hardware с союзниками |
| 2 | **D: stale topology** | часто во время массовой стройки | избегать строительства цепочками |
| 3 | **F: packet drops** | если хост слабый | не хостить на слабых ПК |
| 4 | **G: scripted Random()** | подозреваемое, частое | не использовать ванильные скрипты на старых модах |
| 5 | **B: Random в hot path** | редко, но fatal | — (engine-level fix needed) |
| 6 | **A: path race** | редко | — (engine-level fix needed) |

## Что должно бы сделать GSC (если бы открыли исходник)

1. **Заменить все `Random()` в gameplay-коде на `RandomExt()`** — синхронизированный seed.
2. **Добавить barrier перед чтением path-result'а.**
3. **Continuous-collision в integrator'е** (raycast от old_pos к new_pos).
4. **Auto-extend bbox в `TopologyUpdate`** до соседних зон.
5. **Прицельное логирование desync'ов** на клиенте — checksum game state каждые N ticks, отправлять хосту, при mismatch — packet с diff'ом.

## Перекрёстные ссылки

- `systems/rng_implementation.md` — детально про 4 seed'а
- `systems/threading_model.md` — все 7 TThread descendants
- `systems/collision_and_cadencer.md` — quantum tunneling deep-dive
- `systems/pathfinding.md` — stale topology + race conditions
- `systems/record_sync.md` — формат sync-пакетов

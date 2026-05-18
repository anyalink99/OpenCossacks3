# Frozen-game glitch — гипотеза + investigation roadmap

Симптом со слов игроков (см. оригинальное описание в backlog):

> «В какой-то почти рандомный момент начинает твориться жижа-дичь,
> картинка в игре замирает на несколько секунд 1-25сек (зависит от
> мощ.ПК) и отвисает на +-1/3 секунды и дальше цикл. В этот момент
> "промежуточного отлагивания", иногда камера, как будто с высоты МКС
> смотрит на игру, юнитов и потом следующий кадр уже на прежней высоте.
> Бывает через несколько циклов 5-25 отвисает, бывает это происходит
> как будто из за игрока, прям пишет после такого пролагивания, что
> игрок "name" потерял соединение и далее всё ок.»

Статус: **не верифицировано RE** (runtime profiling недоступен), но
есть архитектурно-обоснованная гипотеза.

## Главная гипотеза: sync-wait timeout с одной стороны

Сценарий:

1. Хост держит детерминированный server-tick.
2. Один клиент (медленный CPU, или временный network blip, или RAM
   pressure) **не успевает обработать sync-packet** к следующему
   server-tick'у.
3. Хост **ждёт ack от этого клиента** перед следующим broadcast'ом —
   потому что server-authoritative режим требует чтобы ВСЕ клиенты
   находились на одном tick'е.
4. Все остальные клиенты тоже замирают (host им ничего не шлёт).
5. После `N` секунд таймаута (зависит от config'а — обычно 5-25 сек) хост
   либо:
   - **получает ответ** клиента и продолжает (отвисает на 0.3 сек) →
     цикл повторяется (т. е. этот клиент chronically отстаёт);
   - либо **выкидывает клиента** с сообщением «name потерял соединение»
     → симуляция дальше идёт без него.

Эта картина точно совпадает с описанием игрока: «отвисает на 1/3 сек
циклично» = клиент догоняет несколько раз → «через 5-25 циклов
отлагиваний пишет что N потерял соединение» = timeout сработал и его
выкинуло.

### Косвенные подтверждения

- В `decompiled/lan/_misc.c` есть `LanKillClient` (`0x006840e4`) — exactly
  «forceful disconnect» функция. Скорее всего вызывается сервером после
  timeout'а.
- В `findings/systems/threading_model.md` мы упоминали что
  `TConnectionWorkerThread` per-client. Если клиентский thread на хосте
  не успевает обработать input от клиента — sync stalls.
- В `findings/systems/collision_and_cadencer.md` cadencer'а есть
  re-entry guard (`+0x90 reentry_depth`) и cap (`+0x60 max_step`) —
  cadencer пытается self-throttle, но это не помогает если зависание
  на network-стороне.

## Гипотеза для «камера с высоты МКС»

Симптом: на одном frame'е во время фриза камера показывает картинку как
бы «с высоты», следующий frame — нормальная высота.

Возможные механизмы:

### А. Camera target invalidated during freeze

Если камера трекает unit (focus-camera mode), а этот unit перестаёт
получать updates (потому что symulation paused), её **target position**
может сдвинуться вне ожидаемого range. Камера может «дёргаться» к
default-position'у.

### Б. Frustum culling reset

Когда симуляция замораживается, render thread продолжает работать (он
не блокируется sync-ожиданием). На пустом frame render видит свой
camera matrix, но без apply'е cadencer-update'ов. Возможно camera
distance переключается на «fallback» значение, которое в C3 называется
elastic-default (`SetCameraElasticDistance`).

### В. Один frame с не-обновлённой матрицей проекции

DirectX-render использует view matrix посчитанную на последнем frame'е.
Если cadencer на этом frame'е поставил «emergency» state (max_step
clamp), view matrix может содержать stale данные с какой-то предыдущей
«zoom out» сцены.

**Все три — гипотезы.** Точное определение требует runtime debug-trace.

## Investigation roadmap

### Шаг 1 (lite) — определить sync-wait timeout

Декомпилировать `LanKillClient` и пересоленные функции. Если внутри
найдётся «if (time_since_last_ack > N) kill(client)» — это и есть
timeout. Найти `N` (обычно константа в коде или config-поле).

### Шаг 2 (medium) — найти "wait-loop" в server cycle

Декомпилировать главный server tick — где-то должен быть
`while (not all_clients_acked) sleep(1)`. Найти точку входа в этот
loop, посмотреть какой timer она использует для timeout.

### Шаг 3 (deep) — пройти cadencer cycle во время фриза

Декомпилировать `_TCadencer_Progress` (`0x0050b090`, уже названо) с
вниманием к ветке когда `reentry_depth > 0` — что делает cadencer
если повторно вызван во время уже-идущего tick'а? Скорее всего
ничего (просто `return`). На клиенте это означает: frame проигрывается
без новых input'ов от сервера → камера может оказаться в странном
состоянии.

### Шаг 4 (deep) — camera state во время freeze

Найти где сохраняется/восстанавливается camera distance. Если есть
fallback-distance (типа «max zoom out» при потере target'а) — это и
есть «МКС view».

## Что игрок может сделать

- **На слабых клиентских ПК** — попросить host'а уменьшить tick rate
  (если есть option). Меньший tick → больше времени между server
  broadcast'ами → меньше шанса не успеть.
- **Если кто-то постоянно стопорит** — поменять host'а на сильного
  игрока, или попросить «медленного» клиента понизить graphics options
  (освободить CPU под sync-обработку).
- **Disable Antivirus** на cossacks.exe — антивирусы любят сканировать
  network traffic, что увеличивает packet-обработку на 10-50 мс.

## Что было бы можно сделать модом

Ничего хорошего без engine-патча:
- Изменить timeout — это `cossacks.exe` константа.
- Изменить wait-loop логику — `cossacks.exe`.
- Лучший mod-уровневый workaround: скрипт-side **rate limit** на
  expensive operations (массовые продакшн-заказы, апгрейды) — снижает
  размер sync-packet'ов, уменьшает вероятность затормаживания.

## Перекрёстные ссылки

- `systems/threading_model.md` §«TConnectionWorkerThread» — per-connection
  workers
- `systems/collision_and_cadencer.md` §«TCadencer.Progress» — main thread
  cycle + reentry guard
- `systems/desync_sources.md` §F — packet drops
- `meta/global_state.md` §2 — submanager.+0x6c.+0x118 = write_stream
  (sync-packet'ы пишутся туда)

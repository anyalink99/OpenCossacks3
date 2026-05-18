# Disconnect — почему нет rejoin и почему смена IP = GG

Симптом со слов игрока:

> «По многим причинам бывает [disconnect]. Когда теряется соединение,
> то восстановить его для сессии уже нельзя. Смена ip = 100% gg»

Это **архитектурная реальность**, не баг. Объясню почему — и почему
исправить это не trivial.

## Архитектура причинно

C3 — server-authoritative. Server (хост) держит **полное game state** —
позиции всех юнитов, очереди производства, exp.points, FOW, и т. д.
Клиенты держат **только локальную копию**, которую постоянно
синхронизируют с server broadcast'ами.

### Что значит «потерять соединение»

1. **TCP-уровень разорвался** (timeout, network blip, ip change). На
   сервере `TConnectionWorkerThread` для этого клиента получает EOF /
   ECONNRESET / etc. → объект соединения уничтожается.
2. Связь между «player slot» (pid=N с цветом X в lobby) и «active
   connection» обрабатывается на host'е. После disconnect эта связь
   **разорвана**.
3. Host продолжает симуляцию **без этого pid'а**. Если в матче 4
   игрока и третий отвалился — симуляция идёт с тремя, юниты
   disconnected-игрока становятся neutral / переходят к ai или просто
   замораживаются.

## Почему rejoin невозможен

### Проблема А: client state lag

Когда клиент disconnects, его локальная копия game state'а **застывает
на момент disconnect'а**. Хост за это время промотал ещё N тиков.

Для rejoin'а потребовалось бы:
- Сделать **снимок** server state (десятки MB).
- Отправить его дисконнект'нувшемуся клиенту (на slow networks — десятки
  секунд).
- Все остальные клиенты в это время **ждут** (server заблокирован
  отправкой).
- Клиент применяет снимок, говорит «готов».
- Host резюмирует.

Это **очень дорогая операция**. GSC, видимо, посчитала что для real-time
RTS не стоит — лучше игроку join'нуться в следующий матч.

### Проблема Б: identity binding

После disconnect, как host'у понять что *тот же самый игрок* пытается
re-join? Возможные опции:

- По **player name** — но имена не уникальны, легко spoof'нуть.
- По **steam-id** — надёжно, но Steam authentication для re-join
  внутри matched сессии — отдельный flow.
- По **IP-address** — изначальный механизм Cossacks 3 (LAN-эра). Если
  IP не изменился, теоретически можно восстановить.

Если IP **меняется** (мобильный интернет переключился на Wi-Fi,
провайдер DHCP rotation), то даже IP-identity не работает → host видит
неизвестный IP-адрес → отказывает.

### Проблема В: PID slot reserved

После disconnect, pid в session **остаётся зарезервированным** под этого
игрока (его юниты, ресурсы, state). Просто открыть слот для нового
клиента = wipe старый state. Re-join должен **переподключить новый
connection к существующему pid'у** — это требует mapping API которого
в Cossacks 3 видимо нет.

## DWS-API доступного для disconnect/rejoin

(см. `decompiled/lan/_misc.c`, `lan/public.c`)

| DWS-функция | Назначение |
|---|---|
| `LanKillClient(pid)` | Host forcibly drops player |
| `LanShutdown()` | Server закрывает сессию |
| `IsLanGame()` | Чекнуть в LAN-сессии или нет |
| `IsLanReady()` | Все ли клиенты сообщили ready |
| `LanMyInfoIP()` | Узнать свой IP (показано в lobby) |
| `LanMyInfoSessionID()` | Уникальный session ID |

**Нет:**
- `LanRejoinClient(pid)` — добавить новое connection в существующий slot
- `LanCheckpointState()` — снять snapshot для re-send
- `LanResendStateTo(pid)` — переслать клиенту полный state

То есть **engine API даже не имеет понятия rejoin**. Это **fundamental
limitation**.

## Что было бы нужно для real rejoin

### Engine-level changes (cossacks.exe patch)

1. **Snapshot serializer** — функция «полный game state → буфер»
   (~50-200 MB при больших матчах).
2. **Snapshot deserializer** — обратное.
3. **`LanRejoinClient(pid, new_connection)`** — host-side API.
4. **«Frozen pid» mode** — slot всё ещё показывается в game UI, но
   inputs не принимаются. Pid игнорируется в win-condition checks
   (иначе любой dc = lose).

### Network-level changes

1. **TCP keep-alive с long timeout** — давать game-side 30+ секунд
   на reconnect перед окончательным kill.
2. **Session ID auth** — клиенту при коннекте даётся `(pid, session_token)`.
   При re-connect клиент шлёт `session_token` → host проверяет и
   re-bind'ит pid к новому connection.
3. **IP-independent identity** — token, не IP.

Всё это требует **серьёзной engine-работы**. Mod-уровневое решение
невозможно.

## Что игрок может сделать прямо сейчас

- **Стабильное соединение** — wired ethernet вместо Wi-Fi, фиксированный
  IP в роутере.
- **Не переключать сеть во время матча** — если на ноуте, отключать
  Wi-Fi → переподключение к мобильному = новый IP = GG.
- **Если хост — самый стабильный по железу + сети** — все остальные
  benefits, плюс собственный disconnect = всему серверу gg, что
  избегается.
- **Host migration** (если game его поддерживает) — но в C3 видимо нет:
  `LanShutdown` просто закрывает сессию.

## Investigation roadmap

Если хочется глубже копнуть архитектуру:

### Шаг 1 — найти snapshot/serialize API

`SaveReplay` / `SaveCustom*` (`UserProfileSaveReplay`,
`UserProfileSaveCustomMap`) уже сериализуют state в файл. Возможно,
тот же механизм мог бы быть использован для snapshot-and-resend.
Декомпилировать `UserProfileSaveCustom*`, понять формат.

### Шаг 2 — найти точку kill-client

`LanKillClient(pid)` — найти где именно она убирает pid'а из
active-list'а. Можно ли вставить «временно заморозить» вместо «убрать»?

### Шаг 3 — connection-state machine

`TConnectionWorkerThread.Execute` (vtable[+4] на адресе
`PTR_FUN_005aa4b4`) — что делает worker когда socket close'ится?
Можно ли добавить grace-period перед уведомлением main thread'а?

Все три шага — глубокая engine-RE, для practical mod-purposes
не достижимы.

## Перекрёстные ссылки

- `systems/threading_model.md` §«_TConnectionWorkerThread» — per-connection
  workers
- `systems/replay_storage.md` — snapshot serializer уже существует для
  replay'я, мог бы переиспользоваться для rejoin
- `systems/freeze_glitch.md` §«Гипотеза» — sync-wait timeout этим же
  механизмом приводит к kill
- `meta/data_globals_registry.md` — пока не найден global для
  «list of active connections», но он там точно есть

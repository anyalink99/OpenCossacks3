# game_settings plugin

Override lobby/match-настроек которых нет в стоковом rated UI (балоны,
peacetime, century18, лимит юнитов, и т. п.). GSC давно не апдейтил
rated-настройки — этот плагин экспериментально перезаписывает поля
`gMap.settings.additional.X` на match-start.

## Конфиг

```ini
[game_settings]
enabled = 1

; Все поля: целое число или -1 (= не трогать, оставить дефолт).
; Применяются на match-start и повторно в течение 30 сек на случай
; engine-перезаписи.

balloon          = -1    ; баллоны: 0=нет, 1=да
cannons          = -1    ; пушки: 0=нет, 1=да
peacetime        = 30    ; peacetime в game-минутах
century18        = -1    ; стартовая эра 18 век: 0=18, 1=17 (?)
capture          = -1    ; захват зданий: 0/1
marketdip        = -1    ; рынок/дипломатия: 0/1
teams            = -1    ; режим команд: 0/1
limit            = 8000  ; лимит юнитов (500..8000)
gamespeed        = -1
adviserassistant = -1
startingunits    = -1    ; стартовые крестьяне (default 18)
```

## Что точно работает (ожидается)

| Поле | Шансы | Почему |
|---|---|---|
| `limit` | высокие | проверяется при спавне каждого нового юнита |
| `balloon` | средние | проверяется при попытке исследовать апгрейд |
| `cannons` | средние | проверяется при попытке построить артдепо |
| `peacetime` | высокие | counts down per-frame, можно reset'ить мид-матча |
| `capture`, `marketdip` | высокие | проверяется per-action |
| `century18` | низкие | вероятно проверяется при создании TPlayer.cid, после старта нельзя |
| `startingunits` | очень низкие | используется только в CreateStartPointPeasants до match-start'а |

Если поле read-only к моменту mode==2 (наш триггер), override не сработает.
В этом случае нужен более ранний trigger — через хук на функцию которая
вызывается ДО match-init.

## Ограничения

- **Match-state триггер**: применяется при `GetProjectModeInt() == 2`,
  типично с задержкой ~1-2 сек после старта матча. Поля которые
  читаются в setup-фазе ДО mode==2 — пропускаются engine'ом.
- **Mid-match override**: для надёжности eval повторяется 16 раз
  (1 первый + 15 extra) с интервалом 2 сек = ~30 сек total.
- **Multiplayer**: для rated/custom MP — все игроки должны иметь
  одинаковый c3patch.ini с одинаковыми override'ами. Иначе рассинхрон.

## Примеры

**«Игра без баллонов и без пушек, peacetime 20 мин, лимит 8000»:**
```ini
[game_settings]
enabled = 1
balloon = 0
cannons = 0
peacetime = 20
limit = 8000
```

**Только peacetime:**
```ini
[game_settings]
enabled = 1
peacetime = 60
```

## Диагностика

В `C:\Temp\cossacks_inject.log`:
```
[game_settings] config: enabled=1 balloon=0 cannons=0 peacetime=20 ...
[game_settings] script: gMap.settings.additional.balloon := 0; ...
[game_settings] match active, applying overrides (first)
[game_settings] eval returned 1
```

Если `eval returned 0` — поле/тип в нашем eval'е не существует
(maybe cossacks обновили — сверь с `data/scripts/lib/classes.script:58`).

В игре проверяй: открой меню (если оно показывает текущие settings),
или просто играй и смотри сработало ли (баллоны не исследуются,
peacetime тикает с заданного значения, и т. п.).

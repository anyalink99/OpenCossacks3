# give_resources (archived 2026-05-18, merged into game_settings)

Был первый working community-mod плагин: настраиваемые стартовые ресурсы
через DWS `EvaluateCodeThread` пишет в `gPlayer[i].setres/res/lanres`
на старте каждого матча.

**Merged в [`plugins/game_settings/`](../../plugins/game_settings/)** как
поле `starting_resources = N` (одно число вместо целой отдельной секции).
Логика идентичная — просто перенесена.

Архитектурное объяснение: «50 000 на старте» — это **игровая настройка**
с точки зрения игрока, такая же как «peacetime = 20 минут» или
«balloons = no». Разделение на give_resources / game_settings было
искусственным.

Если для какого-то reason понадобится отдельный модуль — этот файл
тут как референс.

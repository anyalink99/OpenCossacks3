# balance_tweaks plugin

Глобальные множители для unit/building статов. Применяется на старте
каждого матча через DWS Eval.

## Конфиг

```ini
[balance_tweaks]
; Включить/отключить плагин (1/0). По умолчанию 0 — даже если DLL
; загружена, без явного enabled=1 ничего не делает.
enabled = 1

; Все множители — Float, по умолчанию 1.0 (нет изменения).
; Применяется как X := X * multiplier (round для целочисленных полей).

unit_speed = 2.0    ; скорость передвижения юнитов (НЕ зданий)
buildtime  = 0.5    ; время постройки/производства всего; 0.5 = 2x быстрее
hp         = 1.0    ; max HP юнитов И зданий
cost       = 1.0    ; стоимость по всем ресурсам всех юнитов/зданий
```

## Что меняется

Перезаписываются поля в `gPlayer[i].objbase[j][k]` для всех игроков,
всех наций, всех типов юнитов/зданий:

| Поле TObjBase | Конфиг | Эффект |
|---|---|---|
| `speed: Float` | `unit_speed` | Скорость передвижения; только юниты (`not gObjProp[j][k].bbuilding`) |
| `buildtime: Float` | `buildtime` | Время постройки (для зданий) или производства (для юнитов в зданиях) |
| `maxhp: Integer` | `hp` | Начальный HP при спавне |
| `price[]: Integer` | `cost` | Стоимость по каждому из 6 типов ресурсов |

## Ограничения

- **Существующие unit-instance'ы могут не получить bonus сразу.** Engine
  может кешировать stats при спавне. Игроки начинают матч с 18 peasant'ами
  уже на карте — их speed/hp могут остаться дефолтным. Новые spawn'ы
  получают полностью.
- **Не покрывает damage** — поле `weapon[]` это array TObjWeapon, нужен
  отдельный loop по weapons. TODO для следующей версии.
- **Не покрывает upgrade-times** — структура `gPlayer[i].country[j].
  upgrade[k]` не до конца изучена; TODO.
- **Multiplayer**: для rated/custom MP игры все игроки должны иметь
  одинаковую версию мода с одинаковыми multipliers. Иначе рассинхрон
  при первой же state-divergent инструкции.
- **Match-state триггер**: применяется через `GetProjectModeInt() == 2`
  poll, типично с задержкой ~1 сек после фактического старта матча.

## Примеры использования

**«50000 на старт» style — общая ускоренная игра:**
```ini
[give_resources]
enabled = 1
amount = 50000

[balance_tweaks]
enabled = 1
buildtime = 0.25     ; в 4 раза быстрее всё
unit_speed = 1.5     ; +50% скорости юнитам
```

**Только ускоренная стройка (для тестов tech-tree):**
```ini
[balance_tweaks]
enabled = 1
buildtime = 0.1      ; в 10 раз быстрее
```

**Hardcore-mode — медленная стройка, высокая стоимость:**
```ini
[balance_tweaks]
enabled = 1
buildtime = 2.0      ; вдвое медленнее
cost = 1.5           ; в 1.5 раза дороже
```

## Диагностика

`C:\Temp\cossacks_inject.log` после запуска должен показать:
```
[balance_tweaks.dll PROCESS_ATTACH]
[balance_tweaks] config: enabled=1 unit_speed=2 buildtime=0.5 hp=1 cost=1
[balance_tweaks] script: var i, j, k, r: Integer; for i := 0 to ...
[balance_tweaks] match active, applying tweaks
[balance_tweaks] EvaluateCodeThread returned 1
```

Если `returned 0` — pascal-snippet не скомпилировался. Это значит
поле/типа в нашем eval'е не существует — возможно cossacks.exe
обновили, нужно сверить с `data/scripts/lib/classes.script`.

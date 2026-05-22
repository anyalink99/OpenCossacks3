# Alt-tab: краш при загрузке + desync в матче

Статус: 2026-05-20. **ВАЖНАЯ ПОПРАВКА** — см. §«Три режима» ниже.
Первоначальная гипотеза (exclusive fullscreen ChangeDisplaySettings)
покрывает только режим `dmFullScreen`. Баги наблюдаются в дефолтном
`dmWindowFullScreen` (borderless), где ChangeDisplaySettings НЕ зовётся —
там причина в focus-loss handling, ещё не разобрана.

## Симптомы

1. **Alt-tab во время загрузки матча** → игра может крашнуться / «всякое».
2. **Alt-tab в матче** → рассинхрон (desync) с другими игроками.

Наблюдаются в режиме **`dmWindowFullScreen`** (полноэкранное окно) —
дефолт игры.

## Три режима дисплея (profile.script)

| Режим | Что | ChangeDisplaySettings? |
|---|---|---|
| `dmFullScreen` | exclusive fullscreen | **ДА** (меняет res десктопа) |
| `dmWindow` | оконный с рамкой | нет |
| `dmWindowFullScreen` | полноэкранное окно (borderless), **дефолт** | **нет** |

Лог `OnResize : mode=3` = `dmWindowFullScreen`.

Прямая улика что GSC знают про context-краши (profile.script:221):
```pascal
if (GetDisplayMode='dmFullScreen') and (displaymode='dmWindow') then
  SetDisplayMode('dmWindowFullScreen'); // first, ... without crash
```

## ⚠ Поправка к гипотезе

Раздел ниже про `ChangeDisplaySettingsA` корректен ТОЛЬКО для
`dmFullScreen`. Пользователь играет в `dmWindowFullScreen`, где
res-flip НЕ происходит. Значит:
- Плагин `borderless` (no-op CDS) для borderless-юзеров = **пустышка**
  (CDS не зовётся → нечего глушить). Полезен только тем кто в `dmFullScreen`.
- Реальная причина alt-tab крашей/desync'ов в borderless-режиме —
  **focus-loss handling** (WM_ACTIVATEAPP / Application.OnDeactivate /
  пауза-throttle главного loop'а + GL viewport на minimize). **Не
  разобрано** — следующий заход.

Кандидаты для RE focus-path (Delphi VCL WndProc):
- `0047.c:7030/7079` — WndProc-handler'ы с IsIconic + SetActiveWindow + DefWindowProcA
- главный game-loop: гейтит ли он cadencer.Progress по active-state?
- cadencer `sleep_length_ms` (+0x44) — меняется ли на defocus?

## Root cause: exclusive fullscreen через ChangeDisplaySettings

C3 использует **настоящий exclusive fullscreen** — меняет разрешение
рабочего стола Windows:

| Функция | Адрес | Что делает |
|---|---|---|
| `FUN_0057a5a4` | 0x0057a5a4 | подбор/применение mode, `ChangeDisplaySettingsA(&mode, 6)` (TEST\|FULLSCREEN) |
| `FUN_0057a890(modeIdx, freq)` | 0x0057a890 | **set fullscreen**: `ChangeDisplaySettingsA(&mode, 4)` (CDS_FULLSCREEN) |
| `FUN_0057a958` | 0x0057a958 | **restore desktop**: `ChangeDisplaySettingsA(NULL, 4)` |

Окно создаётся со стилем **WS_POPUP** (0x80000000, см. `0057.c:6006`) —
borderless popup, растянутый под выбранное разрешение.

GL-контекст: `wglMakeCurrent` на DC окна (`0057.c:6445`).

## Почему alt-tab ломает

Exclusive fullscreen = приложение «владеет» дисплеем. При alt-tab:
1. Windows принудительно отбирает дисплей, **восстанавливает native
   разрешение десктопа**, минимизирует/деактивирует popup.
2. На re-focus игра снова зовёт `FUN_0057a890` → `ChangeDisplaySettings`
   → перехватывает дисплей, меняет разрешение обратно.

**Краш при загрузке:** если res-flip / GL-context-loss происходит пока
игра ещё создаёт ресурсы (текстуры/буферы загружаемого матча), часть
кода обращается к невалидному GL-state → AV.

**Desync в матче:** при alt-tab окно деактивируется. Между деактивацией
и re-focus'ом game-loop либо троттлится (Windows душит фон-fullscreen),
либо рендер подвешен, а cadencer накапливает время. На re-focus
cadencer получает гигантский `elapsed` → большой `current_dt` (+0xc0).
В server-authoritative C3 это даёт «quantum tunneling» (см.
[collision_and_cadencer.md](collision_and_cadencer.md)) — позиции юнитов
на этом клиенте прыгают иначе чем на сервере → расхождение до
следующего sync'а, а если юнит проскочил препятствие/изменил путь —
расхождение топологии/маршрута становится стойким.

Это про `dmFullScreen`. Прототип-плагин `borderless` (no-op CDS) был
сделан и **удалён** — бесполезен для borderless-юзеров (CDS не зовётся).
Если кому-то с `dmFullScreen` понадобится — восстанавливается из git
истории (commit с alttab_fullscreen).

## Реальная задача: focus-loss в dmWindowFullScreen (НЕ разобрано)

Дефолтный режим. Окно `WS_POPUP` на весь экран, разрешение не меняется.
При alt-tab НЕТ device-loss/res-flip. Тем не менее краш-при-загрузке и
desync-в-матче ВОСПРОИЗВОДЯТСЯ. Значит причина — что движок делает на
**потерю фокуса окна**:

Гипотезы (порядок investigation по решению 2026-05-20):

### 1. Focus-loss → пауза cadencer'а → catch-up спайк (→ desync) ✓ РАЗОБРАНО

**Подтверждено декомпилом `_TCadencer_Progress` (0x0050b090):**

Строка 33: весь Progress гейтится active-флагом:
```c
if ((-1 < *(int*)(cad + 0x90)) && (*(char*)(cad + 0x40) != 0)) { ...тик... }
```
- `cad+0x40` = **active flag**. Ставится в 0 на WM_ACTIVATEAPP(deactivate),
  в 1 на activate (WndProc 0x0047ba80, msg 0x1c → FUN_0047b888/FUN_0047b898).
- При alt-tab: `cad+0x40 = 0` → Progress **полностью пропускается**,
  `cad+0xa8` (last_time) замораживается.

На re-focus: `current_dt (+0xc0) = now (+0xc8) − last_time (+0xa8)` =
**вся длительность alt-tab'а**. Дальше (строки 88-128):
- **Если `max_step (+0x60) > 0`:** `current_dt` клампится до `+0x60`,
  лишнее время ВЫБРАСЫВАЕТСЯ (`+0xc8 = +0xa8 + clamped_dt`), subtick-loop
  крутится 1 раз. → спайк гасится, **нет catch-up** → нет desync.
- **Если `max_step == 0` (по умолчанию?):** clamp пропускается →
  `current_dt` огромный → subtick-loop (строки 125-128)
  `while (clamped <= local_14)` крутится `elapsed/substep` раз →
  **catch-up спираль** → локальная симуляция убегает от сервера →
  quantum tunneling (collision_and_cadencer.md) → стойкий desync.

### ФИКС desync: выставить cadencer `max_step` (+0x60) в малое значение

Цепочка к cadencer'у (см. meta/global_state.md §1-2):
```
root = GetDMScriptRoot()          // @ 0x705944
sub  = *(root + 0x4c)             // TGameSubManager
cad  = *(sub  + 0x70)             // TCadencer
cad + 0x60 = max_step (double)    // ← писать сюда, напр. 0.1 (сек game-time)
```
Нативы `SetCadencerMaxStep` НЕТ (есть только Mode/SleepLength/
TimeMultiplier @ 0x006b3c40/c90/ce0) → нужна **raw-запись** в `cad+0x60`.

Эффект: re-focus спайк клампится + лишнее время выбрасывается
(world «не доигрывает» alt-tab → сервер-sync поправит позиции).
**Бонус:** чинит и общий tunneling на слабых ПК
(desync_sources.md §C, ранг #1).

Реализация: плагин `cadencer_cap` (raw-write, INI-gated, default-off,
save/restore оригинала, валидация указателей). Riskъ: raw-write в
sim-критичный struct — тестировать осторожно.

### ЛУЧШЕЕ MP-решение: synchronized pause (WritePause)

**В C3 ЕСТЬ встроенная сетевая пауза.** `ExecuteState('WritePause')`
(writepause.inc):
- offline/server → `SetProgressingPauseMode(not pause)`
- online → шлёт `ReadPause` record-пакет → сервер broadcast'ит → пауза
  **синхронно у ВСЕХ** игроков.

Анти-абьюз встроен (onshortcut.inc «Pause»/«Ctrl+Shift+P»):
`gc_pause_countlimit = 4` пауз за `gc_pause_timelimit = 120` сек,
превышение запрещает паузу.

**Идея (плагин `pause_on_alttab`):** на потерю фокуса звать WritePause →
матч замирает у всех вместе → никто не отстаёт → **desync структурно
невозможен** (лучше cadencer_cap, который лишь гасит спайк уже-отставшего
клиента). На возврат фокуса — снять паузу.

Детект фокуса = тот же `cad+0x40` (active byte). Guard'ы в DWS-eval'е
атомарны: `if not GetProgressingPauseMode then WritePause` (pause),
`if GetProgressingPauseMode then WritePause` (unpause).

cadencer_cap vs pause_on_alttab:
- `cadencer_cap` — клиент НЕ паузится, dt-спайк клампится, re-sync. Хорош
  и для slow-PC tunneling. SP не паузит лишний раз.
- `pause_on_alttab` — весь матч паузится синхронно. Идеален для co-op/
  casual MP. В rated auto-pause на alt-tab — на любителя (rate-limited).
- Можно использовать оба или по одному (оба default-off).

**Прочие кандидаты:** сбрасывать `cad+0xa8 = now` только на переходе
active 0→1 (точечно), но max_step проще.

## Остаток: alt-tab во время LOADING (не идеал, но не крашит)

Map-gen (dogenerate.inc) качает `ApplicationProcessMessages` десятки раз
→ там alt-tab работает. «Не даёт переключиться» — это **нативная фаза
resource-load** (текстуры/модели в C++), которая сообщения НЕ качает →
блокирует alt-tab на эти секунды. Краш ушёл (cadencer_cap). «До идеала»
= впрыснуть message-pump в нативный load-loop (main-thread engine-хук,
из worker-thread плагина чисто не сделать). Низкий приоритет — краша нет.

### 2. GL viewport на minimize (→ краш при загрузке)
Borderless WS_POPUP на alt-tab может минимизироваться → клиентская
область 0×0 → glViewport(0,0)/recreate FBO во время загрузки ресурсов →
AV. **Где искать:** WM_SIZE handler, glViewport call sites, IsIconic
guard вокруг render/resize.

## Перекрёстные ссылки
- `collision_and_cadencer.md` — dt / quantum tunneling
- `desync_sources.md` §C — variable-dt desync
- `freeze_glitch.md` — sync-wait (отдельная проблема)

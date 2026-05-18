# Cadencer + collision: «quantum tunneling»

Статус: разобрано 2026-05-18 в рамках закрытия 3 тем по нагрузке/коллизии/путям.

## Кратко

Юниты в C3 «проскакивают» сквозь препятствия на слабых машинах. Это
**не визуальный артефакт и не «глюк»**, а структурное следствие двух
архитектурных решений:

1. **`SetGameObjectPositionByHandle` пишет позицию безусловно** — нет
   pre-проверки коллизии. Vtable-hooks вызываются ПОСЛЕ записи (они
   только реагируют на свершившийся факт).
2. **dt для per-unit Progress** — это `cadencer.+0xc0`. На слабом ПК
   между тиками проходит больше реального времени, dt растёт, `pos +=
   dir * speed * dt` даёт большой шаг — потенциально больше collision
   radius препятствия.

Cadencer **имеет защиту** в виде fixed-substep mode + max_step clamp, но
эти параметры **управляются скриптом** и не активны по умолчанию во
всех режимах.

## TCadencer — главный per-tick driver

Лежит по `*(DMScriptRoot + 0x4c) + 0x70`. Возвращается обёрткой
`_TCadencer_Progress` (FUN_0050b090, 1435 байт).

### Layout (`/Cossacks/TCadencer`, partial, 0x180 byte)

| Offset | Тип | Имя | Что |
|---:|---|---|---|
| `+0x30` | `TList*` | `listeners_list` | Подписчики (НЕ юниты — менеджеры) |
| `+0x38` | `double` | `time_multiplier` | Game speed multiplier |
| `+0x44` | `int` | `sleep_length_ms` | Между тиками `Sleep(ms)` |
| `+0x48` | `byte` | `mode_byte` | `1` = fixed substep mode |
| `+0x60` | `double` | `max_step` | Cap на dt (anti-spiral-of-death) |
| `+0x70` | `double` | `fixed_substep` | Если mode_byte=1, dt = это |
| `+0x90` | `int` | `reentry_depth` | Re-entry guard |
| `+0xa0` | `int64` | `tick_counter` | Растёт с каждым тиком |
| `+0xc0` | `double` | `current_dt` | **THE deltaTime** для текущего тика |
| `+0xc8` | `double` | `accumulated_time` | Игровые секунды с начала матча |
| `+0xd0` | `int` | `fixed_n_substeps` | Если >0, dt = (1/N) * default_step |

### Per-frame алгоритм (`_TCadencer_Progress`)

```text
elapsed = now - last_time
elapsed *= time_multiplier             # game-speed

if fixed_n_substeps > 0:
    dt = default_step / N              # фиксированный мелкий шаг
else:
    dt = elapsed                       # сырой шаг

if 0 < max_step < dt:                  # CAP
    dt = max_step                      # отбрасываем "лишнее" время
    # accumulated_time не догоняет real time → world slow-mo на хитче

for substep in (while elapsed >= dt):
    for listener in listeners_list:
        listener.Progress(dt, accumulated_time)
    accumulated_time += dt
    elapsed -= dt
```

**Ключевые наблюдения:**

1. **Subticks** обновляют listener'ы много раз за один кадр (если dt
   мелкий и elapsed большой). Это правильное поведение, защищающее от
   tunneling на высоких dt.
2. **Cap `max_step`** **выбрасывает время** при хитче. То есть на
   слабом ПК game-time течёт медленнее real-time. Это компенсирует
   spike, но **не предотвращает overshoot в первом тике после cap'а**
   — потому что dt задаётся самим cap'ом, который может быть «не очень
   маленьким».
3. **Listener'ы — НЕ юниты.** Это менеджеры (sound, particles, AI).
   Юниты обновляются отдельно (см. ниже).

## Per-unit Progress — script-driven

В C3 **нет «cadencer вызывает Progress на каждом юните»**. Вместо
этого: cadencer тикает менеджеры, один из менеджеров — script-runner.
Скрипт юнита внутри своего state-handler'а явно вызывает:

```pascal
GameObjectDoProgressByHandle(self);
```

Что декомпилируется как:

```c
void GameObjectDoProgressByHandle(int gohnd) {
  TGameObject *go = ValidateGameObjectHandle(root, gohnd);
  if (go) {
    cadencer = root.+0x4c.+0x70;
    _TCadencer_GetCurrentDelta(cadencer, &dt_struct);   // (dt, accum)
    (**vtable[+0x30])(go, &dt_struct);                  // TGameObject.Progress
  }
}
```

То есть **dt передаётся через cadencer.+0xc0** (тот самый double).

Если скрипт хочет своё значение dt (например, half-speed для slow-mo):

```c
void GameObjectDoProgressDeltaByHandle(int gohnd, float delta) {
  go = ValidateGameObjectHandle(root, gohnd);
  if (go) {
    _TCadencer_GetCurrentDelta(cadencer, &dt_struct);
    go.+0x148 = dt_struct.dt_double - delta;            // leftover
    dt_struct.dt_double = delta;                        // override
    (**vtable[+0x30])(go, &dt_struct);
  }
}
```

`go.+0x148` (`leftover_delta`) хранит остаток — то ли для будущего
суммирования, то ли для коррекции рассинхронизации с cadencer.

## Главный механизм tunneling: `SetGameObjectPositionByHandle`

```c
void SetGameObjectPositionByHandle(int gohnd, float x, float y, float z) {
  go = ValidateGameObjectHandle(root, gohnd);
  if (go) {
    go->transform->position_x = x;            // ← БЕЗУСЛОВНАЯ запись
    go->transform->position_y = y;
    go->transform->position_z = z;
    (**vtable[+0xa8])();                      // hook "before notify"
    FUN_004c9f24(go);                         // helper (spatial index?)
    (**vtable[+0xa4])(go, transform);         // hook "after change"
  }
}
```

**Никакой проверки коллизии перед записью.** Vtable-hooks вызываются
ПОСЛЕ — они могут только **реагировать**:

- `vtable[+0xa8]` — pre-notify (обновить grid-cell ссылки?)
- `FUN_004c9f24` — пока не разобран; скорее всего обновляет spatial
  index (`TWorldGrid` cell, к которому привязан этот object)
- `vtable[+0xa4]` — post-notify (триггерить collision-event, спавнить
  particle?)

Это «trust the caller» pattern. Если скрипт вызывает
`SetGameObjectPosition(go, x_target, y_target, z_target)` с большим
шагом — позиция действительно меняется на этот шаг, без какого-либо
raycast'а между старой и новой точкой.

## Внутри `vtable[+0x30]` (TGameObject.Progress) — пока не разобрано

Эта вирт-функция — собственно интегратор движения юнита. Она читает
`refspeed` (через animation system → `refspeed.acl`), вычисляет
направление к next-waypoint, делает шаг `pos += dir * speed * dt`.

**Гипотеза о tunneling внутри integrator'а:** аналогично
`SetGameObjectPosition`, движение через transform.position_x/y/z
безусловно. Если integrator делает «по-шаговую» интеграцию (один шаг
== один dt), большой dt → большой шаг → tunneling.

Возможные смягчающие меры в integrator'е (не подтверждено):

1. **Sub-stepping внутри Progress.** Если integrator сам делит шаг на
   N маленьких — overshoot невозможен.
2. **Raycast вдоль пути.** Перед записью новой позиции делает
   raycast от старой к новой, ищет первое препятствие.
3. **Привязка к next-waypoint:** если waypoint в пределах шага, юнит
   проскакивает дальше — обычно это безопасно, потому что waypoint
   выбран pathfinder'ом из walkable-cells.

Подтверждение/опровержение требует декомпиляции
`*(int *)(TGameObject_vtable + 0x30)`. Адрес vtable — `PTR_FUN_007c31ac`
(см. `_System_IsClass` calls с этим символом).

## Collision-данные на TGameObject

| Offset | Тип | Имя | Источник |
|---:|---|---|---|
| `+0x98` | `ptr` | `collision_data` | `Get*Collision*ByHandle` |
| `+0x98 + 0x28` | byte | collision-detect enable | `GetGameObjectCollisionDetectionByHandle` |
| `+0xa0` | byte | `collision_radius_uses_vector` | `_TGameObject_GetCollisionRadius` |
| `+0xb4` | int | `state_collision_object_handle` | `GetGameObjectStateCollisionObjectByHandle` (что юнит сейчас столкнул) |
| `+0x148` | double | `leftover_delta` | `GameObjectDoProgressDeltaByHandle` |
| `+0x19c` | byte | `collision_inertia` | `GetGameObjectCollisionInertiaByHandle` |

**Collision detection — opt-in** (`go.+0x98 + 0x28` булевый флаг). Юнит
без `collision_detection = true` **физически проходит сквозь всё**. Это
не баг — для invisible/scripted объектов так и должно быть. Но если
скрипт случайно отключил collision detection на боевом юните — он
буквально летает сквозь всё.

## Что ответ на «нестабильную коллизию»

**Tunneling в C3 — структурный**, не race-condition'ный.

| Условие | Эффект |
|---|---|
| Низкий FPS (слабый ПК) | dt больше → шаг integrator'а больше → может превысить collision_radius препятствия |
| `cadencer.max_step` (+0x60) не настроен или слишком велик | dt clamping не помогает — clamp всё равно высокий |
| `cadencer.fixed_n_substeps` (+0xd0) == 0 | Cadencer работает в variable-dt mode (без subtick), увеличивая шанс tunneling |
| `cadencer.mode_byte` (+0x48) != 1 | Аналогично — нет fixed substep |
| Integrator не делает raycast | Большой шаг — мгновенный teleport |
| Collision detection отключён на юните | Tunneling гарантирован |

**Почему «чем слабее ПК — тем чаще»:**
1. На слабом ПК один frame занимает 50-100ms instead of 16ms.
2. Cadencer передаёт большой dt в per-unit Progress.
3. Integrator делает большой шаг.
4. Если шаг больше collision-radius препятствия — юнит «прошёл насквозь».

На мощном ПК dt = 16ms × speed = пехота 0.96 t/s × 0.016 = **0.015 тайла** за тик. На слабом dt = 100ms → **0.096 тайла** за тик — ещё в пределах нормы. Но для **быстрых юнитов** (fasthorse 2.88 t/s):
- 16ms → 0.046 тайла за тик
- 100ms → 0.288 тайла за тик
- 200ms (очень слабый ПК) → 0.576 тайла за тик — **больше типичного collision radius (~0.5)**!

Это объясняет почему **кавалерия проскакивает сквозь юнитов чаще
пехоты**, и почему на слабых ПК «чаще».

## Что нужно для финальной картины

Дальше — декомпиляция `*(int *)(PTR_FUN_007c31ac + 0x30)` (TGameObject.Progress)
и проверка, есть ли внутри:
- raycast `old_pos → new_pos`
- sub-stepping (внутренний цикл по dt)
- read-only вызов `_World_IsCellWalkable` перед `SetPosition`

Без этого пока **гипотеза «structural tunneling»** — наиболее
правдоподобная, и она согласуется с поведением, которое видит
пользователь.

## Перекрёстные ссылки

- `findings/systems/pathfinding.md` — pathfind возвращает waypoints, по которым
  integrator ходит; walkability predicate описан там же.
- `findings/meta/struct_layouts.md` — TGameObject (расширен collision-полями),
  TCadencer (новый).
- `decompiled/cadencer.c` — script-facing wrappers.
- Public `internals/engine/ticks_and_subticks.md` — тики vs subticks
  на уровне behavioral описания.

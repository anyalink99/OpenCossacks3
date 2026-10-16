# Camera system

Статус: первый проход на основе `decompiled/camera/{_misc,info,track,dyn,elastic}.c`
(141 функция в 5 sub-buckets). Дата: 2026-05-18.

Дополнение 2026-10-16: [пресеты](../../decomp/experiments/camera-presets-20261016/README.md)
и [движение](../../decomp/experiments/camera-motion-20261016/README.md) теперь
имеют компилируемые Pascal-тела с полным совпадением машинных байтов. Ниже
сохраняется исходный обзор псевдокода; точные ABI/поля следует брать из новых
доказательств. В частности, шаг `007A66D0` читает камеру `+E8` → менеджер
`+114`, делит время на 1000, накапливает Double delta в Single elapsed `+130`
и вычисляет `-Cos(elapsed/duration*Pi)/2+0.5` для двух векторов. Нативный тест
с явными шагами подтвердил промежуточные значения и остановку при 600 мс;
естественная анимация на загруженной карте пока не проверена.

## Кратко

Camera в Cossacks 3 — сложная подсистема с **тремя независимыми
слоями**:

1. **Live camera** (`camera/_misc`, 68 funcs) — текущая позиция, FOV,
   контроль, ограничения. Прямое управление.
2. **CameraInfo / presets** (`camera/info`, 18 funcs) — сохранённые
   снапшоты позиций камеры с интерполяцией между ними. Используется
   для кат-сцен и переключений вида.
3. **CameraTrack / waypoints** (`camera/track`, 24 funcs) — анимированные
   треки (последовательность точек), по которым камера движется
   автоматически. Для скриптовых cinematic-проходов.

Плюс две специализированные модели поведения:
- **DynCamera** (`camera/dyn`) — динамическая (физическая инерция?)
- **ElasticCamera** (`camera/elastic`) — упругая (snap-back)

## Архитектура

```
DMScriptRoot
  └─ +0x4c  submanager
       ├─ ?  → FUN_00710280  CameraManager (live camera state)
       ├─ ?  → FUN_00710270  CameraInfoManager (presets collection)
       └─ ?  → FUN_00705df4  CameraTrackManager (animated tracks)
```

Три разных submanager-геттера — это **три разных под-объекта** в
submanager'е. Точные offsets требуют декомпиляции этих FUN'ов.

## Live camera API (camera/_misc, 68 funcs)

### Позиция и ориентация

- `GetCameraAbsolutePosition(var x, y, z: Float)` — мировые координаты
- `GetCameraTargetPosition` — куда камера смотрит
- `GetCameraAbsoluteForwardDirection`, `BackwardDirection`,
  `LeftDirection`, `RightDirection` — направления взгляда
- `GetCameraAbsoluteHeightByXZ(x, z): Float` — высота поверхности
  в данной XZ-точке (для прицеливания камеры на ландшафте)
- `GetCameraPosition` — относительная позиция (в координатах сцены)
- `GetCameraHeightTarget` / `SetCameraHeightTarget` — целевая высота

### FOV / focal length / depth-of-field

- `GetCameraFieldOfViewByFocalLength(fl): Float` — конвертация
- `GetCameraFocalLengthByFieldOfView(fov): Float` — обратная конвертация
- `GetCameraFocalLengthInfo` / `Set` — текущая фокусная длина
- `GetCameraDepthOfView / SetCameraDepthOfView` — DOF
- `GetCameraDynamicDOF / SetCameraDynamicDOF(bool)` — DOF меняется
  динамически
- `GetCameraDynamicFocalLength / Set(bool)` — то же для фокусной
- `GetCameraFrustumQuadrangle(...)` — 4-угольник видимости (для занятий
  и FOW)

### Управление пользователем

- `GetCameraControlMode / SetCameraControlMode(int)` — режим
  пользовательского контроля (стандарт / свободная / зафиксирована?)
- `GetCameraControlMouseWheelDistance / Rotate / Set*` — что делает
  колесо мыши (distance = zoom, rotate = rotate)
- `GetCameraMouseDistanceSpeed / Set` — чувствительность zoom'а
- `GetCameraMouseRotateFactor / Set` — чувствительность поворота
- `SetCameraEventDistance` / `SetCameraEventWheelDelta` — программно
  имитировать пользовательский ввод

### Ограничения

- `GetCameraBounded / SetCameraBounded(bool)` — ограничение по границам
  карты
- `GetCameraRestrictInfo / SetCameraRestrictInfo(...)` — ограничения
  по высоте, углу, расстоянию (большие, 117 / 120 байт body)
- `GetCameraFreeRotationMode / GetFreeRotationInfo / SetFreeRotationInfo` —
  настройки свободного поворота

### Mark-object (камера-on-object)

- `GetCameraMarkObjectHandle / SetCameraMarkObjectByHandle(handle)` —
  привязка камеры к объекту
- `GetCameraMoveToMarkObject / Set` — двигаться к marked-object
- `GetCameraTurnToMarkObject / Set` — поворачиваться
- `Get/SetCameraMoveSpeedToMark` — скорость движения
- `Get/SetCameraTurnSpeedToMark` — скорость поворота
- `GetCameraRelativeMarkQuarter` — какая четверть marked-object'а
  в кадре

Это **«follow camera»**, типичная для RTS — клик на юнит → камера
плавно центрируется. Параметры скорости позволяют тюнить ощущение.

### Прочее

- `GetCameraExist(...)` — проверка существования камеры
- `GetCameraHandle / GetCameraTargetHandle` — handles камеры и её
  цели
- `IsCameraMoveToPosition` — движется ли сейчас
- `GetCameraDistToGroups / Set` — дистанция до выделенных групп
- `GetCameraDistanceToTargetObject` — дистанция до target
- `GetCameraSceneScale / Set` — масштаб сцены (для разных уровней
  zoom'а)
- `GetCameraAutoRayCast / Set(bool)` — автоматический raycast от
  камеры (для прицеливания / тултипов)
- `GetCameraProgressEnable / Set(bool)` — включить «прогресс»
  (анимированное движение)

## CameraInfo API (camera/info, 18 funcs)

CameraInfo — это **именованные пресеты камеры**. Можно сохранить
текущую позицию + ориентацию + параметры, потом загрузить.

- `AddCameraInfo(name)` — создать пустой
- `DeleteCameraInfo(name)` — удалить
- `CameraInfoSaveFromCurrentView(name)` — сохранить текущий вид
- `CameraInfoLoadToCurrentView(name)` — загрузить
- `CameraInfoAssignFromCamera(toname, fromname)` — скопировать
- `CameraInfoSaveWithProperties / LoadWithProperties` — то же + DOF/FOV/etc.
- `CameraInfoReadProperties / ReadDepthOfView / WriteDepthOfView` —
  доступ к отдельным полям пресета
- `CameraInfoNormalizeToElastic / NormalizeToFreeRotation` — конвертация
  между типами camera-моделей
- `GetCameraInfoCount / GetCameraInfoNameByIndex` — итерация
- `Get/SetCameraInfoSmoothingTime` — длительность интерполяции при загрузке
- `Get/SetCameraInfoSmoothingChange(bool)` — включить ли smooth-transition

**Smoothing** — это «плавный переход» между пресетами вместо мгновенного
прыжка. Используется в кат-сценах и переключениях вида.

## CameraTrack API (camera/track, 24 funcs)

CameraTrack — это **последовательность waypoint'ов**, по которой камера
анимированно двигается.

- `AddCameraTrack(): Integer` — создать новый трек
- `AddCameraTrackPoint(...)` — добавить waypoint
- `DeleteCameraTrack(name) / DeleteCameraTrackPointByIndex(...)` — удалить
- `CameraTrackClear / CameraTrackListClear` — очистить

### Идентификация

- `GetCameraTrackListCount` — сколько треков
- `GetCameraTrackIndexByName(name) / NameByIndex(ind)`
- `GetCameraCurrentTrackIndex / SetCameraCurrentTrackIndex` —
  активный трек

### Управление воспроизведением

- `Get/SetCameraTrackListEnable(bool)` — включить треки
- `Get/SetCameraTrackMovementMode(...)` — режим движения по треку
  (linear / smooth / loop?)
- `SetCameraTrackAccelerationFactor` — ускорение между точками

### Smoothing

- `Get/SetCameraTrackSmooth(bool)` — включить smooth-интерполяцию
- `Get/SetCameraTrackSmoothMoveTime` — длительность интерполяции
- `Get/SetCameraTrackSmoothMoveStep` — шаг интерполяции
- `SetCameraTrackSmoothMoveStepInterval` — интервал между шагами
- `Get/SetCameraTrackSmoothLocalMoveTime / LocalMoveStep /
   LocalMoveStepInterval` — то же для **локальных** перемещений

**Local vs Global smoothing** — два уровня сглаживания. Глобальное —
для движения между точками трека. Локальное — для микро-движений
внутри одной точки (вероятно, для покачивания / тремора, чтобы
анимация выглядела живой).

## DynCamera и ElasticCamera

Не разобраны подробно, но из имён в bucket'ах видно:
- **DynCamera** — реакция на silly-input физически (инерция)
- **ElasticCamera** — упругость / возврат после прерывания
  пользовательского контроля (snap-back)

Это **две независимые camera-модели**, между которыми можно
переключаться (через `CameraInfoNormalizeToElastic`).

## Архитектурные выводы

1. **Три параллельных подсистемы камеры**: live (real-time control),
   info (presets), track (animated paths). Они **не зависят** друг от
   друга и могут использоваться по отдельности или вместе.

2. **Богатые smoothing-controls**: для presets и для tracks — отдельные
   параметры интерполяции. Это делает камеру в кат-сценах
   «кинематографичной» — не дёрганой.

3. **DOF / FocalLength** — поддержка реалистичного боке. Не для
   геймплея, для cinematic-моментов.

4. **Mark-object follow** — стандартный RTS-паттерн, гибко настраиваемый
   (раздельные скорости движения и поворота, relative quarter и т. п.).

5. **3 разных submanager-геттера** (`FUN_00710280 / 00710270 /
   00705df4`) — каждая под-система живёт в отдельном слоте submanager'а.
   Это значит **camera — не монолит**, а три отдельных модуля.

## Открытое

1. **Декомпилировать `FUN_00710280 / 00710270 / 00705df4`** — получим
   точные offsets для CameraManager / CameraInfoManager /
   CameraTrackManager в submanager-struct'е.
2. **Точные значения `ControlMode`, `MovementMode`** — нужно глянуть
   call sites в скриптах либо в реальных вызовах в game-script'ах.
3. **Влияет ли камера на gameplay-RNG?** Если `OnCameraRotate` event
   (см. `findings/systems/gui_event_dispatch.md`) триггерит SM-state, который
   зовёт `Random()` — это потенциальный sync-bug в multiplayer.
4. **DynCamera + ElasticCamera** — детальный разбор моделей, если будет
   интересно для модов.

## Перекрёстные ссылки

- `findings/systems/gui_event_dispatch.md` — `OnCameraRotate`, `OnCameraDistance`
  events дают скриптам перехватить ввод камеры.
- `findings/meta/struct_layouts.md` — submanager имеет 3 camera-related
  поля, не задокументированы.
- Публичный `internals/engine/animation_system.md` — animation system
  работает с камерой через ту же `.aaf`/`.acl` модель.

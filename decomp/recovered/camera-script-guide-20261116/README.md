# Скриптовые API камеры, 16 ноября 2026

Это дополнение к историческому [руководству камеры](../CAMERA.md). В основную
сборку включены 91 новое Pascal callback-тело / 3 821 уникальных индексированных
байт. Всего у камеры теперь 150 доказанных тел: 149 тел в слоях камеры и уже
учтённый `GetCameraInfoManager` из другого слоя. Принятие нового callback
означает точное совпадение Pascal/MAP/CFG/ABI/link replay; поведение правки
этих script API в игре отдельно не проверялось.

| Исходник | Поддерживаемые правки | Устранённая зависимость |
| --- | --- | --- |
| [CameraDirections.pas](../pascal-camera-directions-20261116/CameraDirections.pas) | Чтение left/right/forward/backward | 4 native callback-тела |
| [CameraScalarsA.pas](../pascal-camera-scalars-a-20261116/CameraScalarsA.pas) | Дистанция, bounded, высота цели, free rotation, dynamic focal length | 8 native callback-тел |
| [CameraDepthDof.pas](../pascal-camera-depth-dof-20261116/CameraDepthDof.pas) | Depth of view и dynamic DOF | 4 native callback-тела |
| [CameraInfoRecords.pas](../pascal-camera-info-records-20261116/CameraInfoRecords.pas) | Ограничения и free rotation record | 4 native callback-тела |
| [CameraFocalScene.pas](../pascal-camera-focal-scene-20261116/CameraFocalScene.pas) | Focal length, scene scale, frustum quadrangle | 5 native callback-тел |
| [CameraMark.pas](../pascal-camera-mark-20261116/CameraMark.pas) | Движение/поворот к метке и autoraycast | 10 native callback-тел |
| [CameraControls.pas](../pascal-camera-controls-20261116/CameraControls.pas) | Progress, wheel flags, mouse speed/factor, handles, event distance | 13 native callback-тел |
| [CameraTrackControls.pas](../pascal-camera-track-controls-20261116/CameraTrackControls.pas) | Индекс трека, enable списка треков, флаг движения камеры | 5 native callback-тел |
| [CameraTrackList.pas](../pascal-camera-track-list-20261116/CameraTrackList.pas) | Очистка списка, удаление, число и добавление треков | 4 native callback-тела |
| [CameraTrackSmoothing.pas](../pascal-camera-track-smoothing-20261116/CameraTrackSmoothing.pas) | Step, interval и acceleration свойства named track | 5 native callback-тел |
| [CameraTrackSmoothApi.pas](../pascal-camera-track-smooth-api-20261116/CameraTrackSmoothApi.pas) | Флаг smooth и два времени движения named track | 6 native callback-тел |
| [CameraElasticApi.pas](../pascal-camera-elastic-api-20261116/CameraElasticApi.pas) | Distance, raycast, move/rotate factors, target | 15 native callback-тел |
| [CameraTrackFogExtras.pas](../pascal-camera-track-fog-extras-20261116/CameraTrackFogExtras.pas) | Track lookup and mutation, dynamic fog setters | 8 native callback-тел |

Новые классы в этих единицах — заимствованные представления engine-owned
объектов. Их compiler VMT не устанавливается. Нельзя создавать, удалять или
копировать эти классы как owning-объекты. Подробные offsets, ABI и ограничения
каждого слоя указаны в README рядом с исходником.

Оставшиеся зависимости: `GetDMScriptRoot`, camera/info/frustum manager lookup,
setter-методы, transform и данные камер всё ещё берутся из native. Отложенные
позиционные callbacks `005FF540`, `005FF594`, `005FF5C8` не получили source
credit: у первого 16-байтный вектор и другой порядок регистров output, у двух
других — иной EBX/EDX allocation. После одного целевого исправления proof не
замкнулся. Следующий шаг — установить ABI этих выходов из независимого
исходника/типов, затем пробовать связывать уже принятые реализации через явные
символы. Нельзя считать эти native границы устранёнными по наличию Pascal
декларации или compiler-only заглушки.

`SetCameraEventWheelDelta` (`00601060`) также отложен: текущий Pascal probe
разошёлся по ветвлению и стеку FPU. Его 139 байт остаются native и не входят
в 3 821 байт нового покрытия камеры.

Путь правки: измените Pascal-единицу, выполните её `verify.py` через
`tools/recovery.py run` под claim, затем `camera_contract.py` и единый
`tools/recovery_fast_validate.py` на готовом HEAD. Последняя проверка собирает
полный EXE и сверяет весь образ с pinned baseline. Для утверждения поведения
правки потребуется отдельный owned runtime-сценарий; новые script callbacks
в естественном игровом потоке ещё не испытывались.

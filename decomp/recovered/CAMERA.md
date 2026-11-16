# Модуль камеры

Основная сборка использует 94 доказанных тела камеры: 18 CameraInfo API,
внутренние операции пресетов, девять функций движения, 20 тел кадрового слоя,
четыре скриптовых callback направления и 31 callback параметров/геометрии.
93 тела добавлены этими слоями; `GetCameraInfoManager` уже включён другим слоем
и не дублируется. Это обозначенная часть камеры, не вся подсистема треков и управления.

- [CameraPresets.pas](pascal-camera-presets/CameraPresets.pas): именованные
  пресеты, capture/apply, параметры сглаживания и скриптовые `stdcall` API.
- [CameraMotion.pas](pascal-camera-motion/CameraMotion.pas): старт/остановка,
  шаг интерполяции, подготовка параметров, нормализация и ограничение назначения.
- [CameraFrame.pas](pascal-camera-frame/CameraFrame.pas): полный callback,
  свободная/упругая камера, слежение, высота и геометрия границ.
- [CameraDirections.pas](pascal-camera-directions-20261116/CameraDirections.pas):
  скриптовые направления камеры left/right/forward/backward через заимствованный
  вид объекта; удалены четыре зависимости от оригинальных тел callback.
- [CameraScalarsA.pas](pascal-camera-scalars-a-20261116/CameraScalarsA.pas):
  восемь script API для дистанции до групп, bounded, высоты цели,
  свободного вращения и динамического фокусного расстояния; восемь native тел
  callback заменены Pascal, но manager lookup и bounded setter ещё native.
- [CameraDepthDof.pas](pascal-camera-depth-dof-20261116/CameraDepthDof.pas):
  четыре script API depth of view и dynamic DOF; native depth setter и manager
  lookup остаются явными границами, четыре callback тела заменены Pascal.
- [CameraInfoRecords.pas](pascal-camera-info-records-20261116/CameraInfoRecords.pas):
  четыре script API для record ограничений и свободного вращения; native
  restrict setter и manager lookup ещё нужны, сами callback тела уже Pascal.
- [CameraFocalScene.pas](pascal-camera-focal-scene-20261116/CameraFocalScene.pas):
  пять script API focal length, scene scale и frustum quadrangle; native
  setter и manager lookup ещё нужны, пять callback тел заменены Pascal.
- [CameraMark.pas](pascal-camera-mark-20261116/CameraMark.pas):
  десять script API для скорости движения/поворота к метке, режимов маркера и
  autoraycast; native setter и manager lookup ещё нужны, callback тела Pascal.
- `project.json`: принятые тела, native VA, MAP-имена и доказательства линковки.
- [Направление проекта](../../DEVELOPMENT_DIRECTION.md): критерии готовности
  и следующая связанная задача.

## Где править и какой API использовать

| Задача | Основной исходник и входы | Граница ответственности |
| --- | --- | --- |
| Именованные виды, чтение/запись параметров | `CameraPresets.pas`: 18 `CameraInfo*`/`*CameraInfo*` API с `stdcall`, `PresetApply`, capture/assign | Пресеты и параметры; не создаёт сам игровой контекст |
| Профиль движения между двумя видами | `CameraMotion.pas`: `StartCameraMovement`, `UpdateCameraMovement`, `PrepareInterpolation` | Стартовое/целевое состояние и интерполяция; transform применяет кадровый слой |
| Ограничение назначения, высоты и режимов | `CameraMotion.pas`: `BoundDestination`, `NormalizeRelative`; `CameraFrame.pas`: `ClampHeight`, `UpdateFree`, `UpdateElastic`, `UpdateMarked` | Требует настоящих scene/terrain/target-зависимостей |
| Один полный шаг камеры | `CameraFrame.pas`: `ProgressCamera(A, Times)` / native `007A6430` | Читает transform, выбирает режим, обновляет состояние и записывает transform |

Сначала найдите функцию в `functions` соответствующего слоя `project.json`:
именно этот список устанавливается в EXE. Наличие Pascal-декларации в `interface`
само по себе не означает, что её implementation восстановлен: там также описаны
compiler-only границы. Нельзя вызывать carrier DLL как библиотеку камеры.

`CameraInfoLoadWithProperties(TX,TY,TZ,CX,CY,CZ)` принимает целевую точку T и
абсолютную позицию камеры C; внутри сохраняется относительный вектор C−T.
`CameraInfoReadProperties` возвращает ту же пару. Сглаживание настраивают
`SetCameraInfoSmoothingChange` и `SetCameraInfoSmoothingTime`; время — **миллисекунды**,
setter принимает только значения больше нуля. `UpdateCameraMovement` принимает
`var Double` в **секундах**; `TProgressTime` содержит `DeltaTime` и `NewTime` типа Double.
Прямой шаг движения меняет `SmoothRelative`/`SmoothTarget`, а `ProgressCamera`
применяет их к настоящим transform. Для проверки видимого движения нужен весь путь.

Именованные API работают в уже инициализированном игровом контексте через
`GetDMScriptRoot → SubManager → Bridge → Owner → Presets`. У них нет общего
nil-safe bootstrap. `CameraInfoSaveFromCurrentView` и `CameraInfoLoadToCurrentView`
пропускают операцию при активных `Mode1C9/Mode1CA/Mode1CB`;
`CameraInfoLoadWithProperties` тогда возвращает False.
Неизвестные значения режимов не следует переименовывать в новые функции продукта.

## Типы и владение

| Данные | Контракт |
| --- | --- |
| `PLiveCamera`, `PCamera`, `PCameraFrame` | Заимствованные представления одного engine-owned объекта; каждый слой описывает нужные ему поля. Не выделять/освобождать объект через эти records и не менять offsets/packing |
| `CameraPresets.TCameraPreset` / `PCameraPreset` | Owning-record размером 120 байт: имя `string[20]`, векторы, параметры и две `AnsiString`. `PresetAdd` выделяет пресет, `PresetDeleteIndex` освобождает его; полученный указатель принадлежит менеджеру и не живёт после удаления |
| `CameraMotion.TCameraPreset` | Заимствованный префикс размером 117 байт с теми же нужными движению полями до `Flag74`. Он не заменяет owning-record размером 120 байт для `New`, `Dispose`, полного присваивания или RTTI/managed lifetime |
| `Fallback`, `Previous` | Встроенные значения `TPresetManager`. `PresetByName/Index` при промахе возвращают адрес Fallback, а не nil; проверять индекс до изменения именованного пресета |
| `PropertyA`, `PropertyB` | Managed `AnsiString` с Delphi RTL. Использовать доказанные операции присваивания/удаления, не копировать весь record через сырой `Move` и не обнулять живую память |
| Transform, Bounds, TargetObject, MarkedObject | Заимствованные engine-owned указатели. Их lifetime и scene/container операции остаются native-границами |

Код работает с 32-битным Delphi ABI. Обычные внутренние функции используют
соглашения Delphi, внешние скриптовые API явно объявлены `stdcall`; это не
взаимозаменяемые C API. У разных единиц есть одноимённые типы с частичным
представлением объекта: сохраняйте квалификацию имени при работе с несколькими
слоями. `ValueXXX`, `FactorXXX` и `ModeXXX` фиксируют наблюдаемое смещение,
а не полностью установленную семантику. `TCameraFrame` имеет 980 байт.

Контракт можно проверить без запуска игры:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/toolchain/c3/camera_contract.py
```

Проверка импортирует **реальные исходники** трёх слоёв в отдельную console-программу
и закреплённым Delphi проверяет 105 размеров, смещений и ширин полей девяти
представлений. В частности, общие поля borrowed camera views и manager smoothing
должны перекрываться в тех же местах, обе `AnsiString` пресета — лежать по
`$6C/$70`, а строки живой камеры — по `$1E4/$1E8`. Это проверка ABI, не
разрешение выделять engine-owned объекты через частичные records. Отрицательная
проверка действительно вставляет поле перед `SmoothRelative`, обновляет
interface hash и компилирует: независимый контроль native offsets всё равно
отвергает сдвиг. `Mode1C8` с одинаковой шириной Byte/Boolean не получает новой
семантики от проверки раскладки.

Результат — `decomp/.local/camera-contract-verification.json` и каталог
`camera-contract-verification-probe/` с DPR/EXE/MAP/compiler log. В JSON также
перечислены декларации всех 18 установленных `stdcall` API и **все** bindings
каждого слоя с native VA, установленным Pascal-владельцем и использующими этот
адрес принятыми телами. `GetCameraInfoManager` разрешается в уже установленный
`C3NativePrimitives.sub_00710270` (`00710270`); `BoundedTarget` — в
`TCameraFrameView.ComputeBoundedTarget`. Aliases не увеличивают число тел.
Внешние bindings классифицируются по секции EXE: VMT `UnitClass` находится
в исполняемой секции, поэтому этот признак сам по себе не объявляет адрес
невосстановленной функцией. Это перечень объявленных возможностей и статических
ссылок proof, не трасса вызовов и не счётчик оставшихся функций.

Для своей копии можно передать `--project decomp/.local/my-camera`; у этой
отдельной команды пути отсчитываются от текущего каталога. Её можно использовать
как `validate --proof-script decomp/toolchain/c3/camera_contract.py`.
[Свежая проверка и сохранённые артефакты](../experiments/camera-completion-20261025/contract-report.json).

Из корня репозитория:

```powershell
python decomp/decomp.py mixed build --project recovered
```

Первое включение подтвердило SHA-256 всего EXE
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
При первом включении основная сборка содержала 834 Pascal-тела / 25 182 полных байта, из них 25 152
внутри индекса. Перенос уже доказанного кода не меняет общий числитель проекта:
он тогда остался равен 30 000 уникальных индексированных байт. После кадрового
этапа основная сборка содержит 854 тела / 40 134 индексированных байта;
весь проект — 936 тел / 44 982 индексированных байта, 1,500771705%.

`CameraInfoLoadToCurrentView(Name)` применяет именованный вид сразу либо
начинает движение. `SetCameraInfoSmoothingChange` включает сглаживание,
`SetCameraInfoSmoothingTime` задаёт миллисекунды. `UpdateCameraMovement`
получает указатель на Double delta в секундах и обновляет сглаженные векторы;
их применение к transform выполняет кадровый обработчик `007A6430`.

`PLiveCamera` и `PCamera` — наблюдаемые packed-представления памяти одного
нативного объекта, не полноценные восстановленные Delphi-классы. VMT занимает
первые четыре байта. Не менять размеры, типы и соглашения вызовов без отдельного
ABI-доказательства. Имена некоторых факторов по смещениям отражают ещё
неизвестную семантику.

Compiler-only границы в implementation позволяют Delphi сгенерировать прямой
вызов с нужным ABI. Linker связывает его с native VA; тела заглушек **не
устанавливаются в EXE**, DLL носитель также не загружается в игровой процесс.
Список `camera_bindings` закрепляет scene transforms, геометрию, terrain/constraints,
общие контейнеры, специализированную нормализацию и RTL.

## Как изменить движение

Короткий путь из корня репозитория после `setup`/`doctor`:

```powershell
python decomp/decomp.py camera init --project .local/my-camera --example cubic
python decomp/decomp.py camera inspect --project .local/my-camera
python decomp/decomp.py camera build --project .local/my-camera
```

`init` создаёт самостоятельную копию общей сборки и отказывается перезаписывать
существующий проект. Без `--example cubic` получается исходный baseline. Пример
меняет только два коэффициента `LerpVector` внутри `UpdateCameraMovement`.
Далее правьте Pascal в `decomp/.local/my-camera/`; `inspect` показывает изменение
исходников и публичного контракта, `build` собирает **весь EXE** существующим
строгим backend и выдаёт пути отчётов. Успех `inspect` не доказывает допустимость
правки и не заменяет сборку или проверку поведения.
Этот короткий workflow принимает правки implementation камеры; изменение
manifest, публичного ABI или исходников других слоёв отклоняется до компиляции.
Для нового связанного объёма с изменением контракта нужен отдельный доказанный
путь интеграции, а не обход отказа CLI.
В каталоге `pascal-camera-frame/` лежат частные dependency-копии
`CameraMotion.pas` и `CameraPresets.pas`: их хеши закреплены, менять их нельзя.
Правьте implementation в собственном `pascal-camera-motion/` или
`pascal-camera-presets/`. Ошибка `camera_dependency_source_changed` защищает
согласованность импортированных типов и действует также для прямого
`mixed build --allow-changes`.

Все пути `--project` отсчитываются от `decomp/`. Копия — рабочий проект, не
готовое runtime-окружение. Полная установка assets и состояние игры задаются
отдельно. Новое поведение не прибавляет source coverage исходного binary.

Краткий итог сборки — `build/camera-workflow-report.json` в проекте: путь и
SHA-256 EXE, `whole_file_byte_exact`, изменённые исходники, имена и старые/новые
размеры изменённых тел, число неизменившихся тел и пути полного build/placement
отчётов. Поле `runtime_tested: false` означает, что сборка сама игру не запускала.
`inspect` описывает 58 тел трёх camera-слоёв; 59-е, `GetCameraInfoManager`, уже
устанавливается отдельным принятым слоем. Это не потеря тела при копировании.

Для приёмки самого workflow есть fresh verifier:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/toolchain/c3/verify_camera_workflow.py
```

Он проверяет полный baseline и вариант cubic заново; его можно передать в
`validate --proof-script decomp/toolchain/c3/verify_camera_workflow.py`.
Это проверка сборки и размещения, а не естественной анимации камеры.

Низкоуровневые команды остаются доступны; эквивалентное ручное создание копии:

Создать собственную рабочую копию общей сборки:

```powershell
python decomp/decomp.py batch init --source recovered --project .local/my-camera
```

Править `decomp/.local/my-camera/pascal-camera-motion/CameraMotion.pas`.
Например, в двух вызовах `LerpVector` внутри `UpdateCameraMovement` заменить
косинусный коэффициент на куб нормированного времени:

```pascal
(A^.Elapsed/(A^.Presets^.SmoothingTime/1000))*
(A^.Elapsed/(A^.Presets^.SmoothingTime/1000))*
(A^.Elapsed/(A^.Presets^.SmoothingTime/1000))
```

Пересобрать весь EXE:

```powershell
python decomp/decomp.py mixed build --project .local/my-camera --allow-changes --output .local/my-camera/build/cossacks.cubic.exe
```

Пути аргументов этой команды отсчитываются от `decomp/`. Отчёт сборки —
`decomp/.local/my-camera/build/report.json`, размещение камеры —
`camera-edit-report.json` рядом. Исходная установленная игра не изменяется.
Для запуска нужны собственные игровые данные. Текущий изолированный harness —
`decomp/experiments/camera-runtime-20261023/native_runtime.py`; точная команда и
результат приведены в [отчёте этапа](../experiments/camera-editability-20261023/README.md).

Эта правка проверена: функция выросла **488 → 538 байт**; main mixed build
разместил её код, read-only scalar constants и PE HIGHLOW fixups. В двух
собственных игровых процессах явные шаги полного callback камеры по 150 мс
при длительности 600 мс дали target transform X:

- Исходный cosine: `0 → 18,745 → 64 → 109,255 → 128`.
- Изменённый cubic: `0 → 2 → 16 → 54 → 128`.

Пресеты/параметры восстановлены, процессы остановлены. В этой проверке
отключались границы и пропускалось ограничение высоты, затем флаги возвращались.
Это явные вызовы полного callback на оконном потоке, включая применение к
настоящему transform; естественный игровой таймер и изображение рендера не
проверены. [Полный отчёт и архив](../experiments/camera-module-20261016/).

## Поддерживаемые правки и ограничения

Публичные типы/ABI и export-проект закреплены. Изменять implementation
доказанных функций можно с `--allow-changes`. Неизменившиеся тела повторно
доказываются; изменившиеся обычные функции поддерживают x87, новые размеры,
прямые объявленные вызовы и read-only скаляры шириной 2/4/8/10 байт.
Возвращаемый стековый ABI должен сохраниться. Старые хвосты остаются после
5-байтного JMP, чтобы их прежние loader relocations сохраняли смысл.

Изменённый SEH/finally, новые managed данные, косвенные вызовы/переходы,
запись по абсолютным адресам и новые необъявленные helper-вызовы отвергаются.
Для managed-пресетов поддержан один ограниченный рецепт ниже; произвольное
изменение lifetime или любой функции модуля пока не поддерживается. Типовые
алгоритмические правки движения/нормализации/ограничений проходят тот же строгий
путь сборки; конкретный пример, доказанный A/B, — cubic-интерполяция выше.
Compiler-only тела не заменяют нативные зависимости.

### Ограниченная правка managed-пресета

В собственной baseline-копии `pascal-camera-presets/CameraPresets.pas` можно
заменить только присваивание сглаженной целевой фокусной длины в `PresetApply`:

```pascal
A^.Camera^.TargetFocalLength:=Value^.FocalLength*(0.5);
```

Исходная строка заканчивается `:=Value^.FocalLength;`. Backend принимает decimal
multiplier от **0.125 до 8**; вся остальная единица `CameraPresets` должна точно
совпадать с закреплённым canonical source. Одновременно менять другие выражения
этой единицы нельзя. Затем используйте обычные `camera inspect` и `camera build`
в своей копии. Изменение относится только к сглаженному пути; мгновенное
применение, порядок managed-копирования, прежняя фокусная длина, `Previous` и
`Fallback` сохраняют прежние операции.

Размещение разрешает только прежний 120-байтный RTTI-slot `TCameraPreset` и
неизменённую структуру record/string lifetime, read-only scalar literal и
loader fixups. Это не поддержка новых строк, RTTI, SEH или общих managed edits.
Свежий полный baseline совпал с исходным EXE; коэффициент 0.5 увеличил
`PresetApply` **594 → 601 байт**, остальные 57 тел трёх camera-слоёв повторно
доказаны. Скомпилированные Delphi-фикстуры прошли по 702 проверки baseline и
правки: target focal 80 → 40, сто циклов копирования/присваивания обеих настоящих
`AnsiString`, независимость копий, сохранение Previous/Fallback и мгновенного
пути. Шесть engine helpers здесь заменены явно обозначенными fixture-функциями;
это **не проверка изменённого EXE в игровом процессе**.

Fresh verifier:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/camera-managed-20261025/verify.py
```

[Полные доказательства размещения и фикстур](../experiments/camera-managed-20261025/verification-report.json).

| Оставшаяся граница | Примеры явных bindings | Что это ограничивает |
| --- | --- | --- |
| Жизненный цикл scene и transform | `BaseProgress` (`004CBB04`), `GetPosition` (`00890D28`), `SetPosition` (`00890D00`) | Создание/разрушение камеры, связь с естественным таймером и render не восстановлены этим модулем |
| Terrain и пространство карты | `GetTerrain`, `BaseTerrainHeight`, `TerrainCell`, `CellHeight`, `InsideBounds` | Доказанные алгоритмы камеры используют нативные источники высоты и геометрию |
| Хранилище границ и математические примитивы | `ClearBounds`, `AddBound`, `ClosestPoint`, векторные helpers | Нет самостоятельной Pascal-реализации всех контейнеров и математики |
| Контекст игры, типы объектов и RTL | `ScriptRootSlot` (`008FC414`), `UnitClass`, Delphi string/memory/runtime bindings | Нельзя запускать камеру как независимую библиотеку или менять managed lifetime без ABI и проверки backend |

Это карта семейств, не замена исчерпывающему `camera_bindings` manifest.
Bindings могут вести и к уже установленному Pascal другого слоя: переход между
слоями сам по себе не доказывает оставшийся opaque-код. Для конкретной правки
сверяйте native VA с `functions`, а не считайте все bindings новыми зависимостями.

## Кадровый слой

`pascal-camera-frame/CameraFrame.pas` дополнительно включает 20 доказанных тел:
полный callback, свободную и упругую камеру, слежение, ограничения высоты,
интерполяцию параметров и два вложенных таймера. У таймеров Delphi передаёт
неявную ссылку на стек родителя; они остаются вложенными Pascal-функциями.
`TCameraFrame` — типизированное представление native-памяти, 980 байт.
Смещения полей подписаны; `ValueXXX` обозначают ещё не названные поля, а не
новые пользовательские параметры. `TProgressTime` содержит два Double.

Этот слой устанавливается из исходника в точном baseline. Его 664-байтный
callback отсутствует в исходном индексе и учитывается отдельно. Прочие 14 982
байта входят в покрытие. 219 проверок с фикстурами не заменяют проверку
естественного игрового таймера на карте; прежний A/B-тест полного callback
подтвердил реальное применение редактируемого движения к transform.

Реальные границы слоя перечислены в `camera_bindings` manifest и
`build_recovery.py:EXTERNAL/GLOBALS`. Однострочные пустые тела описывают ABI
для компилятора; сборщик устанавливает только `functions` из manifest.
Редактирование managed-данных и ABI по-прежнему ограничено проверяющим backend.

Метод `TCameraFrameView.ComputeBoundedTarget` использует class-view с теми же
смещениями native-полей и не создаёт нового игрового объекта. `FrameMethodAnchor`
лишь удерживает метод в compiler carrier; этот anchor и новый VMT не устанавливаются
в игру. Исторический стек дополнительного движения содержит захваченный
`InitialRelative`, который далее не читается; исходник сохраняет это поведение.
Сбор границ и их расширение, terrain/object height и дополнительное движение
теперь также устанавливаются из доказанного Pascal. Неописанные native-граничные
функции остаются явными зависимостями; вся подсистема камеры не объявляется
полностью восстановленной.

Runtime follow-up 16 октября выявил внешний script-compile modal при включённых
Workshop-модах. Точный мод/строка не установлены. Историческая успешная A/B-пара
сохранена, новые сборки имеют те же полные SHA. Новый harness требует полного
owned asset snapshot, не разделяет изменяемые scripts/mods с установкой и
отключает моды только в явно выбранном собственном профиле `none`.
Изоляция окружения покрыта отдельными отрицательными тестами. Состояние свежей
проверки и её точный уровень см. в [отчёте 23 октября](../experiments/camera-editability-20261023/README.md).
В свежем owned-запуске baseline дошёл до меню, но bridge отклонил старт skirmish
до загрузки карты. Пробник камеры не инъектировался, cubic не запускался;
новых успешных доказательств естественных кадров этот этап не добавил.
25 октября этот стартовый блокер устранён в owned-профиле: туда скопирован
`hardware.info`, исходный профиль прочитан без изменения; single-player guard
сохранён. Отдельные baseline/cubic процессы загрузили собственные карты с 18
units. [Успешный A/B и сохранённые предыдущие отказы](../experiments/camera-runtime-20261025/run-1792883467752425500/report.json)
подтвердили явные шаги 0..600 мс по 100 мс и **естественный** переход на 8 единиц
за 600 мс: оба профиля интерполяции дали ожидаемый `SmoothTarget.X`, совпавший
с настоящим transform. Значения elapsed поступали от игрового таймера.

Точный объём natural-проверки: исходный `Bounded=0` сохранён, ограничение высоты
включено (`SkipHeight=0`), `ProgressEnabled=1`; `Flag26C` временно установлен
в False для исключения влияния idle-контроля, затем восстановлен с проверкой.
Количество пресетов восстановлено, оба owned PID остановлены. Активные bounds,
обычный input/idle после остановки и rendered output не проверены. Это новый
native proof правки движения cubic; ограниченный managed-рецепт `PresetApply`
по-прежнему подтверждён только полной сборкой и Delphi-фикстурами.

Воспроизведение требует собственного `hardware.info` для инициализированного
профиля (harness копирует файл только в owned-пакет):

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/camera-runtime-20261025/native_runtime.py --assets .local/owned-assets --edited-project decomp/.local/my-camera --hardware-info PATH_TO_OWN_HARDWARE_INFO
```

`my-camera` здесь должен содержать собранную cubic-правку, не managed-рецепт.
Следующие объёмы — перечисленные режимы/границы и native-проверка managed-правки,
а не повторное достижение процента покрытия.

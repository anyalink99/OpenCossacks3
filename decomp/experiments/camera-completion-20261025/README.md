# Камера: контракт и ограниченные managed-правки, 25 октября 2026

Этот этап делает уже интегрированный объём камеры пригоднее для разработки.
Он не выбирает новые recovery candidates и не добавляет исходное покрытие:
**936 уникальных Pascal-тел / 44 982 из 2 997 258 индексированных байт,
1,500771705%**. Из них три camera-слоя устанавливают 58 тел; accessor
`GetCameraInfoManager` установлен отдельным принятым Pascal-слоем и даёт
59-е тело обозначенного объёма камеры. Вне индекса остаются прежние 694 байта.
Полнота всей подсистемы камеры, треки, native scene lifetime и rendering этим
этапом не объявляются восстановленными.

## Реальный контракт для разработчика

[Fresh report](contract-report.json), [пять отрицательных/независимых проверок](contract-tests.json)
и [compiler probe](contract-report-probe/CameraLayout.dpr) сохраняют проверку
**реальных** `CameraPresets`, `CameraMotion`, `CameraFrame`. Закреплённый Delphi
компилирует их без fixture-подмен исходников; console-программа выдаёт фактические
размеры и адреса полей. Проверены **105** размеров, offsets и widths девяти типов.
DPR, полный EXE, MAP и compiler log сохранены вместе; хеши — в отчёте.

Практически существенный результат: `CameraPresets.TCameraPreset` занимает
120 байт и является owning-record менеджера; `CameraMotion.TCameraPreset`
занимает 117 байт и является borrowed prefix view. Совпадение нужных полей не
разрешает `New`, `Dispose`, managed-присваивание всего record или RTTI-операции
через короткий view. Обе строки пресета находятся по `$6C/$70`, живой камеры —
по `$1E4/$1E8`; они требуют Delphi RTL lifetime. Live camera и manager views
также описывают engine-owned память, а не новые выделяемые объекты.

Отрицательная проверка вставляет реальный байт перед `SmoothRelative`, обновляет
проверяемый interface hash и компилирует. Native offsets всё равно отвергают
сдвиг: проверка не сводится к сравнению двух одинаковых констант или hash.

Отчёт также содержит 18 `stdcall` деклараций установленного скриптового API и
все bindings каждого слоя. Каждый адрес сопоставляется с точным установленным
Pascal entry либо секцией исходного EXE; перечислены использующие его принятые
тела из строгих proof. `GetCameraInfoManager` соответствует
`C3NativePrimitives.sub_00710270`, `BoundedTarget` —
`TCameraFrameView.ComputeBoundedTarget`. Важное ограничение: VMT `UnitClass`
лежит в CODE, поэтому внешний адрес в исполняемой секции не называется
автоматически невосстановленной функцией. Неиспользуемый declared binding
остаётся в перечне; это статическая карта контракта, не runtime call graph.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/toolchain/c3/camera_contract.py
python tools/recovery.py run --claim CLAIM_UUID -- python -m unittest discover -s decomp/toolchain/c3 -p test_camera_contract.py -v
```

Default report — `decomp/.local/camera-contract-verification.json`; рядом
создаётся каталог probe-артефактов. Для своей копии добавьте
`--project decomp/.local/my-camera`. Пути этого verifier отсчитываются от
текущего каталога. Его можно передать в guarded `validate --proof-script`.
Игра не запускается; расположение типов не подтверждает поведение камеры.

## Поддержанный managed-рецепт

В baseline-копии изменяется только строка `PresetApply`:

```pascal
A^.Camera^.TargetFocalLength:=Value^.FocalLength*(0.5);
```

Decimal multiplier допускается от **0.125 до 8**. Весь остальной `CameraPresets`
должен совпадать с hash-pinned canonical source. Шаблон сохраняет порядок
операций, `@CopyRecord`, обе managed-строки и их lifetime; новые RTTI, строки,
SEH, explicit segment overrides или произвольные Presets edits не разрешаются.
Размещается только прежний проверенный 120-байтный RTTI-slot, scalar literal и
полные PE HIGHLOW fixups. Native compiler placeholders не устанавливаются.

[Свежий полный отчёт](../camera-managed-20261025/verification-report.json)
подтверждает baseline SHA-256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040` и
изменённый EXE
`65675999ef85bc695835e8a02c50f5676434f5adbab65c8307cf33dc801c51fb`.
`PresetApply` вырос **594 → 601 байт**; остальные 57 тел трёх camera-слоёв
повторно доказаны. Source coverage исходного binary не увеличилось.

По **702 Delphi fixture checks** каждого варианта проверяют target focal
80 → 40 для multiplier 0.5, сто циклов настоящего managed record/string
copy/reassignment, независимость обеих строк, сохранение Previous/Fallback,
старой focal length и мгновенного пути. Шесть engine helpers — явно обозначенные
fixture-функции. Это проверка настоящего Delphi managed lifetime в исполняемой
фикстуре и строгого размещения полного EXE; **игровое выполнение этой новой
правки пока не доказано**.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/camera-managed-20261025/verify.py
```

## Критерии готовности оставшегося объёма

| Уровень | Доказательство | Граница |
| --- | --- | --- |
| API, ownership и layout | 18 установленных stdcall API; 105 реальных compiler checks; точные binding owners | Частичные views не становятся owning-классами, semantic names не выводятся только из offsets |
| Полный EXE ограниченной managed-правки | Fresh baseline и 0.5, рост 594 → 601, полное размещение и 57 строгих неизменённых тел | Принят один canonical recipe, не произвольные managed изменения |
| Managed lifetime рецепта | По 702 настоящие Delphi fixture checks | Шесть engine helpers заменены фикстурами; native-EXE behavior отдельно |
| Историческое изменение движения | Cosine/cubic явные полные callbacks меняли настоящий transform | Доказательство 16 октября, не естественные кадры новой проверки |
| Естественный кадровый конвейер | Fresh owned baseline/cubic A/B: карта, advancing game time, 8 единиц / 600 мс, разные естественные кривые и настоящий transform | Исходный Bounded=0; высота включена; Flag26C временно выключен и восстановлен; активные bounds и обычный idle/input отдельно |
| Изображение и полнота подсистемы | Отдельная проверка rendered output, режимов, треков и оставшихся native boundaries | Не выводится из layout, coverage или callback state |

## Новый native A/B на собственной карте

[Успешный полный отчёт](../camera-runtime-20261025/run-1792883467752425500/report.json)
сохраняет два owned процесса: baseline PID 21228 и cubic PID 4276; оба загрузили
карты с 18 units и продвигающимся игровым временем. Отдельные явные motion/full
frame callbacks прошли шаги 0..600 мс по 100 мс. Затем **естественный таймер**
выполнил переход на 8 единиц за 600 мс игрового elapsed: 12 phase-наблюдений
baseline и 13 cubic (609/640 мс wall clock до остановки) подтвердили разные
кривые по реальному elapsed, применение к transform
и завершение движения. Cubic EXE имеет SHA-256
`c27908ee3a8cf5a4274c04683c48467b5299305df7468f9ecf625193521a08d0`;
это изменение движения, а не managed-рецепт выше.

Сценарий ограничен явно: исходный `Bounded=0` сохранён, `SkipHeight=0`
(ограничение высоты включено), `ProgressEnabled=1`. `Flag26C` временно выключен,
чтобы idle-контроль не менял endpoint; затем его восстановление проверено.
Количество пресетов восстановлено, оба собственных PID остановлены. Активные
границы, обычный input/idle после остановки, rendering и новый managed EXE в игре
не проверены. Предыдущие неуспешные прогоны сохранены без переписывания.

Стартовый отказ оказался связан с first-run configuration utility в пустом
owned-профиле; копирование `hardware.info` в собственный пакет позволило
дойти до карты без изменения исходного профиля, installed mods или guard.
Команда текущего harness и bootstrap-параметр приведены в CAMERA.md.

Текущая публичная точка входа для разработчика —
[CAMERA.md](../../recovered/CAMERA.md). Исторические отчёты не переписываются:
[16 октября](../camera-module-20261016/README.md),
[23 октября](../camera-editability-20261023/README.md).

## Квота

Начальный обезличенный [снимок](usage-before.json): **4% использовано / 96%
осталось**, окно 10 080 минут, reset `1793383169`. Последующее показание может
отличаться на одну секунду (`1793383168`); это отмечается явно и не считается
доказательством нового окна. Порог раннего сообщения координатору — 7%, остановки
новой работы — 8%, чтобы оставить резерв и минимум 90% пользователю.
Разность целочисленных account-wide показаний не является точным расходом
токенов модели или отдельного агента. Итоговый снимок сохраняет интегратор
после завершающей проверки и публикации.

[Перед итоговой проверкой и публикацией](usage-before-publication.json):
**4% → 7% использовано**, видимая разница **+3 процентных пункта**, осталось **93%**.
Новые игровые прогоны завершены; осталось проверить объединённый коммит и
опубликовать его. Конечное показание сообщается после push.

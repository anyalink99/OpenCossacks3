# Текущий переносимый проект Cossacks 3

Это основной проверенный снимок для сборки всей игры. Роли остальных
каталогов: [карта проекта](../../PROJECT_LAYOUT.md).
`../../decompiled/` содержит исследовательский псевдокод и не участвует
в этой сборке.

Сборка из корня репозитория:

```powershell
python decomp/experiments/fixed-map-bindings-127/mixed.py build --project decomp/recovered
```

Нужен Python с `pefile` и `capstone`; компилятор Delphi, DCU и NASM включены
в этот закрытый снимок. Установленная игра/эталонный EXE для сборки не читаются.
Исходники: `pascal/`, `pascal-primitives*/`, `asm/`. Какие тела действительно
используются, определяет `project.json`; неуспешные кандидаты не устанавливаются.

`pascal-vcl-142/Forms.pas` содержит установленный конструктор `TScreen.Create`
и связанные методы времени жизни экрана. Владение списками и шрифтами,
оставшиеся native-границы и непроверенные стадии изменения описаны в
[руководстве партии](../experiments/vcl-screen-constructor-20261120/README.md).

`pascal-xsound-view/` содержит три getter звукового объёма. Представления
объектов заимствованы у движка; смещения, нативные границы и непроверенные
стадии описаны в [руководстве](../experiments/xsound-view-20261120/README.md).
Дополнительные параметры источника представлены в `pascal-xsound-more/`;
особенность native getter и границы владения описаны в [руководстве](../experiments/xsound-more-20261120/README.md).
Их setters находятся в `pascal-xsound-set/` и вызывают ранее доказанные
методы источника и сферы; [границы](../experiments/xsound-set-20261120/README.md).
Состояние emitter доступно через `pascal-xsound-state/`; [владение и проверки](../experiments/xsound-state-20261120/README.md).
Методы библиотеки и имени звука доступны через `pascal-xsound-library/`. [Владение и проверки](../experiments/xsound-library-20261120/README.md).
Кэш библиотеки, выбор sample и управление emitter доступны через `pascal-xsound-controls/`. [Владение и проверки](../experiments/xsound-controls-20261120/README.md).

1 426 Pascal-тел / 95 725 полных байт (92 313 внутри индекса)  отдельно
94 DCU-тела / 4115 байт. [Модуль камеры](CAMERA.md) включён в основной manifest;
его compiler-only границы не устанавливаются в EXE.
[Математические преобразования](pascal-math-transform/README.md) добавляют
полные Pascal-тела декомпозиции матрицы, интерполяции кватернионов и извлечения frustum.
[Дополнительный GLScene math](pascal-glscene-math/README.md) устанавливает
40 новых Pascal-тел из двух исторических carriers с явным whitelist.
[Сцена, списки, текстуры, GLState и connectivity](pascal-glscene-scene/README.md)
добавляют 93 полных тела / 3 939 байт с native-границами и CPU fixtures.
[Lifecycle и texture boundaries](pascal-glscene-lifecycle/README.md) добавляют ещё
22 полных тела / 2 083 indexed bytes и 43 отдельно доказанных finally-tail bytes.
[Первая data-пачка GLScene](pascal-glscene-data-01/README.md): 38 полных тел /
1 968 indexed bytes из 50 проверенных адресов. Native/borrowed ownership,
VMT-адаптация и ограничения правок описаны в руководстве модуля.
Остальное — ASM и закреплённые opaque-блоки, не полный исходный Delphi игры.

[Пакетные кодеки и секции состояния](pascal-replay-codecs/README.md) добавляют
100 полное Pascal-тело / 4 296 indexed bytes: типизированный заголовок пакета,
строковые/скалярные операции, загрузку записи повтора, пул пакетов и парные
сериализаторы секций с явными native-границами. Проверки включают 1 427 owned
fixtures, 200 отрицательных мутаций и 13 полных ABI spans. Это отдельный
проверенный объём; дочерние payloads и диспетчер команд повторов ещё native.

[Повторы, сохранения и карты](pascal-save-replay/README.md): 60 полных тел /
4 543 indexed bytes + 172 independently owned handler bytes из 66 кандидатов.
Пакетные примитивы, RecordCustom, пути и две операции контейнера доступны через
явные borrowed/native-границы; полный граф сохранённой игры ещё не восстановлен.
[Продолжение map IO](pascal-map-io/README.md) добавляет 11 полных тел /
4 557 indexed bytes + 130 байт вне индекса: файловые обёртки, оба map writers,
replay splice, TagObject и string/section helpers. 48 258 owned checks покрывают
память, callbacks, ошибки и offscreen bitmap previews. Из исходных 66 адресов
в той пачке приняты 65; следующим этапом полный загрузчик `00714940` восстановлен
в [Pascal loader](pascal-map-loader/README.md). Другие дочерние сериализаторы остаются native. Поддержаны и проверены правки с прежним layout; это не завершение
подсистемы и не проверка реального сохранения/загрузки в движке.
[Граф замков/стен](pascal-castle-graph/README.md) устанавливает ещё 60 полных тел /
6 881 indexed bytes + 328 вне индекса. Коллекции, paired IO и восстановление ссылок
проверены на собственных графах; geometry/import и остальная карта остаются native.
Правка начального имени нового замка проходит полный EXE и fixture golden checks.

[Импорт вариаций и OSW-узлы](pascal-castle-import/README.md): 16 новых тел /
1 980 indexed bytes + 136 вне индекса. 70 owned checks проверяют дерево свойств,
заимствованные ссылки и файловую обёртку; native lexer/converters остаются явными
границами. Три не совпавших кандидата сохранены native без зачёта исходников.

[Импортер пресетов](pascal-castle-presets/README.md): полное тело `0074A658` /
1 124 indexed bytes + 14 вне индекса. 96 owned checks покрывают вложенные блоки,
Parent-пути, placeholders, повторный импорт и частичные изменения при исключении.
Два других кандидата пачки остаются native без зачёта исходников.

Итоговый EXE совпадает с эталоном побайтно; отчёт: `build/report.json`.

Сохранять снимок целиком: `project.json`, Pascal, ASM, `opaque.bin` и
`tools/` вместе образуют входы сборки. Не каждый кандидат в каталоге принят:
это определяет манифест. Для новых изменений сначала создать рабочую копию
из корня репозитория:

```powershell
python decomp/decomp.py batch init --source recovered --project .local/my-work
```

Она появится в `decomp/.local/my-work/`; проверенный снимок не следует
перезаписывать непринятыми экспериментами.

Инструментарий, ограничения, проверки и изменения размера функций:
[../docs/batch-automation.md](../docs/batch-automation.md).
Предыдущий замороженный baseline сохранён в `../mixed/`.

Только для закрытого репозитория владельца; публичное распространение игры
или коммерческого компилятора этим снимком не разрешается.

[OSW text readers и двунаправленные преобразования](pascal-osw-codecs/README.md)
добавляют 21 полное тело / 3 165 indexed + 161 outside-index bytes. 165 owned checks
проверяют текстовый разбор, типизированное чтение/запись и импорт графа замка;
бинарные/внешние ссылки, native float helpers и движок остаются отдельными границами.

[OSW graph](pascal-osw-graph/README.md): 27 полных тел / 2 831 indexed + 336 outside-index байт; узлы/владение, пути, ссылки/кэш и бинарное чтение. 154 owned fixtures и 84 negative checks; копирование, расширенный поиск и внешний binary writer остаются native.

[OSW search/copy](pascal-osw-search/README.md): 6 полных тел / 830 indexed + 16 outside-index байт. Копирование дерева, расширенный поиск, enabled-перечисления и ANSI-поиск символа; 347 owned checks, 22 negative checks и 13 полных stock ABI spans. Сложный native bracket parser, внешний поиск и binary writer остаются отдельными границами.

[OSW indices](pascal-osw-indices/README.md): 3 полных тела / 1 234 indexed + 49 outside-index байт. Токены, скобки/запятые и канонический остаток; 166 owned checks, 30 negative checks и 15 полных RTL ABI. Нативное чтение кавычек сохраняется; его отличающаяся D7-модель не устанавливается и не считается исходником.

[Paired map/script/player state](pascal-map-state/README.md): 37 complete bodies / 6 036 indexed + 44 outside-index bytes. Full map read/write, full and partial player writes, season records/selection and script global/callback order are installed. Native children, scene/environment and the player reader remain open. This and the preceding packet/state increment form a 137-function delivery.

[Bounded environment serialization](pascal-environment-state/README.md): 38 complete functions / 9 438 indexed + 98 outside-index = 9 536 full native bytes, within the user cap of 10 000. Calendar, sky/fog, air/wind, cloud/light and container pairs are installed. Owned fixture and native backend boundaries remain explicit.

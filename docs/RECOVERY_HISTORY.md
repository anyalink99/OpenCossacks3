# История восстановления

24 ноября 2026. Восстановлен обработчик Variants.NegateAny. Он преобразует пользовательское значение через ChangeAnyProc и передаёт результат в диспетчер отрицания. Прирост составил 20 уникальных байт. [Доказательство](../decomp/experiments/variants-negate-any-20261124/README.md).

24 ноября 2026. Из объявлений Pascal восстановлены таблицы загрузки ресурсов ExtCtrls (380 байт), Menus (148) и Indy IdComponent (76). Обычная сборка восстановила 604 из 604 подменённых байт в трёх блоках. [Доказательство](../decomp/experiments/delphi-library-resource-table-storage-20261124/README.md).

24 ноября 2026. Восстановлен финализатор Indy IdComponent, освобождающий девять управляемых строк массива IdStati. Прирост составил 69 уникальных байт. [Доказательство](../decomp/experiments/indy-status-array-finalization-20261124/README.md).

24 ноября 2026. Восстановлена вложенная функция Next из SysUtils.ExtractRelativePath, которая делит путь на компоненты и передвигает указатель вызывающей стороны. Прирост составил 48 уникальных байт. [Доказательство](../decomp/experiments/sysutils-relative-path-token-20261124/README.md).

24 ноября 2026. Восстановлен Graphics.TBitmap.Assign с освобождением старого контекста рисования перед захватом BitmapImageLock. Прирост составил 247 уникальных байт. [Доказательство](../decomp/experiments/stock-graphics-bitmap-assign-context-20261124/README.md).

24 ноября 2026. Восстановлен Controls.TWinControl.UpdateShowing с рекурсивным обновлением дочерних окон и откатом состояния при исключении. Прирост составил 250 уникальных байт. [Доказательство](../decomp/experiments/stock-controls-update-showing-20261124/README.md).

24 ноября 2026. Восстановлен TCustomSynEdit.MouseDown с исходным поведением поля редактора. Проверены динамический индекс −43 и двенадцать вызовов уже принятых процедур SynEdit. Прирост составил 663 уникальных байт. [Доказательство](../decomp/experiments/synedit-gutter-mouse-state-20261124/README.md).

24 ноября 2026. Восстановлен Classes.RemoveFixups по вызову из слота Destroy класса TPersistent и привязке GlobalFixupList. Прирост составил 132 уникальных байт. [Доказательство](../decomp/experiments/stock-classes-persistent-remove-fixups-20261124/README.md).

24 ноября 2026. Восстановлен Forms.TApplication.CreateHandle. Процедура регистрирует класс окна, создаёт окно приложения и настраивает системное меню. Прирост составил 429 уникальных байт. [Доказательство](../decomp/experiments/stock-forms-application-window-class-20261124/README.md).

24 ноября 2026. Проверены Classes.IsUniqueGlobalComponentName, TStrings.SetNameValueSeparator и TStringList.ExchangeItems. Две последние процедуры заменили слоты штатного DCU. Прирост составил 98 уникальных байт. [Доказательство](../decomp/experiments/stock-classes-names-and-string-items-20261124/README.md).

24 ноября 2026. Из TntUnicode 2.3.0 установлен TTntApplication.ProcessMessage. Прирост составил 249 уникальных байт. [Доказательство](../decomp/experiments/stock-tnt-message-dispatch-20261124/README.md).

24 ноября 2026. Из Variants.pas установлены _VarToDouble и VarCopyNoIndDeep. Прирост составил 936 уникальных байт, включая 168 вне исторического индекса. [Доказательство](../decomp/experiments/stock-variants-double-deepcopy-20261124/README.md).

24 ноября 2026. Из Variants.pas установлены VarCopyByRef и _OleVarFromLStr. Прирост составил 548 уникальных байт, включая 96 вне исторического индекса. [Доказательство](../decomp/experiments/stock-variants-byref-ole-copy-20261124/README.md).

24 ноября 2026. Из Variants.pas установлены VarCompareAny, VarCompareRare и рекурсивный диспетчер VarCompare. Прирост составил 1 368 уникальных байт, включая 59 вне исторического индекса. [Доказательство](../decomp/experiments/stock-variants-comparison-20261124/README.md).

24 ноября 2026. Из stock-исходников Forms и Controls установлены TCustomForm.SetLayeredAttribs и SetImeMode. Прирост составил 432 уникальных байта. [Доказательство](../decomp/experiments/stock-forms-controls-window-attributes-20261124/README.md).

24 ноября 2026. Из Classes.pas установлены CheckSynchronize и перегрузка TThread.Synchronize для PSynchronizeRecord. Восстановлены очередь вызовов и ожидание их выполнения главным потоком. Уникальный прирост составил 734 байта, из них 175 вне исторического индекса. [Доказательство](../decomp/experiments/stock-classes-thread-dispatch-20261124/README.md).

24 ноября 2026. Подключены InitInheritedComponent и GlobalFixupReferences из Classes.pas. Восстановлена инициализация наследуемого компонента и обработка ссылок между компонентами. Прирост составил 611 уникальных байт, из них 179 вне исторического индекса. [Доказательство](../decomp/experiments/stock-classes-component-fixups-20261124/README.md).

24 ноября 2026. Установлены четыре тела Classes, Graphics и Controls для COM-потока, форматов графики, буфера обмена и обработки оконных сообщений. Прибавлено 526 уникальных байт, из них 105 вне исторического индекса. [Доказательство](../decomp/experiments/stock-vcl-stream-window-graphics-20261124/README.md).

24 ноября 2026. Установлен конструктор Classes.TClassFinder.Create для выбора групп зарегистрированных классов. Прирост составил 298 уникальных байт, из них 43 вне исторического индекса. [Доказательство](../decomp/experiments/stock-classes-classfinder-constructor-20261124/README.md).

24 ноября 2026. Установлено тело Classes.TReader.ReadPropValue для чтения значений опубликованных свойств. Прирост составил 775 уникальных байт, из них 80 вне исторического индекса. [Доказательство](../decomp/experiments/stock-classes-reader-property-value-20261124/README.md).

24 ноября 2026. Из исходника Delphi 7 установлены четыре тела для чтения компонентов и свойств, сравнения с умолчанием и записи свойств. Прирост составил 1 729 уникальных байт, из них 290 вне исторического индекса. [Доказательства](../decomp/experiments/stock-classes-component-properties-20261124/README.md).

24 ноября 2026. Штатные `TReader.ReadVariant` и `TWriter.WriteVariant` установлены из Delphi 7 Classes. Два тела дают 1 520 уникальных байт, включая 268 байт вне исторического индекса. [Доказательство](../decomp/experiments/stock-classes-stream-variants-20261124/README.md).

24 ноября 2026. Установлены четыре процедуры ComCtrls для текста вкладок, создания и перестановки колонок и обновления кнопок (+965 байт, 114 вне исторического индекса). У `UpdateColumnOrder` подтверждены родительский кадр и RTTI динамического массива Integer. [Доказательство](../decomp/experiments/stock-comctrls-header-tabs-toolbar-20261124/README.md).

24 ноября 2026. Вложенная функция `Classes.ReadCustomVariant` восстановлена по Delphi 7 (+437 байт, 86 вне исторического индекса). Связь с `TReader.ReadVariant` подтверждена по вызывающей инструкции, скрытому аргументу кадра и слоту результата Variant. [Доказательство](../decomp/experiments/stock-classes-custom-variant-reader-20261124/README.md).

24 ноября 2026. Восстановлен поиск типа Variant по имени класса (+231 байт). [Доказательство](../decomp/experiments/stock-variant-name-lookup-20261124/README.md).

24 ноября 2026. Установлена штатная процедура `TMenuItem.Clear` (+42 байта вне исторического индекса). [Доказательство](../decomp/experiments/stock-menus-clear-20261124/README.md).

24 ноября 2026. Установлена штатная процедура `Menus.Error` (+28 байт). [Доказательство](../decomp/experiments/stock-menus-error-20261124/README.md).

24 ноября 2026. Установлены шесть штатных тел Delphi 7 Variants и SysUtils (+396 байт). [Доказательство](../decomp/experiments/stock-rtl-variant-bindings-20261124/README.md).

24 ноября 2026. Установлена штатная вложенная процедура `Classes.WriteObjectProp` (+511 байт). [Доказательство](../decomp/experiments/stock-d7-writer-object-prop-20261124/README.md).

24 ноября 2026. Установлены штатные `TBitmap.Create` и `TApplication.MessageBox` (+464 байта). [Доказательство](../decomp/experiments/stock-vcl-address-witnesses-20261124/README.md).

24 ноября 2026. Установлены три вложенные процедуры Classes и перегрузка Graphics с параметром TRect (+612 байт). [Доказательство](../decomp/experiments/stock-d7-paired-abi-20261124/README.md).

24 ноября 2026. Установлены шесть тел Delphi 7 Classes, Controls, Forms и Grids (+1 060 байт). [Доказательство](../decomp/experiments/stock-d7-constructor-finally-20261124/README.md).

24 ноября 2026. Установлено тело `Controls.TControl.Hide` из Delphi 7 (+8 байт). [Доказательство](../decomp/experiments/stock-vcl-hide-rectangle-20261124/README.md).

23 ноября 2026. Ещё 907 процедур игрового кода по шаблонам (60 029 байт) из расширенного лифтера `tools/d7_lifter`, включая `try/except`, процедуры из нескольких фрагментов и процедуры вне фиксированного индекса; всего 42,964%. [Лифтер](../tools/d7_lifter/README.md) · [раунд 36](../decomp/experiments/game-template-bodies-36-20261123/README.md)

23 ноября 2026. C-ядро JPEG 6b собирается Borland C++ 5.6 из исходников IJG (72 740 байт) и ещё 2 117 процедур игрового кода по шаблонам (79 708 байт); всего 41,923%. [JPEG](../decomp/experiments/c-jpeg6b-core-20261123/README.md) · [шаблоны](../decomp/experiments/game-template-bodies-29-20261123/README.md)

23 ноября 2026. Ещё 277 процедур игрового кода по шаблонам, 6 683 байт; поля, сравниваемые в памяти и читаемые повторно, оказались `AnsiString`. [Доказательства](../decomp/experiments/game-template-bodies-5-20261123/README.md) · [все партии](../decomp/experiments/game-template-bodies-2-20261123/README.md)

23 ноября 2026. 212 процедур игрового кода по шаблонам формы инструкций, 4 299 байт, и сканер кандидатов каталога вне фиксированного индекса (только для поиска). [Доказательства](../decomp/experiments/game-template-bodies-20261123/README.md)

23 ноября 2026. Девять тел GLScene с анонимными нативными входами, 1 355 байт, с защитой от ошибочной атрибуции похожих тел. [Доказательства](../decomp/experiments/glscene-unnamed-bodies-20261122/README.md)

22 ноября 2026. Установлены 80 принятых тел октябрьских пилотов (4 826 байт) из их исходных Pascal-модулей без нового зачёта; ledger и установленный код теперь совпадают по индексным байтам. Добавлено правило повторного использования принятых записей в preflight и генератор каталога версии 2. [Доказательства](../decomp/experiments/pilot-bodies-20261122/README.md)

22 ноября 2026. Профили `d7-frames-bounds-v1` и `d7-except-sparse-case-v6`, общее правило замены DCU, пересборка носителей и правила привязки форка OSW для сканера. 29 тел Variants, 9 слотов DCU и 3 конструктора GLScene: 12 456 байт. [Variants](../decomp/experiments/variants-pascal-remainder-20261122/README.md).

22 ноября 2026. Объединены локальные партии по 36 claims RegExpr, GLScene и Delphi. Прирост установленного исходного покрытия составил 13 423 уникальных байта. [Пакет и маршрут проверки](../decomp/experiments/combined-publication-20261122/README.md).

22 ноября 2026. Из проверенных Pascal-значений порождаются 42 строковых операнда PsAPI и SynEdit, 942 уникальных байта данных. [Доказательства](../decomp/experiments/pascal-string-operand-storage-20261122/README.md).

22 ноября 2026. Подключены 547 байт из штатного Delphi 7 PsAPI, включая загрузчик, обёртку `GetProcessMemoryInfo` и пару стартовых слотов. [Доказательства](../decomp/experiments/delphi-psapi-20261122/README.md).

22 ноября 2026. Смешанная сборка порождает из проверенных Pascal-значений 38 строк RTL, VCL, SynEdit и Indy, 548 уникальных байт данных. [Доказательства](../decomp/experiments/library-ansi-storage-20261122/README.md).

22 ноября 2026. Смешанная сборка порождает 101 имя команды SynEdit из доказанных Pascal-значений, 2 056 уникальных байт данных. [Доказательства](../decomp/experiments/synedit-command-name-storage-20261122/README.md).

22 ноября 2026. Подключены 486 байт инициализации и финализации девяти модулей TNT, SynEdit и Indy. [Доказательства](../decomp/experiments/paired-library-counters-20261122/README.md).

22 ноября 2026. Подключены 138 уникальных байт из трёх финализаторов SynEdit и TNT с доказанным владением счётчиками парных стартовых слотов. [Доказательства](../decomp/experiments/synedit-tnt-counter-finalization-20261122/README.md).

22 ноября 2026. Подключён финализатор таблицы команд SynEdit с доказанным startup slot, 69 уникальных байт Delphi. [Доказательства](../decomp/experiments/synedit-keycmds-finalization-20261122/README.md).

22 ноября 2026. Delphi `ExtCtrls.Finalization` добавил 69 уникальных байт Pascal вне исторического индекса. [Доказательства](../decomp/experiments/delphi-extctrls-record-finalization-20261122/README.md).

22 ноября 2026. Установлены 164 байта Pascal из четырёх слотов Delphi `IniFiles` и `TypInfo` вне исторического индекса. [Доказательства](../decomp/experiments/delphi-ini-typinfo-lifecycle-20261122/README.md).

22 ноября 2026. Delphi `Registry.CloseKey` и два слота жизненного цикла модуля добавили 123 уникальных байта Pascal, из них 77 вне исторического индекса. [Доказательства](../decomp/experiments/delphi-registry-close-lifecycle-20261122/README.md).

22 ноября 2026. Delphi `SysUtils.IsLeapYear` и `SysUtils.MapException` подключены из Pascal. Переход с DCU добавил 184 байта исходного покрытия. [Доказательства](../decomp/experiments/delphi-sysutils-calendar-exception-20261122/README.md).

22 ноября 2026. После объединения локального и опубликованного восстановления установлено 2 217 343 байта из 5 768 048 (38,441826420%). Из 748 локальных тел 230 уже имели опубликованных владельцев. Установлены 518 дополнительных тел на 101 992 байта. История обеих линий приведена ниже.

22 ноября 2026. Таблицы клавиатуры, FMOD, менеджера памяти, JPEG, zlib, VCL, Indy, XCliff и другие данные добавили 25 628 байт. После подмены всех исходно зависимых байтов DATA осталось 18 116 отличий. [Результаты проверки](../decomp/experiments/data-section-20261122/README.md).

22 ноября 2026. Ресурсный каталог, 35 редактируемых PNG, данные модулей, диалога и версии позволили восстановить 68 463 байта. Секция `.rsrc` собирается из исходников на 127 984 из 128 000 байт. Не установлен исходный вход для 16 байт DVCLAL. [Отчёт](../decomp/experiments/resource-section-20261122/README.md).

22 ноября 2026, локальный аудит всего остатка `opaque.bin`. Объявления Pascal, RTTI, именованные импорты и три таблицы добавили 44 325 уникальных байт данных. Зависимость mixed EXE от шаблона снизилась с 2 012 565 до 1 968 240 байт. Общая физическая метрика составляет **2 112 356 / 5 768 048 (36,621678599%)**. [Доказательства и оставшиеся совпадения](../decomp/experiments/opaque-source-audit-20261122/README.md).

21 ноября 2026, экспериментальный клон. Цель прямого вызова из именованной VarIsArray установила владельца 67 байт приватной GetVarDataArrayInfo. [Доказательства](../decomp/experiments/variants-array-info-owner-20261121/README.md).

21 ноября 2026, локально. Delphi socket status and error callback. Прирост 183 байт. [Доказательства](../decomp/experiments/delphi-socket-error-callback-20261121/README.md).

21 ноября 2026, экспериментальный клон. На 39 сборках проверены три порога размера. Установлено 4 байта метода TControl.GetParentComponent. [Результаты](../decomp/experiments/named-size-sensitivity-20261121/README.md).

21 ноября 2026, экспериментальный клон. Проверка родительского кадра установила 91 байт Variants.Increment, поиск коротких тел в свободных промежутках установил 4 байта AppEvnts.TMultiCaster.BeginDispatch. [Результаты по семи способам](../decomp/experiments/remainder-seven-20261121/README.md).

21 ноября 2026, локально. Delphi thread entry and cleanup. Прирост 165 байт. [Доказательства](../decomp/experiments/delphi-thread-entry-20261121/README.md).

21 ноября 2026, локально. Delphi toolbar button positioning. Прирост 325 байт. [Доказательства](../decomp/experiments/delphi-toolbar-button-index-20261121/README.md).

21 ноября 2026, локально. Delphi startup and teardown slots. Прирост 389 байт. [Доказательства](../decomp/experiments/delphi-wide-unit-lifecycle-20261121/README.md).

21 ноября 2026, локально. ComboBoxEx collection notification. Прирост 110 байт. [Доказательства](../decomp/experiments/delphi-vcl-collection-notify-20261121/README.md).

21 ноября 2026, локально. SynEdit word-wrap display coordinates. Прирост 177 байт. [Доказательства](../decomp/experiments/delphi-wide-bindings-20261121/README.md).

21 ноября 2026, локально. GLScene render state and resource lifecycle. Прирост 156 байт. [Доказательства](../decomp/experiments/glscene-osw-render-context-20261121/README.md).

21 ноября 2026, локально. GLScene native persistent collection and vector list serialization. Прирост 962 байт. [Доказательства](../decomp/experiments/glscene-osw-native-collections-20261121/README.md).

21 ноября 2026, локально. GLScene scene object lifecycle, bounds and archive accessors. Прирост 735 байт. [Доказательства](../decomp/experiments/glscene-osw-scene-lifecycle-20261121/README.md).

21 ноября 2026, локально. GLScene native scene object serialization and sphere geometry. Прирост 1 248 байт. [Доказательства](../decomp/experiments/glscene-osw-scene-objects-20261121/README.md).

21 ноября 2026, локально. GLScene texture dispatch, cube map switch and scene child methods. Прирост 937 байт. [Доказательства](../decomp/experiments/glscene-osw-texture-dispatch-20261121/README.md).

21 ноября 2026, локально. GLScene material library archive readers writers and collection helpers. Прирост 2 537 байт. [Доказательства](../decomp/experiments/glscene-osw-material-filers-20261121/README.md).

21 ноября 2026, локально. GLScene native coordinate layout, filer methods and inertia progress. Прирост 686 байт. [Доказательства](../decomp/experiments/glscene-osw-coordinate-layout-20261121/README.md).

21 ноября 2026, локально. GLScene behaviour and particle serialization and nested damping. Прирост 451 байт. [Доказательства](../decomp/experiments/glscene-osw-filers-20261121/README.md).

21 ноября 2026, локально. GLScene bitmap conversion, picture cache, and texture methods. Прирост 657 байт. [Доказательства](../decomp/experiments/glscene-osw-graphics-20261121/README.md).

21 ноября 2026, локально. Delphi System file records, memory manager and module callbacks. Прирост 821 байт. [Доказательства](../decomp/experiments/delphi-system-file-allocator-20261121/README.md).

21 ноября 2026, локально. Каденсор и FireFX, подписчики и виртуальные уведомления OSW. Прирост 444 байт. [Доказательства](../decomp/experiments/glscene-osw-cadencer-20261121/README.md).

21 ноября 2026, локально. Вспомогательные тела имён материалов и вложенного разбора путей OSW. Прирост 290 байт. [Доказательства](../decomp/experiments/glscene-osw-material-helpers-20261121/README.md).

21 ноября 2026, локально. Поля и уведомления материалов OSW, имя и список путей текстур. Прирост 918 байт. [Доказательства](../decomp/experiments/glscene-osw-material-entrypoints-20261121/README.md).

21 ноября 2026, локально. Чтение строк бинарным считывателем OSW и привязки таблиц UTF‑8. Прирост 410 байт. [Доказательства](../decomp/experiments/glscene-osw-filer-string-20261121/README.md).

21 ноября 2026, локально. Регистрация звуковых форматов, создание таблицы и поиск звуковой библиотеки OSW. Прирост 357 байт. [Доказательства](../decomp/experiments/glscene-osw-sound-registration-20261121/README.md).

21 ноября 2026, локально. Поля, динамические слоты и деструкторы классов GLScene и OSW. Прирост 1 087 байт. [Доказательства](../decomp/experiments/glscene-osw-method-layouts-20261121/README.md).

21 ноября 2026, локально. Исходные точки входа GLScene для поведения, частиц, текста и звуковых форматов. Прирост 337 байт. [Доказательства](../decomp/experiments/glscene-osw-named-entrypoints-20261121/README.md).

21 ноября 2026, локально. Типизированные обёртки диспетчера памяти и Variant в System. Прирост 80 байт. [Доказательства](../decomp/experiments/delphi-system-memory-and-variant-delegates-20261121/proof.json).

21 ноября 2026, локально. Диспетчеризация ошибок и типизированный вызов обработчика текстового вывода System. Прирост 201 байт. [Доказательства](../decomp/experiments/delphi-system-report-callbacks-20261121/proof.json).

21 ноября 2026, локально. Закрытие текстового файла, вывод диагностического сообщения и код завершения System. Прирост 199 байт. [Доказательства](../decomp/experiments/delphi-system-file-and-error-20261121/proof.json).

21 ноября 2026, локально. Операции аллокатора, потоковое состояние и глобальные данные System. Прирост 520 байт. [Доказательства](../decomp/experiments/delphi-system-allocator-state-20261121/proof.json).

21 ноября 2026, локально. Редактируемый System Delphi, преобразования и выделение памяти. Прирост 587 байт. [Доказательства](../decomp/experiments/delphi-system-editable-runtime-20261121/proof.json).

21 ноября 2026, локально. Чтение векторного списка и проверка нулевого вектора. Прирост 87 байт. [Доказательства](../decomp/experiments/delphi-vector-reader-and-null-predicate-20261121/proof.json).

21 ноября 2026, локально. Векторные списки GLScene и проверки Win32 Common Controls. Прирост 516 байт. [Доказательства](../decomp/experiments/delphi-vector-lists-and-win32-queries-20261121/proof.json).

21 ноября 2026, локально. Вложенный except в конструкторе потока Indy. Прирост 149 байт. [Доказательства](../decomp/experiments/delphi-indy-thread-constructor-catch-20261121/proof.json).

21 ноября 2026, локально. Чтение элементов списка, снятие оконного обработчика и поток приёма. Прирост 712 байт. [Доказательства](../decomp/experiments/delphi-list-stream-and-window-hooks-20261121/proof.json).

21 ноября 2026, локально. Горизонтальное размещение кнопок и форматирование эры Delphi. Прирост 902 байт. [Доказательства](../decomp/experiments/delphi-toolbar-wrap-and-locale-era-20261121/proof.json).

21 ноября 2026, локально. Разметка панели инструментов, конструктор исключения, Indy и CommCtrl. Прирост 387 байт. [Доказательства](../decomp/experiments/delphi-toolbar-rtl-and-control-abi-20261121/proof.json).

21 ноября 2026, локально. Закладки SynEdit и инициализация общих элементов Windows. Прирост 386 байт. [Доказательства](../decomp/experiments/delphi-bookmarks-and-rtl-20261121/proof.json).

21 ноября 2026, локально. Модальная форма VCL и четыре вложенных finally. Прирост 728 байт. [Доказательства](../decomp/experiments/delphi-forms-modal-frame-20261121/README.md).

21 ноября 2026, локально. Поиск, замена и вложенная проверка диапазона SynEdit. Прирост 1 455 байт. [Доказательства](../decomp/experiments/delphi-synedit-search-and-range-20261121/README.md).

21 ноября 2026, локально. Конструкторы SynEdit и управляемая рамка Indy SendTo. Прирост 403 байт. [Доказательства](../decomp/experiments/delphi-synedit-construction-and-indy-send-20261121/README.md).

21 ноября 2026, локально. Операции SysUtils с путями и две перегрузки ImageList.Draw. Прирост 189 байт. [Доказательства](../decomp/experiments/delphi-path-and-imagelist-overloads-20261121/README.md).

21 ноября 2026, локально. Сериализация ListView и полные обработчики уведомлений и оконных сообщений. Прирост 5 675 байт. [Доказательства](../decomp/experiments/delphi-vcl-list-and-window-dispatch-20261121/README.md).

21 ноября 2026, локально. Полное чтение DIB с условием по формату сжатия. Прирост 1 387 байт. [Доказательства](../decomp/experiments/delphi-bitmap-read-dib-compression-20261121/README.md).

21 ноября 2026, локально. Коллекция TWideStrings и восьмибайтная запись Delphi WSDL. Прирост 340 байт. [Доказательства](../decomp/experiments/delphi-wsdl-wide-string-record-20261121/README.md).

21 ноября 2026, локально. Вложенный обработчик настроек реестра SynEdit. Прирост 171 байт. [Доказательства](../decomp/experiments/delphi-synedit-registry-handler-20261121/README.md).

21 ноября 2026, локально. Стили ListBox, создание THintAction и инициализация Clipboard. Прирост 389 байт. [Доказательства](../decomp/experiments/delphi-listbox-hint-clipboard-20261121/README.md).

21 ноября 2026, локально. Чтение формы и ComboBox, запасной расчёт свободного места. Прирост 845 байт. [Доказательства](../decomp/experiments/delphi-vcl-guards-and-disk-space-20261121/README.md).

21 ноября 2026, локально. Крупные конструкторы VCL и FlipChildren. Прирост 2 026 байт. [Доказательства](../decomp/experiments/delphi-large-vcl-constructors-and-flip-20261121/README.md).

21 ноября 2026, локально. Вложенные процедуры Forms, колбэки SynEdit и минимум Int64. Прирост 755 байт. [Доказательства](../decomp/experiments/delphi-lexical-callbacks-and-longint64-20261121/README.md).

21 ноября 2026, локально. Управляемый жизненный цикл ComCtrls и TNT. Прирост 447 байт. [Доказательства](../decomp/experiments/delphi-vcl-and-tnt-managed-lifecycle-20261121/README.md).

21 ноября 2026, локально. Финализатор SysUtils и типизированная очистка RTL. Прирост 382 байт. [Доказательства](../decomp/experiments/delphi-sysutils-shutdown-20261121/README.md).

21 ноября 2026, локально. Конструкторы, изображения и клавиши SynEdit. Прирост 1 532 байт. [Доказательства](../decomp/experiments/delphi-synedit-stable-constructors-and-helpers-20261121/README.md).

21 ноября 2026, локально. Инициализация стека и глобальных данных Indy. Прирост 713 байт. [Доказательства](../decomp/experiments/delphi-indy-stack-global-lifecycle-20261121/README.md).

21 ноября 2026, локально. Конструкторы VCL и Indy. Прирост 1 505 байт. [Доказательства](../decomp/experiments/delphi-window-component-constructors-batch-20261121/README.md).

21 ноября 2026, локально. Winsock: загрузка, диспетчер и жизненный цикл. Прирост 530 байт. [Доказательства](../decomp/experiments/delphi-winsock-lifecycle-batch-20261121/README.md).

21 ноября 2026, локально. Вложенное тело DoClick в VCL Menus. Прирост 337 байт. [Доказательства](../decomp/experiments/delphi-menu-shortcut-nested-20261121/README.md).

21 ноября 2026, локально. Восстановить запуск SysUtils и проверку таблиц импорта. Прирост 113 байт. [Доказательства](../decomp/experiments/delphi-sysutils-bootstrap-20261121/README.md).

21 ноября 2026, локально. Восстановить guarded lifecycle Controls и WinHelpViewer. Прирост 457 байт. [Доказательства](../decomp/experiments/delphi-vcl-bootstrap-frames-20261121/README.md).

21 ноября 2026, локально. Восстановить VCL и Indy с типизированными косвенными вызовами. Прирост 476 байт. [Доказательства](../decomp/experiments/delphi-indirect-api-and-fetch-20261121/README.md).

21 ноября 2026, локально. Восстановить жизненный цикл Graphics, Menus и Themes по Delphi RTTI. Прирост 638 байт. [Доказательства](../decomp/experiments/delphi-unit-managed-storage-20261121/README.md).

21 ноября 2026, локально. Восстановить DragDone и сохранение ImageList. Прирост 991 байт. [Доказательства](../decomp/experiments/delphi-vcl-private-runtime-slots-20261121/README.md).

21 ноября 2026, локально. Восстановить узкую и широкую оконные обёртки Win32. Прирост 172 байт. [Доказательства](../decomp/experiments/delphi-win32-window-abi-20261121/README.md).

21 ноября 2026, локально. Восстановить пакет Delphi MultiMon и общий загрузчик Win32 API. Прирост 1 490 байт. [Доказательства](../decomp/experiments/delphi-monitor-dispatch-20261121/README.md).

21 ноября 2026, локально. Восстановить пакет VCL по нескольким графам исполнения. Прирост 2 358 байт. [Доказательства](../decomp/experiments/delphi-multi-unit-body-batch-20261121/README.md).

21 ноября 2026, локально. Восстановить Delphi-инициализаторы с таблицами импорта. Прирост 364 байт. [Доказательства](../decomp/experiments/delphi-unit-import-tables-20261121/README.md).

21 ноября 2026, локально. Восстановить поиск служб Indy по имени и порту. Прирост 483 байт. [Доказательства](../decomp/experiments/delphi-indy-service-lookups-20261121/README.md).

21 ноября 2026, локально. Явные секции инициализации и финализации модулей Delphi. Прирост 915 байт. [Доказательства](../decomp/experiments/delphi-unit-lifecycle-20261121/README.md).

21 ноября 2026, локально. Перегрузки Themes и обработчики прокрутки SynEdit. Прирост 3 014 байт. [Доказательства](../decomp/experiments/delphi-theme-overloads-and-scroll-20261121/README.md).

21 ноября 2026, локально. Хвосты обработчиков Delphi в JPEG, TNT и VCL. Прирост 3 084 байт. [Доказательства](../decomp/experiments/delphi-compiler-exception-tails-20261121/README.md).

21 ноября 2026, локально. Delphi CopyBitmap и смежные методы с ранним выходом через finally. Прирост 2 566 байт. [Доказательства](../decomp/experiments/delphi-early-finally-unwind-20261121/README.md).

21 ноября 2026, локально. Крупные таблицы переходов VCL в панели инструментов и оконных обработчиках. Прирост 4 225 байт. [Доказательства](../decomp/experiments/delphi-vcl-switch-dispatch-20261121/README.md).

21 ноября 2026, локально. Потоки, JPEG и инициализация битмапа Delphi. Прирост 1 744 байт. [Доказательства](../decomp/experiments/delphi-stream-jpeg-and-bitmap-20261121/README.md).

21 ноября 2026, локально. Оконные обработчики и тела с проверкой стека исключений Delphi. Прирост 2 379 байт. [Доказательства](../decomp/experiments/delphi-except-frame-stacks-20261121/README.md).

21 ноября 2026, локально. Обе ветви отрисовки меню Delphi с темами Windows. Прирост 4 688 байт. [Доказательства](../decomp/experiments/delphi-themed-menu-draw-20261121/README.md).

21 ноября 2026, локально. Файловые и оконные методы Delphi с общими привязками к данным. Прирост 5 291 байт. [Доказательства](../decomp/experiments/delphi-exception-data-bindings-20261121/README.md).

21 ноября 2026, локально. Стандартные обработчики Delphi с try/except. Прирост 5 204 байт. [Доказательства](../decomp/experiments/delphi-except-multiframe-20261121/README.md).

21 ноября 2026, локально. Вызовы из диспетчера SynEdit. Прирост 229 байт. [Доказательства](../decomp/experiments/delphi-editor-dispatcher-callees-20261121/proof.json).

21 ноября 2026, локально. Таблицы переходов и обработчики SynEdit. Прирост 14 414 байт. [Доказательства](../decomp/experiments/delphi-synedit-switch-tables-20261121/README.md).

21 ноября 2026, локально. Фокус окон, сочетания клавиш и позиционирование курсора VCL. Прирост 2 890 байт. [Доказательства](../decomp/experiments/delphi-vcl-form-and-lead-byte-20261121/README.md).

21 ноября 2026, локально. Всплывающие меню, сочетания клавиш и оглавление справки VCL. Прирост 2 044 байт. [Доказательства](../decomp/experiments/delphi-popup-window-and-help-20261121/README.md).

21 ноября 2026, локально. Менеджеры ресурсов Graphics, сетка и панели инструментов VCL. Прирост 2 456 байт. [Доказательства](../decomp/experiments/delphi-vcl-brushes-grid-and-toolbar-20261121/README.md).

21 ноября 2026, локально. Перетаскивание и выход из undo-блока SynEdit. Прирост 954 байт. [Доказательства](../decomp/experiments/delphi-synedit-drag-and-undo-20261121/README.md).

21 ноября 2026, локально. Поле редактора, градиенты и выделение слов SynEdit. Прирост 3 821 байт. [Доказательства](../decomp/experiments/delphi-synedit-gutter-and-word-selection-20261121/README.md).

21 ноября 2026, локально. Глифы кнопок и прозрачное копирование VCL. Прирост 2 153 байт. [Доказательства](../decomp/experiments/delphi-glyph-cache-and-mask-blit-20261121/README.md).

21 ноября 2026, локально. Отрисовка bitmap, оконные сообщения и завершение Delphi finally. Прирост 2 856 байт. [Доказательства](../decomp/experiments/delphi-vcl-drawing-and-window-finally-20261121/README.md).

21 ноября 2026, локально. Иконки VCL, шрифты SynEdit, настройки JPEG и строки Indy. Прирост 1 320 байт. [Доказательства](../decomp/experiments/delphi-icon-font-and-indy-initializers-20261121/README.md).

21 ноября 2026, локально. Табуляция, отступ и повтор команд SynEdit. Прирост 2 976 байт. [Доказательства](../decomp/experiments/delphi-synedit-tab-indent-redo-20261121/README.md).

21 ноября 2026, локально. Таблица перевода кодов ошибок сокетов Indy. Прирост 1 031 байт. [Доказательства](../decomp/experiments/delphi-indy-socket-error-cases-20261121/README.md).

21 ноября 2026, локально. Вставка текста и строк с обновлением меток SynEdit. Прирост 1 876 байт. [Доказательства](../decomp/experiments/delphi-synedit-insertion-closure-20261121/README.md).

21 ноября 2026, локально. Прокрутка и обновление меток SynEdit, списки сокетов Indy. Прирост 790 байт. [Доказательства](../decomp/experiments/delphi-editor-marks-and-socket-lists-20261121/README.md).

21 ноября 2026, локально. Методы меток SynEdit и широких списков TNT. Прирост 266 байт. [Доказательства](../decomp/experiments/delphi-editor-and-wide-collection-slots-20261121/README.md).

21 ноября 2026, локально. Восстановлены конструктор диалога, каретка SynEdit и IsNan для Single. Прирост 768 байт. [Доказательства](../decomp/experiments/delphi-construction-caret-and-float-20261121/README.md).

21 ноября 2026, локально. Восстановлены копирование широких строк TNT и файловый помощник Indy. Прирост 826 байт. [Доказательства](../decomp/experiments/delphi-wide-assign-and-file-20261121/README.md).

21 ноября 2026, локально. Восстановлены отрисовка строк, метки поля редактора и настройки подсветки SynEdit. Прирост 4 268 байт. [Доказательства](../decomp/experiments/delphi-synedit-render-and-registry-20261121/README.md).

21 ноября 2026, локально. Восстановлены конструктор редактора SynEdit, прокрутка и клавиатурные привязки. Прирост 1 606 байт. [Доказательства](../decomp/experiments/delphi-synedit-construction-and-input-20261121/README.md).

21 ноября 2026, локально. Восстановлены перегрузки Math, конструкторы реестра и операции TWideStrings. Прирост 788 байт. [Доказательства](../decomp/experiments/delphi-wide-strings-and-math-20261121/README.md).

21 ноября 2026, локально. Восстановлены инициализация окна ComboBoxEx и конструкторы WinHelp и AppEvnts. Прирост 946 байт. [Доказательства](../decomp/experiments/delphi-combo-and-event-lifetimes-20261121/README.md).

21 ноября 2026, локально. Восстановлены диалоговые формы, операции TCanvas и установка курсора. Прирост 3 166 байт. [Доказательства](../decomp/experiments/delphi-dialog-and-canvas-20261121/README.md).

21 ноября 2026, локально. Delphi ScktComp server thread constructor. Прирост 117 байт. [Доказательства](../decomp/experiments/delphi-variant-manager-and-stream-writer-20261121/proof.json).

21 ноября 2026, локально. Установлены case-графы окна, диалога и прокрутки Grids. Прирост 1 091 байт. [Доказательства](../decomp/experiments/delphi-window-dispatch-cases-20261121/proof.json).

21 ноября 2026, локально. Установлены Menus, Variants и виртуальные методы VCL по независимым слотам. Прирост 2 189 байт. [Доказательства](../decomp/experiments/delphi-menus-variants-and-visuals-20261121/proof.json).

21 ноября 2026, локально. Установлены сериализация стыковки, перечисление раскладок и конструкторы списков VCL и TNT. Прирост 1 232 байт. [Доказательства](../decomp/experiments/delphi-typed-stream-and-controls-20261121/proof.json).

21 ноября 2026, локально. Установлен пакет VCL, SynEdit и TNT с доказанными привязками классов и адресов. Прирост 3 802 байт. [Доказательства](../decomp/experiments/delphi-local-bindings-20261121/proof.json).

21 ноября 2026, локально. Установлены таблицы переходов Delphi VCL и следующая перегрузка GetPropInfo. Прирост 1 893 байт. [Доказательства](../decomp/experiments/delphi-dense-and-nested-20261121/proof.json).

21 ноября 2026, локально. Установлен пакет Delphi VCL и RTL для графики, окон, элементов управления и RTTI. Прирост 6 657 байт. [Доказательства](../decomp/experiments/delphi-local-batch-20261121/proof.json).

21 ноября 2026, локально. Восстановлены два конструктора Delphi Exception с форматированием. Прирост 275 байт. [Доказательства](../decomp/experiments/rtl-exception-formats-20261121/README.md).

21 ноября 2026, локально. Восстановлен поиск строкового ресурса Delphi через LoadStr. Прирост 115 байт. [Доказательства](../decomp/experiments/rtl-resource-lookup-20261121/README.md).

21 ноября 2026, локально. Восстановлена перегрузка StrFmt для переданного ANSI-буфера. Прирост 73 байт. [Доказательства](../decomp/experiments/rtl-strfmt-20261121/README.md).

21 ноября 2026, локально. Восстановлены кодирование и декодирование даты с проверенной таблицей MonthDays. Прирост 541 байт. [Доказательства](../decomp/experiments/rtl-date-tables-20261121/README.md).

21 ноября 2026, локально. Восстановлены указатель последнего символа, поиск разделителя и копирование ANSI-буфера. Прирост 186 байт. [Доказательства](../decomp/experiments/rtl-ansi-copy-delimiters-20261121/README.md).

21 ноября 2026, локально. Восстановлены широкая перегрузка Trim и три функции ANSI-буферов. Прирост 208 байт. [Доказательства](../decomp/experiments/rtl-string-buffers-20261121/README.md).

20 ноября 2026, локально. Установлен вложенный помощник относительных путей SysUtils. [Доказательство](../decomp/experiments/rtl-relative-path-20261121/README.md).

20 ноября 2026, локально. Пакетный прогон `RTLProbe123` подключил 10 тел файловых операций, потоков, коллекций и сериализации на 2 602 байта. [Доказательства](../decomp/experiments/rtl-probe123-batch-20261120/README.md).

20 ноября 2026, локально. Подключены пять конструкторов коллекций и событий Delphi 7 на 341 байт. [Доказательства](../decomp/experiments/rtl-container-event-constructors-20261120/README.md).

20 ноября 2026, локально. Подключены клавиатурная перегрузка Forms и две реализации расчёта оси Grids на 380 байт. [Доказательства](../decomp/experiments/vcl-stock-overloads-20261120/README.md).

20 ноября 2026, локально. Подключены полный файловый конструктор, присваивание коллекции и три обработчика исключений Delphi 7 на 651 байт. [Доказательства](../decomp/experiments/rtl-managed-file-and-collections-20261120/README.md).

20 ноября 2026, локально. Подключены файловые и списочная перегрузки Delphi 7 на 122 байта. [Доказательства](../decomp/experiments/rtl-file-and-list-overloads-20261120/README.md).

20 ноября 2026, локально. Подключены установка флага анимации и настройка свойств плоских полос прокрутки VCL. [Доказательства](../decomp/experiments/vcl-scroll-animation-20261120/README.md).

20 ноября 2026, локально. Подключены `TThread.GetPriority` и экземплярная перегрузка `TThread.Synchronize`. [Доказательства](../decomp/experiments/rtl-thread-methods-20261120/README.md).

20 ноября 2026, локально. Подключены пять конструкторов VCL для Graphics, Grids и ExtCtrls. [Доказательства](../decomp/experiments/vcl-component-constructors-20261120/README.md).

20 ноября 2026, локально. Подключены шесть конструкторов VCL для колонок, списков, комбинированного поля и файловых диалогов. [Доказательства](../decomp/experiments/vcl-constructors-20261120/README.md).

20 ноября 2026, локально. Подключены чтение и запись файловых потоков Classes и стандартные диалоги VCL. Восстановлены полные продолжения `finally` в `GetFormText` и `MessageDlgPosHelp`. [Доказательства](../decomp/experiments/delphi-file-dialog-20261120/README.md).

20 ноября 2026, локально. Подключён `TypInfo.GetEnumValue` с проверкой именованного вызова и двух элементов таблицы `BooleanIdents`. [Доказательства](../decomp/experiments/typinfo-enum-value-20261120/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 27 уникальных байтов. [library-glscene-lens-progress-20261121](../decomp/experiments/library-glscene-lens-progress-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 141 уникальных байтов. [library-glscene-texture-load-20261121](../decomp/experiments/library-glscene-texture-load-20261121/README.md), [library-glscene-scene-name-20261121](../decomp/experiments/library-glscene-scene-name-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 735 уникальных байтов. [library-synedit-paint-text-20261121](../decomp/experiments/library-synedit-paint-text-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 4 тел и 175 уникальных байтов. [library-glscene-coordinate-filers-20261121](../decomp/experiments/library-glscene-coordinate-filers-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 244 уникальных байтов. [library-glscene-inertia-filers-20261121](../decomp/experiments/library-glscene-inertia-filers-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 3 тел и 227 уникальных байтов. [library-glscene-lens-lifetimes-20261121](../decomp/experiments/library-glscene-lens-lifetimes-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 5 тел и 568 уникальных байтов. [library-vcl-combo-ex-constructor-20261121](../decomp/experiments/library-vcl-combo-ex-constructor-20261121/README.md), [library-glscene-lifetimes-20261121](../decomp/experiments/library-glscene-lifetimes-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 3 тел и 523 уникальных байтов. [library-indy-startup-20261121](../decomp/experiments/library-indy-startup-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 284 уникальных байтов. [library-vcl-menu-shortcut-20261121](../decomp/experiments/library-vcl-menu-shortcut-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 263 уникальных байтов. [library-vcl-imagelist-write-20261121](../decomp/experiments/library-vcl-imagelist-write-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 647 уникальных байтов. [library-vcl-bevel-paint-20261121](../decomp/experiments/library-vcl-bevel-paint-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 220 уникальных байтов. [library-glscene-vector-format-lookup-20261121](../decomp/experiments/library-glscene-vector-format-lookup-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 3 тел и 209 уникальных байтов. [library-glscene-vector-formats-20261121](../decomp/experiments/library-glscene-vector-formats-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 6 тел и 308 уникальных байтов. [library-glscene-persistent-destructors-20261121](../decomp/experiments/library-glscene-persistent-destructors-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 301 уникальных байтов. [library-regexpr-defaults-20261121](../decomp/experiments/library-regexpr-defaults-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 494 уникальных байтов. [library-synedit-redo-20261121](../decomp/experiments/library-synedit-redo-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 2248 уникальных байтов. [library-synedit-command-bulk-20261121](../decomp/experiments/library-synedit-command-bulk-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 3 тел и 362 уникальных байтов. [library-synedit-command-20261121](../decomp/experiments/library-synedit-command-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 2588 уникальных байтов. [library-synedit-gutter-paint-20261121](../decomp/experiments/library-synedit-gutter-paint-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 400 уникальных байтов. [library-synedit-mark-gutter-20261121](../decomp/experiments/library-synedit-mark-gutter-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 147 уникальных байтов. [library-glscene-vertex-lock-20261121](../decomp/experiments/library-glscene-vertex-lock-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 54 уникальных байтов. [library-glscene-shader-fire-surface-20261121](../decomp/experiments/library-glscene-shader-fire-surface-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 344 уникальных байтов. [library-glscene-texture-notification-20261121](../decomp/experiments/library-glscene-texture-notification-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 3 тел и 116 уникальных байтов. [library-glscene-renderpoint-events-20261121](../decomp/experiments/library-glscene-renderpoint-events-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 3 тел и 461 уникальных байтов. [library-glscene-renderpoint-arrays-20261121](../decomp/experiments/library-glscene-renderpoint-arrays-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 3 тел и 701 уникальных байтов. [library-glscene-lens-construction-20261121](../decomp/experiments/library-glscene-lens-construction-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 159 уникальных байтов. [library-glscene-quaternion-list-20261121](../decomp/experiments/library-glscene-quaternion-list-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 728 уникальных байтов. [library-vcl-drag-and-undock-20261121](../decomp/experiments/library-vcl-drag-and-undock-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 291 уникальных байтов. [library-glscene-picture-image-methods-20261121](../decomp/experiments/library-glscene-picture-image-methods-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 4 тел и 58 уникальных байтов. [library-glscene-picture-callbacks-20261121](../decomp/experiments/library-glscene-picture-callbacks-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 317 уникальных байтов. [library-glscene-texture-paths-20261121](../decomp/experiments/library-glscene-texture-paths-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 3 тел и 494 уникальных байтов. [library-glscene-collection-paths-20261121](../decomp/experiments/library-glscene-collection-paths-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 62 уникальных байтов. [library-typinfo-property-overloads-20261121](../decomp/experiments/library-typinfo-property-overloads-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 127 уникальных байтов. [library-registry-rtti-overloads-20261121](../decomp/experiments/library-registry-rtti-overloads-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 410 уникальных байтов. [library-glscene-binary-reader-20261121](../decomp/experiments/library-glscene-binary-reader-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 201 уникальных байтов. [library-indy-winsock-exception-20261121](../decomp/experiments/library-indy-winsock-exception-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 98 уникальных байтов. [library-glscene-texture-matrix-20261121](../decomp/experiments/library-glscene-texture-matrix-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 178 уникальных байтов. [library-glscene-texture-exitem-20261121](../decomp/experiments/library-glscene-texture-exitem-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 5 тел и 241 уникальных байтов. [library-glscene-cadencer-subscription-20261121](../decomp/experiments/library-glscene-cadencer-subscription-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 3 тел и 159 уникальных байтов. [library-glscene-image-constructors-20261121](../decomp/experiments/library-glscene-image-constructors-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 4 тел и 333 уникальных байтов. [library-glscene-shader-notify-20261121](../decomp/experiments/library-glscene-shader-notify-20261121/README.md), [library-glscene-fire-restart-20261121](../decomp/experiments/library-glscene-fire-restart-20261121/README.md), [library-glscene-behaviour-lifetime-20261121](../decomp/experiments/library-glscene-behaviour-lifetime-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 3 тел и 166 уникальных байтов. [library-glscene-silhouette-clear-20261121](../decomp/experiments/library-glscene-silhouette-clear-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 176 уникальных байтов. [library-glscene-behaviour-ctors-20261121](../decomp/experiments/library-glscene-behaviour-ctors-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 143 уникальных байтов. [library-glscene-persistent-lifetime-20261121](../decomp/experiments/library-glscene-persistent-lifetime-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 53 уникальных байтов. [library-sysutils-exit-callback-20261121](../decomp/experiments/library-sysutils-exit-callback-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 70 уникальных байтов. [library-sysutils-exit-chain-20261121](../decomp/experiments/library-sysutils-exit-chain-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 3 тел и 157 уникальных байтов. [library-delphi-wide-cleanup-20261121](../decomp/experiments/library-delphi-wide-cleanup-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 5 тел и 270 уникальных байтов. [library-delphi-web-actions-20261121](../decomp/experiments/library-delphi-web-actions-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 629 уникальных байтов. [library-tnt-wide-assign-20261121](../decomp/experiments/library-tnt-wide-assign-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 125 уникальных байтов. [library-gl-material-unique-name-20261121](../decomp/experiments/library-gl-material-unique-name-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 166 уникальных байтов. [library-frame-glscene-20261121](../decomp/experiments/library-frame-glscene-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 166 уникальных байтов. [library-glsound-library-access-20261121](../decomp/experiments/library-glsound-library-access-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 3 тел и 249 уникальных байтов. [library-wide-layout-collection-20261121](../decomp/experiments/library-wide-layout-collection-20261121/README.md), [library-wide-layout-sound-20261121](../decomp/experiments/library-wide-layout-sound-20261121/README.md), [library-wide-layout-cadencer-20261121](../decomp/experiments/library-wide-layout-cadencer-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 58 уникальных байтов. [library-wide-fast-effects-153-20261121](../decomp/experiments/library-wide-fast-effects-153-20261121/README.md), [library-wide-fast-sound-159-20261121](../decomp/experiments/library-wide-fast-sound-159-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 60 уникальных байтов. [library-synedit-notify-event-constructor-20261121](../decomp/experiments/library-synedit-notify-event-constructor-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 212 уникальных байтов. [library-mdi-lexical-helpers-20261121](../decomp/experiments/library-mdi-lexical-helpers-20261121/README.md), [library-synedit-highlighter-ctor-20261121](../decomp/experiments/library-synedit-highlighter-ctor-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 480 уникальных байтов. [library-mdi-client-window-20261121](../decomp/experiments/library-mdi-client-window-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 358 уникальных байтов. [library-incoming-prefix-official-vcl-142-20261121](../decomp/experiments/library-incoming-prefix-official-vcl-142-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 575 уникальных байтов. [library-synedit-caret-coordinate-20261121](../decomp/experiments/library-synedit-caret-coordinate-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 4 тел и 574 уникальных байтов. [library-multimon-display-20261121](../decomp/experiments/library-multimon-display-20261121/README.md), [library-prefix-owner-synedit-78-20261121](../decomp/experiments/library-prefix-owner-synedit-78-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 9 тел и 472 уникальных байтов. [library-prefix-owner-fast-lens-137-20261121](../decomp/experiments/library-prefix-owner-fast-lens-137-20261121/README.md), [library-prefix-owner-library-frame-vcl-fn-20261121-20261121](../decomp/experiments/library-prefix-owner-library-frame-vcl-fn-20261121-20261121/README.md), [library-prefix-owner-library-vmt-fast-behaviours-156-20261121-20261121](../decomp/experiments/library-prefix-owner-library-vmt-fast-behaviours-156-20261121-20261121/README.md), [library-prefix-owner-fast-script-98ae-20261121](../decomp/experiments/library-prefix-owner-fast-script-98ae-20261121/README.md), [library-prefix-owner-glscene-datafile-lifetime-20261120-20261121](../decomp/experiments/library-prefix-owner-glscene-datafile-lifetime-20261120-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 395 уникальных байтов. [library-record-copy-fast-vcl-109-20261121](../decomp/experiments/library-record-copy-fast-vcl-109-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 351 уникальных байтов. [library-record-copy-official-vcl-107-20261121](../decomp/experiments/library-record-copy-official-vcl-107-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 177 уникальных байтов. [library-wordwrap-interface-20261121](../decomp/experiments/library-wordwrap-interface-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 68 уникальных байтов. [library-caller-8a0804-20261121](../decomp/experiments/library-caller-8a0804-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 206 уникальных байтов. [library-multimon-init-20261121](../decomp/experiments/library-multimon-init-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 4 тел и 636 уникальных байтов. [library-frame-vcl-fn-20261121](../decomp/experiments/library-frame-vcl-fn-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 682 уникальных байтов. [library-frame-images-20261121](../decomp/experiments/library-frame-images-20261121/README.md), [library-frame-help-20261121](../decomp/experiments/library-frame-help-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 1465 уникальных байтов. [library-synedit-scroll-closure-20261121](../decomp/experiments/library-synedit-scroll-closure-20261121/README.md), [library-toolbar-handle-20261121](../decomp/experiments/library-toolbar-handle-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 3 тел и 2528 уникальных байтов. [library-combo-guid-20261121](../decomp/experiments/library-combo-guid-20261121/README.md), [library-palette-stretch-20261121](../decomp/experiments/library-palette-stretch-20261121/README.md), [library-form-taskbar-20261121](../decomp/experiments/library-form-taskbar-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 4 тел и 1411 уникальных байтов. [library-vcl-frame-profile-20261121](../decomp/experiments/library-vcl-frame-profile-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 3 тел и 832 уникальных байтов. [library-preview-math-20261121](../decomp/experiments/library-preview-math-20261121/README.md), [library-indy-exception-layout-20261121](../decomp/experiments/library-indy-exception-layout-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 9 тел и 3495 уникальных байтов. [library-dispatch-finally-fast-vcl-117-20261121](../decomp/experiments/library-dispatch-finally-fast-vcl-117-20261121/README.md), [library-dispatch-finally-official-vcl-107-20261121](../decomp/experiments/library-dispatch-finally-official-vcl-107-20261121/README.md), [library-dispatch-finally-official-vcl-121-20261121](../decomp/experiments/library-dispatch-finally-official-vcl-121-20261121/README.md), [library-rtl-ieee-20261121](../decomp/experiments/library-rtl-ieee-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 5 тел и 933 уникальных байтов. [library-witness-dispatch-case-synedit-78-20261121](../decomp/experiments/library-witness-dispatch-case-synedit-78-20261121/README.md), [library-witness-expanded-finally-official-vcl-107-20261121](../decomp/experiments/library-witness-expanded-finally-official-vcl-107-20261121/README.md), [library-witness-vmt-fast-script-98ac-20261121](../decomp/experiments/library-witness-vmt-fast-script-98ac-20261121/README.md), [library-witness-vmt-fast-tnt-112-20261121](../decomp/experiments/library-witness-vmt-fast-tnt-112-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 528 уникальных байтов. [library-vcl-style-owners-20261121](../decomp/experiments/library-vcl-style-owners-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 7 тел и 2612 уникальных байтов. [library-expanded-finally-fast-script-98ab-20261121](../decomp/experiments/library-expanded-finally-fast-script-98ab-20261121/README.md), [library-expanded-finally-fast-vcl-117-20261121](../decomp/experiments/library-expanded-finally-fast-vcl-117-20261121/README.md), [library-expanded-finally-fast-vcl-120-20261121](../decomp/experiments/library-expanded-finally-fast-vcl-120-20261121/README.md), [library-expanded-finally-official-vcl-107-20261121](../decomp/experiments/library-expanded-finally-official-vcl-107-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 1284 уникальных байтов. [library-dispatch-case-fast-vcl-120-20261121](../decomp/experiments/library-dispatch-case-fast-vcl-120-20261121/README.md), [library-dispatch-case-fast-script-98ab-20261121](../decomp/experiments/library-dispatch-case-fast-script-98ab-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 327 уникальных байтов. [library-dock-nested-20261121](../decomp/experiments/library-dock-nested-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 6 тел и 2128 уникальных байтов. [library-registry-dependencies-20261121](../decomp/experiments/library-registry-dependencies-20261121/README.md), [library-case-fast-vcl-109-20261121](../decomp/experiments/library-case-fast-vcl-109-20261121/README.md), [library-case-fast-vcl-120-20261121](../decomp/experiments/library-case-fast-vcl-120-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 7 тел и 540 уникальных байтов. [library-vmt-fast-behaviours-156-20261121](../decomp/experiments/library-vmt-fast-behaviours-156-20261121/README.md), [library-vmt-fast-script-98ae-20261121](../decomp/experiments/library-vmt-fast-script-98ae-20261121/README.md), [library-vmt-glscene-scene-svn-2004-06-30-GLObjects-20261121](../decomp/experiments/library-vmt-glscene-scene-svn-2004-06-30-GLObjects-20261121/README.md), [library-vmt-official-vcl-127-20261121](../decomp/experiments/library-vmt-official-vcl-127-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 23 тел и 3836 уникальных байтов. [library-vmt-fast-script-98ac-20261121](../decomp/experiments/library-vmt-fast-script-98ac-20261121/README.md), [library-vmt-fast-vcl-109-20261121](../decomp/experiments/library-vmt-fast-vcl-109-20261121/README.md), [library-vmt-fast-vcl-117-20261121](../decomp/experiments/library-vmt-fast-vcl-117-20261121/README.md), [library-vmt-fast-vcl-120-20261121](../decomp/experiments/library-vmt-fast-vcl-120-20261121/README.md), [library-vmt-official-vcl-107-20261121](../decomp/experiments/library-vmt-official-vcl-107-20261121/README.md), [library-vmt-official-vcl-121-20261121](../decomp/experiments/library-vmt-official-vcl-121-20261121/README.md), [library-vmt-synedit-78-20261121](../decomp/experiments/library-vmt-synedit-78-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 5 тел и 926 уникальных байтов. [library-retained-vcl-20261121](../decomp/experiments/library-retained-vcl-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 66 уникальных байтов. [library-bounded-fast-script-98ae-20261121](../decomp/experiments/library-bounded-fast-script-98ae-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 1409 уникальных байтов. [library-dialog-tables-20261121](../decomp/experiments/library-dialog-tables-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 1 тел и 793 уникальных байтов. [library-stock-vcl-20261121](../decomp/experiments/library-stock-vcl-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 9 тел и 462 уникальных байтов. [library-stock-rtl-20261121](../decomp/experiments/library-stock-rtl-20261121/README.md).

21 ноября 2026. Приняты партии Pascal, 2 тел и 115 уникальных байтов. [library-dispatch-fast-script-98ac-20261121](../decomp/experiments/library-dispatch-fast-script-98ac-20261121/README.md), [library-dispatch-regex-62-20261121](../decomp/experiments/library-dispatch-regex-62-20261121/README.md).

21 ноября 2026. Р”РѕР±Р°РІР»РµРЅ РїСЂРѕРІРµСЂРµРЅРЅС‹Р№ РїР°РєРµС‚ Delphi 7 СЃ С‚РѕС‡РЅС‹РјРё РіСЂР°РЅРёС†Р°РјРё РёСЃС…РѕРґРЅС‹С… С‚РµР» Рё РґРѕРєР°Р·Р°РЅРЅС‹РјРё РїСЂРёРІСЏР·РєР°РјРё. [Доказательства](../decomp/experiments/library-tnt-event-owners-20261121/README.md).

21 ноября 2026. Р”РѕР±Р°РІР»РµРЅ РїСЂРѕРІРµСЂРµРЅРЅС‹Р№ РїР°РєРµС‚ Delphi 7 СЃ С‚РѕС‡РЅС‹РјРё РіСЂР°РЅРёС†Р°РјРё РёСЃС…РѕРґРЅС‹С… С‚РµР» Рё РґРѕРєР°Р·Р°РЅРЅС‹РјРё РїСЂРёРІСЏР·РєР°РјРё. [Доказательства](../decomp/experiments/library-menu-hotkeys-20261121/README.md).

21 ноября 2026. Р”РѕР±Р°РІР»РµРЅ РїСЂРѕРІРµСЂРµРЅРЅС‹Р№ РїР°РєРµС‚ Delphi 7 СЃ С‚РѕС‡РЅС‹РјРё РіСЂР°РЅРёС†Р°РјРё РёСЃС…РѕРґРЅС‹С… С‚РµР» Рё РґРѕРєР°Р·Р°РЅРЅС‹РјРё РїСЂРёРІСЏР·РєР°РјРё. [Доказательства](../decomp/experiments/library-indy-strings-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-vcl-mask-keys-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-synedit-retained-image-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-vcl-menu-pending-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-fenced-fast-vcl-120-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-fenced-fast-tnt-112-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-vcl-storage-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-glscene-2003-layout-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-glscene-effects-layout-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-fenced-fast-vcl-117-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-vcl-loadres-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-vcl-literal-donors-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-fenced-network-indy-20261115-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-fenced-synedit78-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-fenced-fast-vcl-129-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-fenced-vcl142-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-vcl-boundaries-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-vcl-managed-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-glscene-mesh-20261121/README.md).

21 ноября 2026. Добавлен проверенный пакет Delphi 7 с точными границами исходных тел и доказанными привязками. [Доказательства](../decomp/experiments/bulk-vcl142-20261121/README.md).

21 ноября 2026. Принят GLScene SetElevation с проверкой RTTI, ограничения угла и уведомления коллекции. [Доказательства](../decomp/experiments/glscene-corona-elevation-20261121/README.md).

21 ноября 2026. Приняты BeforeDestruction и AfterConstruction с проверкой VMT и хранения DragSave. [Доказательства](../decomp/experiments/vcl-drag-object-hooks-20261121/README.md).

21 ноября 2026. Добавлено Pascal-тело GetScrollHint с проверенными ссылками на Forms.Application и класс подсказки. [Доказательства](../decomp/experiments/synedit-scroll-hint-20261121/README.md).

21 ноября 2026. Добавлен полный Pascal-помощник Graphics.DoWrite с доказанным владельцем кадра. [Доказательства](../decomp/experiments/vcl-graphic-stream-filter-20261121/README.md).

21 ноября 2026. Добавлены два Pascal-тела пользовательских типов Variant с проверкой таблицы и VMT. [Доказательства](../decomp/experiments/variants-custom-type-20261121/README.md).

21 ноября 2026. Добавлены два Pascal-тела обработки ошибок Variants с проверенными классами исключений. [Доказательства](../decomp/experiments/variants-error-paths-20261121/README.md).

21 ноября 2026. Добавлены два виртуальных Pascal-тела формата звуковой выборки GLScene. [Доказательства](../decomp/experiments/glscene-sound-sampling-20261121/README.md).

21 ноября 2026. Добавлено Pascal-тело GetAttribLocation со сверкой опубликованного ABI драйвера. [Доказательства](../decomp/experiments/opengl-shader-attribute-20261121/README.md).

21 ноября 2026. Добавлены три Pascal-тела привязки текстурных координат и проверки слотов OpenGL. [Доказательства](../decomp/experiments/opengl-texcoord-modes-20261121/README.md).

21 ноября 2026. Добавлено Pascal-тело CreateBitmapFromInternalList с проверенным владельцем кэша. [Доказательства](../decomp/experiments/synedit-internal-bitmap-20261121/README.md).

21 ноября 2026. Добавлено Pascal-тело сохранения атрибутов подсветки с проверенными нативными строками. [Доказательства](../decomp/experiments/synedit-attribute-registry-20261121/README.md).

21 ноября 2026. Добавлено Pascal-тело ExecuteMouseDown с проверенным снятием флага повторного входа. [Доказательства](../decomp/experiments/synedit-mousedown-20261121/README.md).

21 ноября 2026. Добавлено проверенное тело ConvertTabs1Ex со сверкой ранее принятого сканера табуляции. [Доказательства](../decomp/experiments/synedit-width-one-tabs-20261121/README.md).

21 ноября 2026. Добавлено проверенное тело Classes.InitComponent и доказательство владельца вложенного вызова. [Доказательства](../decomp/experiments/vcl-inherited-component-init-20261121/README.md).

21 ноября 2026. Добавлено проверенное Pascal-тело TCustomImageList.DoDraw с двумя ветвями рисования. [Доказательства](../decomp/experiments/vcl-imagelist-draw-20261121/README.md).

21 ноября 2026. Добавлено Pascal-тело регистрации подсветки с подтверждённым нативным владельцем списка. [Доказательства](../decomp/experiments/synedit-highlighter-registration-20261121/README.md).

21 ноября 2026. Добавлено Pascal-тело копирования блока стены с проверенным виртуальным вызовом коллекции. [Доказательства](../decomp/experiments/castle-wall-block-assign-20261121/README.md).

21 ноября 2026. Добавлено точное Pascal-тело GetRowLength с проверенным нативным ресурсом. [Доказательства](../decomp/experiments/synedit-wordwrap-length-20261121/README.md).

21 ноября 2026. Добавлены проверенные тела удаления выделения и снятия отступа по Shift+Tab. [Доказательства](../decomp/experiments/synedit-shift-tab-and-delete-20261121/README.md).

21 ноября 2026. Добавлены три проверенных Pascal-тела обновления переноса строк SynEdit. [Доказательства](../decomp/experiments/synedit-wordwrap-updates-20261121/README.md).

21 ноября 2026. Добавлены четыре Pascal-тела чтения настроек и текста примера SynEdit с нативными строковыми литералами. [Доказательства](../decomp/experiments/synedit-native-registry-20261121/README.md).

21 ноября 2026. Восстановлены конструктор, выбор атрибутов и загрузка настроек подсветчика Pascal. [Доказательства](../decomp/experiments/synedit-highlighter-construction-20261121/README.md).

21 ноября 2026. Восстановлены операции ввода-вывода буфера SynEdit. [Доказательства](../decomp/experiments/synedit-buffer-io-20261121/README.md).

20 ноября 2026, локально. Восемь методов редактора скриптов подключены из сохранённого SynEdit 2.0.3 после повторной проверки на DLL и MAP штатного сборщика. [Доказательства](../decomp/experiments/synedit79-restored-20261120/README.md).

20 ноября 2026, локально. В смешанную сборку подключены девять методов XSound, включая разрешение библиотек и sample, поиск emitter и управление воспроизведением. [Доказательства](../decomp/experiments/xsound-controls-20261120/README.md).

20 ноября 2026, локально. Три метода библиотеки и имени звука XSound подключены к смешанной сборке. [Доказательства](../decomp/experiments/xsound-library-20261120/README.md).

20 ноября 2026, локально. Семь методов состояния звукового emitter подключены через заимствованные представления и подтверждённые границы. [Доказательства](../decomp/experiments/xsound-state-20261120/README.md).

20 ноября 2026, локально. Одиннадцать setters звукового объёма связаны с ранее принятыми методами источника и сферы. [Доказательства](../decomp/experiments/xsound-set-20261120/README.md).

20 ноября 2026, локально. Девять getter параметров звукового источника подключены через доказанную границу; сохранено native-чтение соседнего поля одним getter. [Доказательства](../decomp/experiments/xsound-more-20261120/README.md).

20 ноября 2026, локально. Три getter звукового объёма подключены через заимствованные представления; RTTI, native extent и Delphi ABI проверены. [Доказательства](../decomp/experiments/xsound-view-20261120/README.md).

20 ноября 2026, локально. Конструктор `TScreen.Create` установлен из исходника Delphi с проверкой конструктора, владения и привязок обработчиков. [Доказательства](../decomp/experiments/vcl-screen-constructor-20261120/README.md).

20 ноября 2026, локально. Воспроизведены 206 тел буфера, поиска и Pascal-подсветки SynEdit, таблицы переходов и шесть процедур инициализации и финализации. Вариант SynEdit 2.0.6 со строками и именами RTTI из EXE закрыл расхождения. Подстановка 16 789 байт в изолированную копию дала точный эталонный файл. [Доказательства](../decomp/experiments/synedit-module-20261120/README.md).

20 ноября 2026, локально. Воспроизведены все 43 объекта IJG JPEG 6b из C-исходников Delphi 7. Подстановка 75 088 байт дала точную копию EXE. Проверены кодирование, декодирование и наблюдаемая правка качества. [Доказательства](../decomp/experiments/jpeg-6b/README.md).

20 ноября 2026, локально. BCC32 5.0 с `-O2` и отдельным запуском на каждый C-файл воспроизвёл все девять объектов zlib. Независимая линковка и подстановка из исходников восстановили 36 820 байт в копии EXE. Проверены Delphi-потоки и правка уровня сжатия. [Доказательства](../decomp/experiments/zlib-104/README.md#точная-сборка-c-ядра-и-локальная-подстановка-в-exe).

20 ноября 2026, локально. Разница в `huft_build` сведена к распределению одного стекового слота и проверенному смещению вызова. Для `tr_static_init` проверены обе цели вызовов и их тела. [Отчёт](../decomp/experiments/zlib-104/README.md#стек-huft_build-и-цели-вызовов-tr_static_init).

20 ноября 2026, локально. `-Ov` на тех же C-исходниках воспроизвёл пять стековых указателей и 20 дополнительных байт `inflate_trees_fixed`. Тело совпало с Indy после сверки адресов `falloc` и `huft_build`. [Отчёт](../decomp/experiments/zlib-104/README.md#стек-inflate_trees_fixed-и-флаг--ov).

20 ноября 2026, локально. Девять объектов C-ядра zlib 1.0.4 собраны на BCC32 и сверены с Indy. `adler32` и `inffast` совпали за пределами OMF-комментариев. В остальных модулях остался 21 интервал кода с расхождениями. [Отчёт](../decomp/experiments/zlib-104/README.md#сверка-девяти-объектов-ядра-с-indy).

20 ноября 2026, локально. Адаптированные `deflateInit2_` и `inflateInit2_` на BCC32 с `-a1 -OS` совпали с Indy после сверки целей адресных полей. [Отчёт](../decomp/experiments/zlib-104/README.md#сверка-deflateinit2_-и-inflateinit2_-до-линковки).

20 ноября 2026, локально. `deflateInit_` из публичного релиза zlib 1.0.4 сопоставлен с объектом Indy до линковки. BCC32 дал более близкий код, но точного совпадения среди четырёх проверенных профилей нет. [Отчёт](../decomp/experiments/zlib-104/README.md#сверка-deflateinit_-до-линковки).

20 ноября 2026, локально. Происхождение ядра zlib 1.0.4 привязано к Borland C++ 5.0 через девять объектов Indy. C-сборка этой версией компилятора совпала для `adler32` и четырёх таблиц. [Отчёт](../decomp/experiments/zlib-104/README.md#происхождение-объектов-borland).

20 ноября 2026, локально. Для zlib 1.0.4 подключены 16 потоковых обёрток Delphi 7 на 1 444 байта. Отдельная сборка C-ядра прошла автономные тесты. `adler32` и четыре таблицы совпали с EXE, исходный слой ядра пока не установлен. [Проверки](../decomp/experiments/zlib-104/README.md).

20 ноября 2026. SynEdit published Pascal compatibility version setter [Доказательства](../decomp/experiments/synedit-pascal-version-property-20261120/README.md).

20 ноября 2026. 3DS importer and owned record list destruction [Доказательства](../decomp/experiments/file3ds-owned-destructors-20261120/README.md).

20 ноября 2026. SynEdit editor event bindings and callbacks [Доказательства](../decomp/experiments/synedit-buffer-and-editor-callbacks-20261120/README.md).

20 ноября 2026. SynEdit Pascal token, comment and delimiter dispatch [Доказательства](../decomp/experiments/synedit-pascal-token-dispatch-20261120/README.md).

20 ноября 2026. SynEdit Pascal highlighter keyword dispatch and immutable strings [Доказательства](../decomp/experiments/synedit-pascal-keyword-dispatch-20261120/README.md).

20 ноября 2026. TNT caption and hint dispatch [Доказательства](../decomp/experiments/tnt-action-property-setters-20261120/README.md).

20 ноября 2026. Stock RTL resource reader, writer context and cached locale [Доказательства](../decomp/experiments/delphi-stock-rtl-resources-20261120/README.md).

20 ноября 2026. Delphi clipboard text setter [Доказательства](../decomp/experiments/delphi-stock-clipboard-text-20261120/README.md).

20 ноября 2026. Delphi menu merge Pascal parent [Доказательства](../decomp/experiments/delphi-stock-menu-merge-20261120/README.md).

20 ноября 2026. Delphi class registry and ancestor traversal [Доказательства](../decomp/experiments/delphi-stock-class-registration-20261120/README.md).

20 ноября 2026. VCL drag window traversal [Доказательства](../decomp/experiments/delphi-stock-vcl-drag-window-20261120/README.md).

20 ноября 2026. Stock VCL controls, registry and FlatSB [Доказательства](../decomp/experiments/delphi-stock-vcl-dialogs-20261120/README.md).

20 ноября 2026. SynEdit font setup and lexical registry branches [Доказательства](../decomp/experiments/synedit-font-selection-and-highlighter-registry-20261120/README.md).

20 ноября 2026. Stock Delphi Classes and Math [Доказательства](../decomp/experiments/delphi-stock-rtl-properties-20261120/README.md).

20 ноября 2026. Скомпилированы и подключены исходные модули Delphi для контейнеров, панелей, реестра, буфера обмена и синхронизации [Доказательства](../decomp/experiments/delphi-stock-support-units-20261120/README.md).

20 ноября 2026. Восстановлены методы WinHelp и Memo с проверенными ABI нативных помощников, очистка растров и ярлыки методов VCL [Доказательства](../decomp/experiments/vcl-help-memo-and-resource-cleanup-20261120/README.md).

20 ноября 2026. Восстановлены 13 методов мыши, координат, отрисовки и освобождения графических ресурсов SynEdit [Доказательства](../decomp/experiments/synedit-mouse-and-renderer-cleanup-20261120/README.md).

20 ноября 2026. Восстановлены выделение и освобождение оконных экземпляров, создание служебного окна и форматирование имени перечисления [Доказательства](../decomp/experiments/classes-window-instance-lifetime-20261120/README.md).

20 ноября 2026. Восстановлены два виртуальных метода файлов GLScene, включая типизированный набор возможностей [Доказательства](../decomp/experiments/glscene-datafile-lifetime-20261120/README.md).

20 ноября 2026. Восстановлено вложенное тело удаления выделения SynEdit с полной проверкой режима, флагов и очистки [Доказательства](../decomp/experiments/synedit-selection-deletion-20261120/README.md).

20 ноября 2026. Восстановлены выгрузка и уничтожение справочных обработчиков, обработчик панели и разбор локальных разделителей [Доказательства](../decomp/experiments/vcl-help-list-and-mask-20261120/README.md).

20 ноября 2026. Восстановлены построение силуэта, получение числа рёбер и присваивание списка байтов GLScene [Доказательства](../decomp/experiments/glscene-silhouette-and-byte-list-20261120/README.md).

20 ноября 2026. Восстановлены деструкторы шрифта, пера и кисти по VMT и проверенным инициализаторам кэшей Graphics [Доказательства](../decomp/experiments/vcl-graphics-resource-destruction-20261120/README.md).

20 ноября 2026. Восстановлены методы отрисовки и измерения шрифтов, наборы символов подсветки и настройки поиска SynEdit [Доказательства](../decomp/experiments/synedit-font-and-highlighter-data-20261120/README.md).

20 ноября 2026. Восстановлены пять методов присваивания списков, запись строки и освобождение вспомогательного таймера GLScene [Доказательства](../decomp/experiments/glscene-vector-list-assignment-20261120/README.md).

20 ноября 2026. Восстановлены шесть виртуальных методов SynEdit и четыре строковых сканера с проверенными MBCS-зависимостями [Доказательства](../decomp/experiments/synedit-word-motion-and-paint-20261120/README.md).

20 ноября 2026. Восстановлены четыре виртуальных метода Indy после сверки владельцев по VMT и таблице функций Winsock [Доказательства](../decomp/experiments/indy-virtual-socket-options-and-errors-20261120/README.md).

20 ноября 2026. Восстановлены методы жизненного цикла и присваивания JPEG, обратный вызов прогресса и проверка ширины [Доказательства](../decomp/experiments/jpeg-ownership-and-image-size-20261120/README.md).

20 ноября 2026. Подключены виртуальные методы отрисовки текста, событий и освобождения ресурсов SynEdit по проверенным VMT [Доказательства](../decomp/experiments/synedit-virtual-drawers-and-events-20261120/README.md).

20 ноября 2026. Восстановлены перегрузка Supports для объектов, поиск владельца дизайнера и пропуск компонента при чтении [Доказательства](../decomp/experiments/classes-rtti-and-component-reader-helpers-20261120/README.md).

20 ноября 2026. Восстановлены обёртки Winsock, владельцы UDP и методы жизненного цикла потоков Indy [Доказательства](../decomp/experiments/indy-stack-and-udp-lifecycle-20261120/README.md).

20 ноября 2026. Подключены два строковых примитива выделения и обёртка видимости каретки SynEdit с точной проверкой [Доказательства](../decomp/experiments/synedit-selection-primitives-20261120/README.md).

20 ноября 2026. Восстановлены полные тела вставки, вырезания и установки выделения SynEdit с проверкой всех веток очистки [Доказательства](../decomp/experiments/synedit-clipboard-and-selection-20261120/README.md).

20 ноября 2026. Подключены SynEdit чтение и запись клавиш и основная процедура Undo. [Доказательства](../decomp/experiments/synedit-keystroke-streams-and-undo-20261120/README.md).

20 ноября 2026. Подключены SynEdit обработчики и вспомогательные тела, установленные по доказанным вызовам. [Доказательства](../decomp/experiments/synedit-dispatch-and-editor-helpers-20261120/README.md).

20 ноября 2026. Подключены SynEdit команды редактирования и регистрация свойств клавиш. [Доказательства](../decomp/experiments/synedit-edit-actions-and-key-filer-20261120/README.md).

20 ноября 2026. Подключены SynEdit обработчики ввода, движения курсора и имени клавиши. [Доказательства](../decomp/experiments/synedit-keyboard-and-drag-events-20261120/README.md).

20 ноября 2026. Подключены SynEdit методы управления строками, подсветкой и оконным состоянием. [Доказательства](../decomp/experiments/synedit-buffer-and-highlighter-lifecycle-20261120/README.md).

20 ноября 2026. Подключены Delphi VCL методы потоков и событий списков изображений. [Доказательства](../decomp/experiments/imagelist-assignment-and-streaming-20261120/README.md).

20 ноября 2026. Подключены Delphi ScktComp процедуры поиска адресов и передачи ошибок. [Доказательства](../decomp/experiments/scktcomp-lookup-and-error-routing-20261120/README.md).

20 ноября 2026. Подключены Delphi ScktComp обработчики событий, активации и завершения работы компонентов. [Доказательства](../decomp/experiments/scktcomp-activation-and-events-20261120/README.md).

20 ноября 2026. Подключены Delphi Classes процедуры синхронизации и поиска компонентов. [Доказательства](../decomp/experiments/classes-threads-and-global-components-20261120/README.md).

20 ноября 2026. Подключены Delphi Classes процедуры RTTI, чтения компонентов и обработки ошибок. [Доказательства](../decomp/experiments/classes-property-and-reader-20261120/README.md).

20 ноября 2026. Подключены Delphi Classes операции строковых списков и сериализации. [Доказательства](../decomp/experiments/classes-string-list-and-filer-20261120/README.md).

20 ноября 2026. Подключены Delphi Classes методы потоков, сериализации и управления временем жизни. [Доказательства](../decomp/experiments/classes-streams-readers-and-lifetime-20261120/README.md).

20 ноября 2026. Подключены конструкторы исключений Delphi SysUtils с проверкой таблиц ошибок и ресурсов. [Доказательства](../decomp/experiments/sysutils-exception-resource-maps-20261120/README.md).

20 ноября 2026. Подключены Delphi-процедуры преобразования Boolean и отображения исключений. [Доказательства](../decomp/experiments/sysutils-bool-and-exception-display-20261120/README.md).

20 ноября 2026. Подключены обработчики исключений и динамические процедуры Delphi SysUtils. [Доказательства](../decomp/experiments/sysutils-exception-and-runtime-slots-20261120/README.md).

20 ноября 2026. Подключены Delphi-процедуры инициализации локали SysUtils и обработки календарных эр. [Доказательства](../decomp/experiments/sysutils-locale-settings-20261120/README.md).

20 ноября 2026. Подключены SysUtils-пути синхронизации, исключений, открытия файлов и форматирования даты. [Доказательства](../decomp/experiments/sysutils-sync-file-and-format-20261120/README.md).

20 ноября 2026. Подключены числовые преобразования Variant Any, приведение и глубокое копирование Delphi. [Доказательства](../decomp/experiments/variants-any-numeric-and-copy-20261120/README.md).

20 ноября 2026. Подключены преобразования Variant через OleAut32, обработка Any и поиск пользовательских типов. [Доказательства](../decomp/experiments/variants-typed-conversion-paths-20261120/README.md).

20 ноября 2026. Преобразование строковых Variant Delphi [Доказательства](../decomp/experiments/variants-stock-string-conversions-20261120/README.md).

20 ноября 2026. Инициализация и финализация модуля ComObj [Доказательства](../decomp/experiments/comobj-unit-lifecycle-20261120/README.md).

20 ноября 2026. Диспетчеризация OLE Automation Delphi [Доказательства](../decomp/experiments/comobj-automation-dispatch-20261120/README.md).

20 ноября 2026. Инициализация COM для потока Delphi [Доказательства](../decomp/experiments/comobj-thread-initialization-20261120/README.md).

20 ноября 2026. Загрузка Ole32 и конструкторы исключений Delphi [Доказательства](../decomp/experiments/comobj-loader-and-exceptions-20261120/README.md).

20 ноября 2026. Удалённая активация COM Delphi [Доказательства](../decomp/experiments/comobj-remote-activation-20261120/README.md).

20 ноября 2026. Ошибки COM и преобразование ProgID Delphi [Доказательства](../decomp/experiments/comobj-hresult-and-progid-20261120/README.md).

20 ноября 2026. Создание COM-объекта и преобразование идентификаторов Delphi [Доказательства](../decomp/experiments/comobj-activation-and-id-20261120/README.md).

20 ноября 2026. Сообщения Unicode и передача действий TNT [Доказательства](../decomp/experiments/tnt-control-and-action-wrappers-20261120/README.md).

20 ноября 2026. Состояние кнопок и ориентация ползунка VCL [Доказательства](../decomp/experiments/vcl-button-and-trackbar-state-20261120/README.md).

20 ноября 2026. Интерфейс событий и выбор OLE-сервера VCL [Доказательства](../decomp/experiments/vcl-ole-interface-and-server-20261120/README.md).

20 ноября 2026. Всплывающие меню и клавиши доступа VCL [Доказательства](../decomp/experiments/vcl-popup-menu-and-hotkeys-20261120/README.md).

20 ноября 2026. Сохранение разреженной таблицы и освобождение TStringGrid [Доказательства](../decomp/experiments/vcl-grid-storage-and-destruction-20261120/README.md).

20 ноября 2026. Условия сохранения свойств VCL [Доказательства](../decomp/experiments/vcl-property-storage-selectors-20261120/README.md).

20 ноября 2026. Перечисление окон и завершение WinHelp Viewer [Доказательства](../decomp/experiments/vcl-winhelp-window-enumeration-20261120/README.md).

20 ноября 2026. Оконные обработчики VCL Forms [Доказательства](../decomp/experiments/vcl-form-window-callbacks-20261120/README.md).

20 ноября 2026. Подключены стили ползунка и индикатора, выбор классов действий и шаблон диалога VCL. [Доказательства](../decomp/experiments/vcl-common-controls-styles-and-links-20261120/README.md).

20 ноября 2026. Подключён InitControls с нативным префиксом Unicor, регистрацией сообщений и привязками к общим объектам. [Доказательства](../decomp/experiments/vcl-unicor-controls-init-20261120/README.md).

20 ноября 2026. Подключены запись размеров, элементы сетки и преобразование имён цветов, шрифта и курсоров. [Доказательства](../decomp/experiments/vcl-property-writes-and-identifiers-20261120/README.md).

20 ноября 2026. Подключены фильтры форматов, загрузка изображения и обработчики штатных дескрипторов Graphics. [Доказательства](../decomp/experiments/vcl-graphics-formats-and-stock-20261120/README.md).

20 ноября 2026. Подключены взаимосвязанные участки отрисовки, хранения свойств, уведомлений и освобождения VCL. [Доказательства](../decomp/experiments/vcl-control-render-and-cleanup-20261120/README.md).

20 ноября 2026. Подключены перечисление вложенных ключей и освобождение TRegistry. [Доказательства](../decomp/experiments/vcl-registry-key-enumeration-20261120/README.md).

20 ноября 2026. Подключены перетаскивание, порядок окон, курсоры и освобождение объектов VCL. [Доказательства](../decomp/experiments/vcl-drag-object-lifetime-20261120/README.md).

20 ноября 2026. Подключены оконные стили, прозрачность, маршрутизация и удаление строки TMemo. [Доказательства](../decomp/experiments/vcl-standard-control-styles-20261120/README.md).

20 ноября 2026. Подключены метрики экрана, шрифты и регистрация модулей в TScreen. [Доказательства](../decomp/experiments/vcl-screen-metrics-lifetime-20261120/README.md).

20 ноября 2026. Подключены стили окна, callbacks списков изображений и связь действий панели VCL. [Доказательства](../decomp/experiments/vcl-toolbar-window-20261120/README.md).

20 ноября 2026. Подключены Unicode-диспетчеризация и подписи присоединённых окон TTntPageControl. [Доказательства](../decomp/experiments/tnt-page-control-docking-20261120/README.md).

20 ноября 2026. Подключены настройка диалогов выбора файла, поиск, callback и освобождение диалогов VCL. [Доказательства](../decomp/experiments/vcl-file-find-dialogs-20261120/README.md).

20 ноября 2026. Подключены диспетчеризация вызова COM, методы интерфейсов и освобождение TOleServer. [Доказательства](../decomp/experiments/vcl-ole-event-dispatch-20261120/README.md).

20 ноября 2026. Подключены создание окна TListView, освобождение и вспомогательные преобразования VCL. [Доказательства](../decomp/experiments/vcl-list-view-window-20261120/README.md).

20 ноября 2026. Подключены освобождение TApplication, обработка исключений и связанные методы VCL. [Доказательства](../decomp/experiments/vcl-application-lifecycle-20261120/README.md).

20 ноября 2026. Подключены освобождение, свойства сохранения форм и расчёт размера полосы прокрутки. [Доказательства](../decomp/experiments/vcl-form-lifecycle-persistence-20261120/README.md).

20 ноября 2026. Подключены перенос изображений VCL через буфер обмена и освобождение объекта TClipboard. [Доказательства](../decomp/experiments/vcl-clipboard-graphics-20261120/README.md).

20 ноября 2026. Подключены освобождение графических ресурсов, потоки TPicture и размеры метафайлов VCL. [Доказательства](../decomp/experiments/vcl-graphics-image-lifetime-20261120/README.md).

20 ноября 2026. Подключены отрисовка, измерение, вставка и освобождение пунктов меню VCL. [Доказательства](../decomp/experiments/vcl-menu-item-rendering-20261120/README.md).

20 ноября 2026. Подключены обработчики расширенного комбинированного поля и адаптер перечисления строк. [Доказательства](../decomp/experiments/vcl-combo-ex-dispatch-20261120/README.md).

20 ноября 2026. Подключены свойства сохранения коллекций и операции элементов и колонок TListView. [Доказательства](../decomp/experiments/vcl-list-view-persistence-20261120/README.md).

20 ноября 2026. Подключены маршрутизация запросов и регистрация просмотрщиков менеджера справки. [Доказательства](../decomp/experiments/vcl-help-manager-20261120/README.md).

20 ноября 2026. Подключены запросы, диспетчеризация команд и завершение работы просмотрщика WinHelp. [Доказательства](../decomp/experiments/vcl-winhelp-viewer-20261120/README.md).

20 ноября 2026. Подключены диспетчеризация docking, обработка зон и отрисовка разделителей VCL. [Доказательства](../decomp/experiments/vcl-dock-splitter-dispatch-20261120/README.md).

20 ноября 2026. Подключены методы рассылки событий приложения и освобождения TMultiCaster. [Доказательства](../decomp/experiments/vcl-app-multicast-20261120/README.md).

20 ноября 2026. Подключены оконные обработчики VCL для комбинированных полей и списков. [Доказательства](../decomp/experiments/vcl-combo-list-window-20261120/README.md).

20 ноября 2026. Принято четыре тела VCL на 269 байт. Подтверждены вложенные вызовы и родительский кадр KeyDown. [Доказательства](../decomp/experiments/vcl-grid-navigation-20261120/README.md).

20 ноября 2026. Принято семь тел VCL на 899 байт. Подтверждены MDI-класс, флаги показа, виртуальная диспетчеризация и рекурсивный обход. [Доказательства](../decomp/experiments/vcl-form-dispatch-20261120/README.md).

20 ноября 2026. Принято четыре тела VCL на 766 байт. Подтверждены виртуальные слоты, таблицы стилей и ресурсы ошибок. [Доказательства](../decomp/experiments/vcl-tab-text-window-20261120/README.md).

20 ноября 2026. Принято пять тел VCL на 965 байт. Подтверждены таблицы выравнивания, переноса и рамки. [Доказательства](../decomp/experiments/vcl-label-panel-20261120/README.md).

20 ноября 2026. Принято пять тел VCL на 1 131 байт. Подтверждены оконные уведомления и RTTI динамических массивов. [Доказательства](../decomp/experiments/vcl-listview-notify-20261120/README.md).

20 ноября 2026. Принято три тела VCL на 497 байт. Подтверждены селекторы диспетчеризации, освобождение GDI и порядок окон. [Доказательства](../decomp/experiments/vcl-dock-window-20261120/README.md).

20 ноября 2026. Принято четыре тела VCL на 794 байта. Подтверждены диспечеризация, клавиатурные модификаторы и флаги окна. [Доказательства](../decomp/experiments/vcl-grid-edit-20261120/README.md).

20 ноября 2026. Принято четыре тела VCL на 580 байт. Подтверждены виртуальные слоты, сообщения Win32 и пути ошибок. [Доказательства](../decomp/experiments/vcl-item-objects-20261120/README.md).

20 ноября 2026. Принято два тела VCL на 2 206 байт. Подтверждены виртуальные методы Paint, маски ячеек и тематический вывод. [Доказательства](../decomp/experiments/vcl-grid-group-paint-20261120/README.md).

20 ноября 2026. Принято три тела VCL на 1 087 байт. Подтверждены виртуальные слоты TDockTree, таблицы выравнивания и запись зон. [Доказательства](../decomp/experiments/vcl-dock-tree-20261120/README.md).

20 ноября 2026. Принято три тела VCL на 482 байта. Подтверждены HDC, сохранение области GDI, тематическая рамка и DMT. [Доказательства](../decomp/experiments/vcl-window-paint-20261120/README.md).

20 ноября 2026. Принято два тела TNT на 140 байт. Подтверждены VMT, копирование TCreateParams и FarEast-ветка. [Доказательства](../decomp/experiments/tnt-edit-window-20261120/README.md).

20 ноября 2026. Принято два VCL-тела на 159 байт. Подтверждены IID, ленивый HelpManager, callback окна и ресурс ошибки буфера обмена. [Доказательства](../decomp/experiments/vcl-help-clipboard-20261120/README.md).

19 ноября 2026. Принято 339 байт TTntPopupList.WndProc. Подтверждены виртуальный слот, возврат VCL PopupList и обновление подсказки. [Доказательства](../decomp/experiments/tnt-popup-dispatch-20261119/README.md).

19 ноября 2026. Принято два тела TNT на 506 байт. Подтверждены VMT, слабые ссылки на классы, IID и передача Unicode-свойств. [Доказательства](../decomp/experiments/tnt-action-propagation-20261119/README.md).

19 ноября 2026. Принято четыре тела TNT на 200 байт. Подтверждены VMT, параметры Win32 и stdcall; ProcessMessage остаётся в базовом образе. [Доказательства](../decomp/experiments/tnt-application-message-20261119/README.md).

19 ноября 2026. Принято пять тел TNT на 784 байта. Подтверждены регистрация оконного обработчика и вложенное освобождение строк и действия подсказки. [Доказательства](../decomp/experiments/tnt-application-title-20261119/README.md).

19 ноября 2026. Принято три тела TNT на 651 байт. Подтверждены вызовы Win32, ресурсы ошибок и обновление размеров подсказки. [Доказательства](../decomp/experiments/tnt-list-box-access-20261119/README.md).

19 ноября 2026. Принято 21 тело TNT на 877 байт. Подтверждены RTTI, DMT, VMT, копирование TRect и очистка строк для подсказки. [Доказательства](../decomp/experiments/tnt-stored-hint-20261119/README.md).

19 ноября 2026. Восстановлены шесть тел синхронизации Unicode-подписей и подсказок действий. [Доказательства](../decomp/experiments/tnt-action-text-20261119/README.md).

19 ноября 2026. Восстановлены четыре тела адаптеров и перестановки широких строк. [Доказательства](../decomp/experiments/tnt-text-adapters-20261119/README.md).

19 ноября 2026. Восстановлены семь тел отрисовки и измерения Unicode-меню. [Доказательства](../decomp/experiments/tnt-menu-draw-measure-20261119/README.md).

19 ноября 2026. Восстановлены семь тел чтения Unicode-свойств и записи потоков. [Доказательства](../decomp/experiments/tnt-string-properties-20261119/README.md).

19 ноября 2026. Восстановлены 12 тел Unicode-ввода, выделения и состояния combo box. [Доказательства](../decomp/experiments/tnt-combo-keyboard-20261119/README.md).

19 ноября 2026. Восстановлены восемь тел Unicode-элементов в `TntStdCtrls`. [Доказательства](../decomp/experiments/tnt-unicode-text-controls-20261119/README.md).

19 ноября 2026. Восстановлены шесть тел чтения с BOM и загрузки строковых ресурсов TNT. [Доказательства](../decomp/experiments/tnt-stream-resource-20261119/README.md).

19 ноября 2026. Восстановлены десять методов `TTntStringList` и `TTntFileStream.Destroy`. [Доказательства](../decomp/experiments/tnt-string-list-20261119/README.md).

19 ноября 2026. Восстановлена классическая и тематическая отрисовка `TSpeedButton.Paint`. [Доказательства](../decomp/experiments/vcl-speed-button-paint-20261119/README.md).

19 ноября 2026. Восстановлены семь тел отрисовки кнопок в `TntButtons`. [Доказательства](../decomp/experiments/tnt-glyph-layout-20261119/README.md).

19 ноября 2026. Восстановлены пять тел из `Dialogs`, `ComCtrls` и `Controls`. [Доказательства](../decomp/experiments/vcl-dialog-control-20261119/README.md).

19 ноября 2026. Восстановлены `InitIMM32` и три метода полей ввода в `StdCtrls`. [Доказательства](../decomp/experiments/vcl-ime-edit-20261119/README.md).

19 ноября 2026. Восстановлены 15 тел отрисовки, callbacks и диспетчеризации в `Menus`. [Доказательства](../decomp/experiments/vcl-menu-drawing-dispatch-20261119/README.md).

19 ноября 2026. Восстановлены восемь функций путей и ошибок в `TntWindows` и `TntSysUtils`. [Доказательства](../decomp/experiments/tnt-file-helpers-20261119/README.md).

19 ноября 2026. Восстановлены примитивы выделения и длины UTF‑16 и конструктор `TTntFileStream`. [Доказательства](../decomp/experiments/tnt-file-primitives-20261119/README.md).

19 ноября 2026. Восстановлены семь методов `TWideStrings` для текста и файловых потоков. [Доказательства](../decomp/experiments/tnt-wide-text-20261119/README.md).

19 ноября 2026. Установлены DefineProperties и ReadData. Подтверждены обе ветки finally, включая 348 байтов тела вне индекса. [Доказательства](../decomp/experiments/tnt-wide-stream-20261119/README.md).

19 ноября 2026. Установлена цепочка вычисления имён и регистрации двух Win32 atom в TNT на 253 байта. Проверены записывающие и читающие операнды и полная ветка очистки строк. [Доказательства](../decomp/experiments/tnt-atom-init-20261119/README.md).

19 ноября 2026. Установлены конструктор оконной ловушки TNT и проверка создаваемого HWND на 178 байтов. Подтверждены три пары для `MakeObjectInstance`, привязка `TWinControl` и восстановление регистрации исключений конструктора. [Доказательства](../decomp/experiments/tnt-trap-creation-20261119/README.md).

19 ноября 2026. Установлены два оконных метода Win32 и выбор формата уведомлений TNT на 468 байтов. Границы подтверждены двумя привязками конструктора к `MakeObjectInstance`. [Доказательства](../decomp/experiments/tnt-win32-procedures-20261119/README.md).

19 ноября 2026. Установлены определение цепочки подклассов, обработка сообщений, перенос Unicode-символа и снятие подкласса на 495 байтов. [Доказательства](../decomp/experiments/tnt-window-dispatch-20261119/README.md).

19 ноября 2026. Установлены четыре тела поиска, создания и подключения оконных ловушек TNT на 355 байтов. Подтверждены список переходных объектов и поля метода `WindowProc`. [Доказательства](../decomp/experiments/tnt-window-traps-20261119/README.md).

19 ноября 2026. Установлены регистрация класса, первичный WNDPROC и подключение подкласса TNT на 615 байтов. Подтверждены Win32 atom, входная ссылка `CreationControl` и тип списка переходных объектов. [Доказательства](../decomp/experiments/tnt-unicode-registration-20261119/README.md).

19 ноября 2026. Установлены восемь тел создания Unicode-окон TNT на 567 байтов. Доказаны обе ветки `finally`, широкие имена классов и обёртка `CreateWindowExW`. [Доказательства](../decomp/experiments/tnt-unicode-window-20261119/README.md).

19 ноября 2026. Установлены обработчик действия кнопки и вложенное копирование изображения на 300 байтов. Проверены статическая связь с родительским кадром, `Glyph` и перегрузка `Draw`. [Доказательства](../decomp/experiments/vcl-speed-button-action-image-20261119/README.md).

19 ноября 2026. Установлен метод записи графики в файл на 86 байтов. Проверены класс файлового потока, перегрузка конструктора и освобождение потока во всех ветках. [Доказательства](../decomp/experiments/vcl-graphic-save-file-20261119/README.md).

19 ноября 2026. Установлен обработчик исключений AppEvnts на 47 байтов. В отдельном DPR удержан `EAbort`. Типовая проверка использует настоящий VMT из Delphi MAP и исходного образа. [Доказательства](../decomp/experiments/vcl-app-events-exception-20261119/README.md).

19 ноября 2026. Установлены три метода VCL Forms на 212 байтов. Проверены 21 идентификатор курсора, регистрация сообщения панели задач и инициализация необязательного Win32 API. [Доказательства](../decomp/experiments/vcl-forms-window-startup-20261119/README.md).

19 ноября 2026. Установлен метод чтения строки стандартного и виртуального ListBox на 210 байтов. Проверены текст ошибки, перегрузка `TStrings.Error` и граница загрузчика ресурсов. [Доказательства](../decomp/experiments/vcl-listbox-text-20261119/README.md).

19 ноября 2026. Установлены параметры стиля и автодополнения ComboBoxEx на 357 байтов. Проверены таблица Win32-флагов, GUID и тип перегрузки `Supports`. [Доказательства](../decomp/experiments/vcl-combo-ex-options-20261119/README.md).

19 ноября 2026. Установлены обработка текста, сохранение текста при уничтожении окна и очистка поля со списком на 251 байт. Проверены неизменяемые литералы `PChar`. [Доказательства](../decomp/experiments/vcl-window-empty-text-20261119/README.md).

19 ноября 2026. Установлены четыре метода VCL Registry на 365 байтов. Проверены класс исключения, форматируемые ресурсы ошибок и инициализируемые поля `SysLocale` и `Win32Platform`. [Доказательства](../decomp/experiments/vcl-registry-data-contract-20261119/README.md).

19 ноября 2026. Установлены рекурсивный callback поиска и обработчик изменения дочернего пункта на 237 байтов. Повторно подтверждены их вызовы, Delphi MAP и полный CFG. [Доказательства](../decomp/experiments/vcl-menu-callback-bodies-20261119/README.md).

19 ноября 2026. Установлены объединение меню, вставка и удаление пунктов на 351 байт. Проверены сигналы об изменении пункта, дескрипторы сообщений и зависимость от перестройки меню. [Доказательства](../decomp/experiments/vcl-menu-item-ownership-20261119/README.md).

19 ноября 2026. Установлены потоковая загрузка меню и перестройка его дескриптора на 266 байтов. Привязка приватного метода подтверждена вызовом из `Loaded`, классом `TMainMenu` и полным CFG. [Доказательства](../decomp/experiments/vcl-menu-handle-rebuild-20261119/README.md).

19 ноября 2026. Установлены поиск пунктов меню и определение справочного контекста на 156 байтов. Граница вложенного callback проверена по полному CFG и Delphi MAP. [Доказательства](../decomp/experiments/vcl-menu-lookup-context-20261119/README.md).

19 ноября 2026. Установлены три метода VCL Menus на 171 байт. Проверены проверки индексов и принадлежности пунктов меню, включая дескрипторы и тексты трёх сообщений. [Доказательства](../decomp/experiments/vcl-menu-resource-errors-20261119/README.md).

19 ноября 2026. Установлены четыре метода VCL Menus на 424 байта. Проверены поля наследуемых настроек меню, правила видимости разделителей и получение дескриптора через Items. [Доказательства](../decomp/experiments/vcl-menu-inherited-flags-20261119/README.md).

19 ноября 2026. Тип `TThemedTab` и обе таблицы переходов сохранённой перегрузки подтвердили вызов из 279-байтового обработчика `TTabSheet.WMNCPaint`. [Доказательства](../decomp/experiments/vcl-themed-tab-paint-20261119/README.md).

19 ноября 2026. Свежий Delphi MAP и совпадение полных веток `finally` подтвердили 436 байтов трёх именованных методов VCL, включая 44 байта вне фиксированного индекса. [Доказательства](../decomp/experiments/vcl-named-finally-20261119/README.md).

19 ноября 2026. Свежий MAP и две вложенные ветки `finally` подтвердили 328 байтов `TMetafile.WriteWMFStream`, включая 39 байтов вне фиксированного индекса. [Доказательства](../decomp/experiments/vcl-metafile-wmf-20261119/README.md).

19 ноября 2026. Свежий MAP и точный вызов `WriteStream` подтвердили два метода записи `TBitmap` на 16 байтов. [Доказательства](../decomp/experiments/vcl-bitmap-assign-stream-20261119/README.md).

19 ноября 2026. Свежий MAP, ABI `TBitmap`, таблица форматов и полная ветка очистки палитры подтвердили 358 байтов `SetPixelFormat`, включая 18 байтов вне фиксированного индекса. [Доказательства](../decomp/experiments/vcl-bitmap-set-format-20261119/README.md).

19 ноября 2026. Свежий Delphi MAP, ресурс `SScanLine` и класс `TResourceStream` подтвердили 197 байтов для строки DIB и загрузки bitmap из ресурса. [Доказательства](../decomp/experiments/vcl-bitmap-dib-transfer-20261119/README.md).

19 ноября 2026. Свежий MAP и полный побайтовый replay подтвердили 129 байтов `TBitmap.GetPixelFormat`. [Доказательства](../decomp/experiments/vcl-bitmap-pixel-format-20261119/README.md).

19 ноября 2026. Свежий MAP, декларация перегрузки и независимая привязка класса `TControl` подтвердили 42 байта обновления направления меню от переданного контрола. [Доказательства](../decomp/experiments/vcl-menu-control-bidi-20261119/README.md).

19 ноября 2026. Прямой вызов из принятого свойства и различение перегрузок по свежему MAP подтвердили 37 байтов `TMenu.ParentBiDiModeChanged`. [Доказательства](../decomp/experiments/vcl-menu-bidi-handler-20261119/README.md).

19 ноября 2026. Опубликованное свойство Delphi и полный replay перегрузки `ParentBiDiModeChanged` подтвердили 14 внеиндексных байтов `TMenu.SetParentBiDiMode`. [Доказательства](../decomp/experiments/vcl-menu-bidi-20261119/README.md).

19 ноября 2026. Свежая компиляция SynEdit и точный replay трёх ранее принятых тел подтвердили нативные вызовы в свойствах на 307 внеиндексных байтов. [Перечень и доказательства](../decomp/experiments/synedit-archived-property-calls-20261119/README.md).

19 ноября 2026. Свежая сборка SynEdit, опубликованные свойства и полный replay сохранённых вспомогательных вызовов подтвердили шесть методов на 243 внеиндексных байта. [Перечень и доказательства](../decomp/experiments/synedit-property-helper-closure-20261119/README.md).

19 ноября 2026. Таблицы флагов Win32, данные `dwPlatformId`, класс `TBitmap` и полный replay `FreeNotification` подтвердили девять методов меню на 426 байтов. [Перечень и доказательства](../decomp/experiments/vcl-menu-property-data-20261119/README.md).

19 ноября 2026. Свежая сборка, опубликованные свойства и независимые привязки таблиц, исключений и уведомления подтвердили десять тел на 962 байта. [Перечень и доказательства](../decomp/experiments/vcl-property-constants-20261119/README.md).

19 ноября 2026. Опубликованные свойства Delphi, три свежих MAP и полные CFG подтвердили сто методов SynEdit и VCL на 2 985 уникальных байтов. [SynEdit](../decomp/experiments/synedit-published-accessors-20261119/README.md) · [Контролы](../decomp/experiments/vcl-published-accessors-20261119/README.md) · [Меню](../decomp/experiments/vcl-menu-published-accessors-20261119/README.md).

19 ноября 2026. Ограниченная сборка Delphi сохранила класс `EAbort` и позволила подтвердить 142 внеиндексных байта диспетчеризации исключений VCL. [Перечень и доказательства](../decomp/experiments/vcl-application-exception-20261119/README.md).

19 ноября 2026. Таблица из 52 имён цветов, три записи флага владения при перетаскивании и свежий MAP подтвердили два тела VCL на 251 байт. [Перечень и доказательства](../decomp/experiments/vcl-drag-colors-20261119/README.md).

19 ноября 2026. Инициализация `SystemPalette16` и проверка строковой перегрузки `TList.Error` закрыли привязки трёх методов на 428 уникальных байтов. [Перечень и доказательства](../decomp/experiments/vcl-palette-sparse-list-20261119/README.md).

19 ноября 2026. Свежий MAP, тип `TReader` и две подтверждённые привязки retained-вызовов позволили установить три метода VCL на 362 байта. [Перечень и доказательства](../decomp/experiments/vcl-control-retained-calls-20261119/README.md).

19 ноября 2026. Свежий MAP, ресурсные строки, полная таблица направлений ListView и независимая привязка `TGlyphCache` подтвердили четыре метода на 393 байта. [Перечень и доказательства](../decomp/experiments/vcl-control-utilities-20261119/README.md).

19 ноября 2026. Обратный вызов `InitWndProc`, класс `THintAction` и принятый прямой вызов пера подтвердили четыре тела на 757 байтов. [Окна и подсказки](../decomp/experiments/vcl-window-creation-hints-20261119/README.md) · [Перо](../decomp/experiments/vcl-pen-handle-owner-20261119/README.md).

19 ноября 2026. Типизированные вызовы `SetColor` и обращения `GetHandle` исправили перепутанные исторические имена методов пера и кисти при установке пяти тел на 1 146 байтов. [Перечень и доказательства](../decomp/experiments/vcl-graphics-form-owners-20261119/README.md).

19 ноября 2026. Свежий MAP и повторная проверка доказанных `Classes.Rect` и `Classes.Bounds` подтвердили `PaintListBox` и `ManualDock` на 828 байтов. Из них 357 находятся за пределами фиксированного индекса. [Перечень и доказательства](../decomp/experiments/vcl-geometry-callers-20261119/README.md).

19 ноября 2026. Свежий Pascal, прямой вызов и полная таблица обработчиков JPEG подтвердили 322 байта `TJPEGImage.ReadStream`, включая семь вне исходных диапазонов. [Перечень и доказательства](../decomp/experiments/vcl-jpeg-stream-storage-20261119/README.md).

19 ноября 2026. Свежая сборка и повторное доказательство границы `FreeNotification` подтвердили три метода VCL на 182 байта, включая 38 вне фиксированного индекса. [Перечень и доказательства](../decomp/experiments/vcl-notification-callers-20261119/README.md).

19 ноября 2026. Свидетельства ABI `GetFileVersion` закрыли привязку кэша версии Common Controls. Свежий Pascal и прямые вызовы подтвердили ещё три JPEG-метода. Установлены 202 байта, в том числе 40 за границами старого индекса. [Версия Common Controls](../decomp/experiments/vcl-common-controls-version-20261119/README.md) · [JPEG](../decomp/experiments/vcl-jpeg-native-callers-20261119/README.md).

19 ноября 2026. Две свежие сборки и вызовы из уже принятых тел подтвердили четыре операции VCL на 1 355 байтов, включая 166 за границами исторического индекса. [Кнопка](../decomp/experiments/vcl-button-glyph-caller-20261119/README.md) · [Меню и маски](../decomp/experiments/vcl-mask-menu-caller-20261119/README.md).

19 ноября 2026. Свежий MAP и relocated-слоты Indy подтвердили четыре тела диспетчеризации на 203 внеиндексных байта. [Перечень и доказательства](../decomp/experiments/indy-component-udp-dispatch-off-index-20261119/README.md).

19 ноября 2026. Принадлежность ещё пяти тел VCL подтверждена прямыми вызовами из принятых нативных CFG. Установлены 774 байта, включая 63 за границами старого индекса. [Перечень и доказательства](../decomp/experiments/vcl-direct-call-frontier-20261119/README.md).

19 ноября 2026. Полный RTTI записи `TStrItem` и финализация модуля `WinHelpViewer` подтвердили три операции с управляемыми значениями на 73 байта. [Перечень и доказательства](../decomp/experiments/vcl-managed-storage-20261119/README.md).

19 ноября 2026. Свежие сборки Classes и SynEdit подтвердили три виртуальных метода и 603 байта вне прежнего индекса. [Classes](../decomp/experiments/rtl-classes-slot-ownership-off-index-20261119/README.md) · [SynEdit](../decomp/experiments/synedit-stream-dispatch-off-index-20261119/README.md).

19 ноября 2026. Внеиндексные слоты TJPEGImage и свежий MAP подтвердили семь методов палитры и потока на 425 байтов. [Перечень и доказательства](../decomp/experiments/vcl-jpeg-vmt-off-index-20261119/README.md).

19 ноября 2026. Проверка прямых вызовов в ранее принятых нативных CFG помогла установить 27 вспомогательных тел VCL на 5 031 байт. [Перечень и доказательства](../decomp/experiments/vcl-direct-call-closure-20261119/README.md).

19 ноября 2026. Свежая компиляция VCL129 подтвердила десять внеиндексных методов меню, панели и буфера обмена. Установлены 524 байта. [Перечень и доказательства](../decomp/experiments/vcl-menu-toolwin-dispatch-off-index-20261119/README.md).

19 ноября 2026. Подтверждение полных границ, VMT и DMT и повторное использование проверенных привязок добавили 28 тел VCL на 4 481 байт. Из них 2 341 байт лежат вне исторического индекса. [Перечень и доказательства](../decomp/experiments/vcl-extended-dispatch-20261119/README.md).

19 ноября 2026. Свежая сборка и replay подтвердили 17 внеиндексных тел масок ввода и связанных событий VCL, 1 801 уникальный байт. [Перечень и доказательства](../decomp/experiments/vcl-auxiliary-controls-off-index-20261119/README.md).

19 ноября 2026. Внеиндексные методы графических объектов и сеток подтверждены свежим MAP, таблицами диспетчеризации и полным replay. Установлены 26 тел на 2 030 байтов. [Перечень и доказательства](../decomp/experiments/vcl-graphics-grids-off-index-20261119/README.md).

19 ноября 2026. Проверка слотов VMT и DMT, свежий MAP и полный replay дали 29 внеиндексных методов Forms на 2 876 байтов. [Перечень и доказательства](../decomp/experiments/vcl-form-dispatch-off-index-20261119/README.md).

19 ноября 2026. Внеиндексные слоты VMT и DMT подтвердили 31 метод ComCtrls. Одна свежая компиляция и replay добавили 3 056 уникальных байтов. [Перечень и доказательства](../decomp/experiments/vcl-common-dispatch-off-index-20261119/README.md).

19 ноября 2026. Сверка VMT и DMT и независимых соседних границ дала 34 редактируемых тела StdCtrls вне фиксированного индекса. После свежей компиляции и полного replay установлены 3 077 байтов. [Границы и доказательства](../decomp/experiments/vcl-standard-dispatch-off-index-20261119/README.md).

19 ноября 2026. Удалось доказать полную таблицу FindOptions и инициализацию MainInstance. Повтор на сохранённых DLL/MAP закрыл два отказа Dialogs и Controls и добавил 329 байтов. [Доказательства](../decomp/experiments/vcl-dialog-flags-main-instance-20261119/README.md).

19 ноября 2026. Две свежие сборки Delphi подтвердили пять тел Math и Classes. После проверки всех установленных слоёв добавлено 209 уникальных байтов. [Доказательства](../decomp/experiments/rtl-math-collections-20261119/README.md).

19 ноября 2026. Привязки загрузчика FlatSB и очистки WinHelpTester подтвердили три тела на 667 байтов. [Доказательства](../decomp/experiments/vcl-scroll-help-lifecycle-20261119/README.md).

19 ноября 2026. Сверка таблицы размеров палитры, ресурсных дескрипторов и класса исключения подтвердила шесть тел VCL. Установлено 1 354 байта. [Доказательства](../decomp/experiments/vcl-resource-palette-controls-20261119/README.md).

19 ноября 2026. Проверки ячеек захвата и стыковки завершили шесть тел Controls, включая диспетчер оконных сообщений. Установлены 1 022 байта. [Доказательства](../decomp/experiments/vcl-docking-capture-messages-20261119/README.md).

19 ноября 2026. Проверенные ранее перегрузки тем и прямоугольника помогли завершить доказательство двух VCL-методов отрисовки. Установлено 996 байтов. [Доказательства](../decomp/experiments/vcl-themed-button-paint-20261119/README.md).

19 ноября 2026. В трёх виртуальных методах TJPEGImage подтверждены владение слотами и 113 установленных Pascal-байтов. [Доказательства](../decomp/experiments/vcl-jpeg-image-methods-20261119/README.md).

19 ноября 2026. Сверка инициализаторов, ресурсных дескрипторов и оконных привязок позволила доказать 14 тел Delphi VCL на 1 843 байта. Для всей группы выполнена одна свежая компиляция. [Перечень и доказательства](../decomp/experiments/vcl-retained-window-storage-20261119/README.md).

19 ноября 2026. Свежий носитель VCL129 подтвердил 16 тел меню, реестра и буфера обмена. После replay в локальную сборку включены 1 395 байтов. [Перечень и доказательства](../decomp/experiments/vcl-menu-routing-registry-20261119/README.md).

19 ноября 2026. Архивный отбор с учётом перемещаемых полей помог выбрать 47 тел VCL. Их подтвердили одной свежей компиляцией и полным replay, установлен 5 301 байт. [Перечень и доказательства](../decomp/experiments/vcl-shared-controls-events-20261119/README.md).

19 ноября 2026. Полный переход GetParentMenu и проверки FindItem и HiWord позволили закрыть отказ ToolMenuGetMsgHook на сохранённых DLL/MAP. Установлены 724 байта. [Доказательство](../decomp/experiments/comctrls-toolbar-message-hook-20261119/README.md).

19 ноября 2026. После проверки владения во всех слоях и свежей сборки ListActionProbe установлены семь методов меню и фокуса, 269 байтов. Повтор на той же DLL подтвердил прямые вызовы и две ячейки таблицы сообщений. [Доказательства](../decomp/experiments/vcl-menu-focus-dispatch-20261119/README.md).

19 ноября 2026. Архивный поиск полных совпадений и свежий общий носитель подтвердили 22 функции AppEvnts, Grids, ComCtrls и OleServer, 497 байтов. [Отбор и доказательства](../decomp/experiments/vcl-event-and-grid-dispatch-20261119/README.md).

19 ноября 2026. Запись результата конструктора TMouse в InitControls позволила закрыть оставшийся отказ BeginDrag на сохранённых DLL/MAP. Приняты 194 байта. [Доказательство](../decomp/experiments/controls-begin-drag-20261119/README.md).

19 ноября 2026. Связи с полными таблицами Memo и видимости и со stub MultiMon проверены на одном носителе. Установлено четыре тела и 248 байтов. [Сценарии и доказательства](../decomp/experiments/vcl-window-control-tables-20261119/README.md).

19 ноября 2026. Повторно использованы свидетельства установки и снятия menu hook ComCtrls. Три тела прошли полный replay, 283 новых байта. [Носитель и проверка](../decomp/experiments/comctrls-hook-lifecycle-20261119/README.md).

19 ноября 2026. Для двух списков форматов и исключения системной палитры из удаления подтверждены 83 байта Graphics. [Доказательства и владение](../decomp/experiments/graphics-format-storage-20261119/README.md).

19 ноября 2026. Сохранённый носитель Forms подтвердил 263 байта фокуса, окна, пробуждения потока и прозрачности после проверки четырёх семейств данных. [Подробности](../decomp/experiments/forms-focus-callbacks-20261119/README.md).

19 ноября 2026. Один носитель VCL и проверка на сохранённых DLL/MAP подтвердили 519 байт общих диалогов и поиска окон. [Доказательства и оставшиеся границы](../decomp/experiments/vcl-dialogs-window-lookup-20261119/README.md).

19 ноября 2026. Повтор на сохранённых DLL/MAP подтвердил 258 байт клавиатурного хука и инициализации меню ComCtrls. Свидетельство хранит нативное состояние хука. [Доказательство и отложенный обработчик](../decomp/experiments/comctrls-toolbar-menu-20261119/README.md).

19 ноября 2026. Доказаны 351 байт оконных методов Controls. На сохранённых DLL/MAP подтверждены ячейка номера сообщения и два слова таблицы флагов показа. [Доказательство](../decomp/experiments/controls-window-dispatch-20261119/README.md).

19 ноября 2026. Свежий носитель Controls и повтор на тех же DLL/MAP подтвердили 438 байт реестра мест стыковки. Привязки `DockSiteList` и `QualifyingSites` сохраняют исходные ячейки. [Доказательство](../decomp/experiments/controls-dock-sites-20261119/README.md).

19 ноября 2026. Два новых семейства принесли 71 и 63 байта за четыре и две проверки тел соответственно. Обе исправленные привязки проверялись на сохранённых носителях. По старым отказам CaptureControl и ScreenLogPixels подтверждены независимые читатели и проверены подмены адреса. [Сравнение и доказательства](../decomp/experiments/batch-storage-selection-20261119/README.md).

19 ноября 2026. Проспективное сравнение двух рейтингов охватило четыре семейства Controls. Прогноз 2 226 байт подтвердился полностью. Четыре свежие компиляции и повторная проверка отдельных функций дали 14 строгих доказательств. [Прогноз, отказы и измерения](../decomp/experiments/controls-paired-20261119/README.md).

18 ноября 2026. Локально объединены 711 тел из `origin/main` и 9 тел из партий Click, SetDown, Forms и Graphics. Повторная проверка Forms и Graphics использовала один свежий DLL/MAP. После восстановления каждой привязки перепроверено одно тело, сохранены пять прежних доказательств. Оба сценария подтвердили все 504 байта без повторного запуска Delphi. Общий checkpoint объединённого дерева ожидает отдельного прогона.

18 ноября 2026. Отбор по общему адресу отказа и записи результата системного
вызова выделил Graphics.ScreenLogPixels. До claim зафиксирован прогноз на
три тела и 232 байта. Все три установлены с первой свежей компиляции.
[Прогноз и результат по функциям](../decomp/experiments/graphics-dpi-20261118/README.md).

18 ноября 2026. По обращениям к BSS и системным вызовам установлены адреса
HintHook, HintDoneEvent, HintThread и HintThreadID. Три ранее отложенные функции
Forms вошли в локальный Pascal-проект, +272 байта.
[Адреса, проверка и команда запроса](../decomp/experiments/forms-hints-20261118/README.md).

18 ноября 2026. Запрос по адресу таблицы сообщений помог закрыть прежний
отказ по TToolButton.SetDown. Две свежие компиляции подтвердили 94 байта
и четыре внешние привязки. [Проверка и запрос](../decomp/experiments/vcl-setdown-20261118/README.md).

18 ноября 2026. Банк наблюдений связал исторические отказы кнопок с одним
унаследованным вызовом TControl.Click. Два свободных тела сверены с новой
компиляцией и установлены в основной Pascal-проект. [Результаты партии](../decomp/experiments/vcl-click-20261118/README.md).

18 ноября 2026, локально: [Повторное выравнивание форм экрана](../decomp/experiments/vcl-screen-realign-20261118/README.md).
Установлено 1 тело и 8 байтов. Установлен TScreen.Realign, передающий AForm=nil

18 ноября 2026, локально: [Маршрут выравнивания форм по рабочей области](../decomp/experiments/vcl-screen-alignment-dispatch-20261118/README.md).
Установлено 3 тела и 190 байтов. Установлены EnableAlign, AlignForm и RequestAlign

18 ноября 2026, локально: [Ядро выравнивания форм на экране](../decomp/experiments/vcl-screen-alignment-core-20261118/README.md).
Установлено 3 тела и 472 байта. Установлены DisableAlign, AlignForms и вложенный DoAlign

18 ноября 2026, локально: [Передача палитры в MDI](../decomp/experiments/vcl-mdi-palette-20261118/README.md).
Установлено 1 тело и 158 байтов. Установлен TCustomForm.PaletteChanged с обходом дочерних форм

18 ноября 2026, локально: [Детали темы для кнопок и панели инструментов](../decomp/experiments/vcl-theme-detail-conversions-20261118/README.md).
Установлено 2 тела и 284 байта. Установлены две перегрузки GetElementDetails с независимыми типами аргументов

18 ноября 2026, локально: [Границы окон VCL и тема редактирования](../decomp/experiments/vcl-nonclient-border-20261118/README.md).
Установлено 3 тела и 1 098 байтов. Установлены WMNCPaint, PaintBorder и перегрузка GetElementDetails для TThemedEdit

18 ноября 2026, локально: [Составной курсор перетаскивания VCL](../decomp/experiments/vcl-drag-cursor-20261118/README.md).
Установлено 1 тело и 204 байта. Установлен полный CombineDragCursor вместе с finally thunk

18 ноября 2026, локально: [Выравнивание и привязки VCL](../decomp/experiments/vcl-control-alignment-20261118/README.md).
Установлено 4 тела и 582 байта. Установлены SetAlign, AlignControls, AlignControl и Realign

18 ноября 2026, локально: [Чтение потока D3 в ImgList](../decomp/experiments/imagelist-d3-stream-20261118/README.md).
Установлено 1 тело и 454 байта. Установлены ReadD3Stream и его путь повторного чтения старого заголовка Common Controls

18 ноября 2026, локально: [Копирование ImgList и чтение потока D2](../decomp/experiments/imagelist-copy-and-stream-20261118/README.md).
Установлено 4 тела и 1 316 байтов. Установлены Add, AddImages, CopyImages и ReadD2Stream

18 ноября 2026, локально: [Выбор Unicode action-link в TNT](../decomp/experiments/tnt-action-link-selection-20261118/README.md).
Установлено 7 тел и 408 байтов. Установлены селектор TNT, пять Unicode overrides и обработчик клавиши кнопки

18 ноября 2026, локально: [текст списка, docking и завершение перетаскивания VCL](../decomp/experiments/vcl-list-and-docking-dispatch-20261118/README.md).
Установлено 6 тел и 706 байтов. Восстановлены шесть методов, включая чтение текста ANSI-списка, уведомление docking и границы дочерних элементов.

18 ноября 2026, локально: [обработчики списков и ComboBox TNT Unicode](../decomp/experiments/tnt-list-control-dispatch-20261118/README.md).
Установлено 8 тел и 800 байтов. Восстановлены восемь методов TNT Unicode для списков, ComboBox и освобождения оконной процедуры.

18 ноября 2026, локально: [события ввода, кнопок и окон VCL](../decomp/experiments/vcl-edit-button-and-window-events-20261118/README.md).
Установлено 18 тел и 1 344 байта. Восстановлены 18 обработчиков Mask, Buttons, Dialogs, ExtCtrls и Graphics.

18 ноября 2026, локально: [жизненный цикл ImgList и завершение перетаскивания](../decomp/experiments/imagelist-lifecycle-20261118/README.md).
Установлено 7 тел и 516 байтов. Восстановлены деструктор, проверки bitmap, получение дескриптора, счётчик обновлений, цвет фона и завершение drag.

18 ноября 2026, локально: [обработчики Actions, панели инструментов и колеса мыши](../decomp/experiments/vcl-actions-toolbar-dispatch-20261118/README.md).
Установлено 6 тел и 581 байт. Восстановлены шесть обработчиков в ComCtrls и Controls, включая ActionChange для ListView и ComboBoxEx.

18 ноября 2026, локально: [создание, размеры и удаление в ImgList](../decomp/experiments/imagelist-construction-20261118/README.md).
Установлено 7 тел и 656 байтов. Восстановлены семь методов и использующие их опубликованные свойства размеров.

18 ноября 2026, локально: [дескрипторы ImgList и изображения при перетаскивании](../decomp/experiments/vcl-listview-drag-images-20261118/README.md).
Установлено 7 тел и 679 байтов. Восстановлены жизненный цикл дескрипторов и bitmap, изменение размеров и путь перетаскивания ListView.

18 ноября 2026, локально: [рисование рабочих областей ListView](../decomp/experiments/vcl-listview-workarea-paint-20261118/README.md).
Установлено 3 тела и 460 байтов. Восстановлены WMPaint, DrawWorkAreas и четырёхаргументная перегрузка TCanvas.Rectangle.

18 ноября 2026, локально: [диспетчеризация контекстного меню, docking и подсказок](../decomp/experiments/vcl-context-dispatch-20261118/README.md).
Установлено 4 тела и 777 байтов. Восстановлены четыре обработчика в Controls и ComCtrls, все 777 байт вне фиксированного индекса.

18 ноября 2026, локально: [геометрические функции Classes](../decomp/experiments/classes-geometry-20261118/README.md).
Установлено 5 тел и 135 байтов. Восстановлены два конструктора прямоугольников, SmallPoint и обе нативные перегрузки InvalidPoint.

18 ноября 2026, локально: [запросы ListView и дескрипторы списков изображений](../decomp/experiments/vcl-listview-query-and-images-20261118/README.md).
Установлено 10 тел и 793 байта. Восстановлены геометрия элементов, контекстное сообщение, способы назначения и доступ к дескрипторам списков изображений.

18 ноября 2026, локально: [геометрия и запросы Win32](../decomp/experiments/win32-geometry-and-query-20261118/README.md).
Установлено 9 тел и 596 байтов. Восстановлены геометрия Delphi, обёртки создания окна и запросов мыши и ListView, включая три внеиндексных тела.

18 ноября 2026, локально: [операции Win32 и сообщения элементов управления](../decomp/experiments/win32-control-helpers-20261118/README.md).
Установлено 23 тела и 369 байтов. Восстановлены упаковка значений Windows, операции с точками и прямоугольниками и обёртки сообщений CommCtrl.

18 ноября 2026, локально: [режимы, расположение и колонки ListView](../decomp/experiments/vcl-listview-layout-20261118/README.md).
Установлено 3 тела и 499 байтов. Восстановлены смена режима, расположение значков и обновление колонок ListView.

18 ноября 2026, локально: [преобразования значений Windows и Types](../decomp/experiments/win32-value-helpers-20261118/README.md).
Установлено 5 тел и 108 байтов. Восстановлены упаковка слов, преобразования точек и построение прямоугольников.

18 ноября 2026, локально: [сообщения ListView в Delphi CommCtrl](../decomp/experiments/commctrl-listview-methods-20261118/README.md).
Установлено 27 тел и 666 байтов. Восстановлены обёртки запросов списка, обновления элементов и колонок и оформления.

18 ноября 2026, локально: [конструкторы коллекции статического действия](../decomp/experiments/list-action-ownership-20261118/README.md).
Установлено 3 тела и 231 байт. Восстановлены закрепление владельца, значения сортировки и создание коллекции TStaticListAction.

18 ноября 2026, локально: [буфер, команды, поиск и подсветка SynEdit](../decomp/experiments/synedit-source-methods-20261118/README.md).
Установлено 46 тел и 2 968 байтов. Восстановлены операции текстового буфера, поиск, подсветка, команды редактора и уведомления окон.

18 ноября 2026, локально: [события диалогов Delphi](../decomp/experiments/vcl-dialog-messages-20261118/README.md).
Установлено 7 тел и 176 байтов. Восстановлены события открытия и закрытия, проверка выбора файла и обработчики поиска и замены.

18 ноября 2026, локально: [растровые ресурсы и холст VCL](../decomp/experiments/vcl-bitmap-canvas-methods-20261118/README.md).
Установлено 9 тел и 256 байтов. Восстановлены потоковое чтение изображений, состояние ресурсов и уведомления холста.

18 ноября 2026, локально: [сравнение ANSI-подписей меню](../decomp/experiments/ansi-menu-comparison-20261118/README.md).
Установлено 2 тела и 158 байтов. Восстановлены сравнение подписей и проверка связи с действием. Доказанный StripHotkey используется через его прежний ABI.

18 ноября 2026, локально: [опубликованные свойства и именованные методы VCL](../decomp/experiments/vcl-property-and-named-methods-20261118/README.md).
Установлено 37 тел и 1 485 байтов. Восстановлены методы чтения и записи свойств, а также именованные операции окон, элементов и отрисовки.

18 ноября 2026, локально: [инициализация ActnList](../decomp/experiments/actnlist-unit-registration-20261118/README.md).
Установлено 1 тело и 42 байта. Восстановлена регистрация TCustomActionList и TContainedAction в заданном порядке при запуске.

18 ноября 2026, локально: [коллекции, потоки и действия Delphi Classes](../decomp/experiments/rtl-class-collection-methods-20261118/README.md).
Установлено 14 тел и 789 байтов. Восстановлены строковые коллекции, операции записи в поток, путь TPersistent и вызов UpdateAction.

18 ноября 2026, локально: [Unicode-коллекции и контролы TNT](../decomp/experiments/tnt-wide-controls-and-classes-20261118/README.md).
Установлено 26 тел и 1 612 байтов. Восстановлены строковые адаптеры, сортировка Unicode, действия контролов и уведомления.

18 ноября 2026, локально: [оконные, графические и входные методы VCL](../decomp/experiments/vcl-winapi-dispatch-20261118/README.md).
Установлено 23 тела и 1 964 байта. Восстановлены раскладка, фокус, форматы уведомлений, отрисовка и освобождение оконных дескрипторов.

18 ноября 2026, локально: [сообщения Grids с Win32](../decomp/experiments/vcl-grid-winapi-messages-20261118/README.md).
Установлено 3 тела и 727 байтов. Восстановлены расчет размеров, обработка мыши и таймер прокрутки редактора.

18 ноября 2026, локально: [оконные сообщения Controls и привязки Win32](../decomp/experiments/vcl-control-winapi-messages-20261118/README.md).
Установлено 5 тел и 742 байта. Восстановлены расчёт прямоугольника docking, курсор, границы окна и отрисовка рамки подсказки.

18 ноября 2026, локально: [жизненный цикл окон Forms](../decomp/experiments/vcl-window-lifecycle-20261118/README.md).
Установлено 7 тел и 383 байта. Восстановлены автопрокрутка, ограничения переименования, запросы закрытия и загрузка dock-формы.

18 ноября 2026, локально: [разметка ExtCtrls](../decomp/experiments/vcl-extended-control-layout-20261118/README.md).
Установлено 9 тел и 571 байт. Восстановлены связь поля ввода с подписью, расчёт размеров и события разделителя.

18 ноября 2026, локально: [сообщения и активация Forms](../decomp/experiments/vcl-form-messages-20261118/README.md).
Установлено 15 тел и 785 байтов. Восстановлены активация, видимость, перебор дочерних компонентов и оконные события формы.

18 ноября 2026, локально: [сообщения и редактор Grids](../decomp/experiments/vcl-grid-messages-20261118/README.md).
Установлено 18 тел и 909 байтов. Восстановлены ввод, прокрутка, уведомления о перемещении строк и колонок и передача текста редактору.

18 ноября 2026, локально: [сообщения ComCtrls](../decomp/experiments/vcl-common-control-messages-20261118/README.md).
Установлено 33 тела и 1 541 байт. Восстановлены события вкладок, изменение и редактирование ListView, клавиатура и внешний вид панели инструментов.

18 ноября 2026, локально: [сообщения стандартных контролов](../decomp/experiments/vcl-standard-control-messages-20261118/README.md).
Установлено 28 тел и 1 655 байтов. Восстановлены уведомления кнопок и списков, клавиатурный ввод, измерение и очистка фона.

18 ноября 2026, локально: [динамические обработчики Controls](../decomp/experiments/vcl-control-message-dispatch-20261118/README.md)
добавили 42 тела и 2 163 байта. Восстановлены сообщения клавиатуры, мыши и
отрисовки, дочерние уведомления, фокус, подсказки и вызовы перемещения контролов.

18 ноября 2026, локально: [редактор и коллекции Grids](../decomp/experiments/vcl-grid-collection-methods-20261118/README.md)
добавили 12 тел и 751 байт. Восстановлены редактирование ячеек, вызовы
выбора и отрисовки, удаление строки и операции разреженной коллекции.

18 ноября 2026, локально: [методы стандартных контролов](../decomp/experiments/vcl-standard-control-methods-20261118/README.md)
добавили 20 тел и 822 байта. Восстановлены выбор и коллекции ComboBox и ListBox,
переключение CheckBox, изменение размеров и уведомления текстовых контролов.

18 ноября 2026, локально: [свойства и маршрутизация Controls](../decomp/experiments/vcl-control-dispatch-20261118/README.md)
добавили 14 тел и 774 байта. Восстановлены свойства и передача действий,
копирование ограничений размеров, перерисовка и обработка сообщений подсказок.

18 ноября 2026, локально: [страницы, списки и панели ComCtrls](../decomp/experiments/vcl-common-controls-methods-20261118/README.md)
добавили 16 тел и 1 204 байта. Восстановлены чтение и уничтожение вкладок,
операции коллекций, проверка вставки и удаления кнопок и отрисовка панели.

18 ноября 2026, локально: [элементы и строки ComboBoxEx](../decomp/experiments/vcl-comboboxex-methods-20261118/README.md)
добавили десять тел и 883 байта. Восстановлены изменения полей элементов,
операции строковой коллекции и сохранение её состояния перед уничтожением окна.

18 ноября 2026, локально: [методы ListView](../decomp/experiments/vcl-listview-methods-20261118/README.md)
добавили 15 тел и 1 114 байт. Восстановлены выбор и вставка элементов,
запросы данных владельца, подсказки и вызовы пользовательской отрисовки.

18 ноября 2026, локально: [вставка элементов через ComCtrls](../decomp/experiments/list-control-action-insertion-20261118/README.md)
добавила четыре перегрузки и 334 байта. Восстановлены обе формы AddItem для
ListView и ComboBoxEx, включая строковую очистку и передачу указателя данных.

18 ноября 2026, локально: [уведомления коллекции ListActns](../decomp/experiments/static-list-notifications-20261118/README.md)
добавили два метода и 685 байт. Добавление, удаление и изменение элементов
передаются связанным ListView и ComboBoxEx через проверенные VCL-привязки.

18 ноября 2026, локально: [коллекции действий списка](../decomp/experiments/list-action-collections-20261118/README.md)
добавили 14 тел и 985 байт. Восстановлены копирование и отображение элементов,
сортировка, выбор цели и передача состояния в связанный контрол.

18 ноября 2026, локально: [Unicode-подписи меню TNT](../decomp/experiments/unicode-menu-captions-20261118/README.md)
добавили три метода и 807 байт. Восстановлены синхронизация и запись подписи
с сохранением собственного ABI строк, локали и callback.

18 ноября 2026, локально: [Unicode-ссылки TNT](../decomp/experiments/unicode-action-links-20261118/README.md)
добавили 20 тел и 1 198 байт. Восстановлены широкие подписи и подсказки
с общими помощниками, полной проверкой очистки строк и нативных привязок.

18 ноября 2026, локально: [подсказки и уведомления Controls](../decomp/experiments/control-action-hints-20261118/README.md)
добавили пять методов и 333 байта. Слоты помощи разделены по типам аргументов,
а подсказки используют принятый форматтер сочетаний клавиш.

18 ноября 2026, локально: [action links кнопок и контролов](../decomp/experiments/widget-action-links-20261118/README.md)
добавили 21 метод и 883 исходных байта вне исторического индекса.
Проверены клиенты четырёх классов ссылок, условная передача свойств и callback ABI.

18 ноября 2026, локально: [привязка действий к меню](../decomp/experiments/menu-action-links-20261118/README.md)
добавила 16 тел и 1 008 байт. Восстановлены жизненный цикл ссылки на действие,
уведомление через callback, передача свойств и обработка Click.

18 ноября 2026, локально: [сочетания клавиш](../decomp/experiments/action-shortcuts-20261118/README.md)
добавили семь тел и 997 исходных байт. Закрыта зависимость
`TShortCutList.Add` от `Menus.TextToShortCut`, сохранена нативная
инициализация 18 подписей клавиш.

18 ноября 2026, локально: [свойства ActnList](../decomp/experiments/action-properties-20261118/README.md)
восемь методов и 499 исходных байт вне индекса. Методы покрывают уведомления
о свойствах, обработчик подсказки и политику хранения вторичных сочетаний клавиш.

18 ноября 2026, локально: [жизненный цикл TCustomActionList](../decomp/experiments/action-list-lifecycle-20261118/README.md)
добавил шесть методов и 477 байт вне исторического индекса.
Свежая компиляция подтвердила границы и привязки, включая условное создание
объекта, потоковый callback и подписку на изображения.

18 ноября 2026, локально: [маршрутизация Execute и Update](../decomp/experiments/action-routing-20261118/README.md)
добавила пять методов ActnList и 324 байта вне исторического индекса.
Привязки к существующим Classes, Forms и Controls сохранены через проверенные VA.

18 ноября 2026, локально: [родительские методы TContainedAction](../decomp/experiments/contained-action-parenting-20261118/README.md)
добавили 72 исходных байта вне исторического индекса. Границы подтверждены
по динамическим слотам, полным CFG и проверке пересечений.

18 ноября 2026, локально: [TContainedAction.ReadState](../decomp/experiments/contained-action-streaming-20261118/README.md)
добавил 49 уникальных исходных байт. Метод подключает потоковую загрузку действия
к существующим `TComponent.ReadState` и `TContainedAction.SetActionList`.

18 ноября 2026, локально: [ActnList.TActionLink](../decomp/experiments/action-link-20261118/README.md)
добавил три предиката совместимости свойств, 57 уникальных исходных байт.
Партия использует существующий исходник Delphi 7 и подтверждает полные CFG,
принадлежность виртуальных слотов и точный replay.

18 ноября 2026, локально: три связанные группы action clients/routing/lifetime
добавили15 тел /718 байт (433 indexed,285 outside-index). Общий carrier, реальные
layout/ABI и независимые entry/ownership proofs прошли. FreeNotification добавлен
как необходимая зависимость; FreeAndNil и dispatch переиспользованы без credit.
Общий checkpoint на `fbff0421`:169 tests, свежие affected proofs, сохранность
исторических inputs и один побайтно точный полный EXE. Source-edit/runtime pending.
[Milestone и измерения](../decomp/experiments/action-family-20261118/RESULTS.md).

18 ноября 2026, локально: приняты и подключены 2 dispatch-метода TBasicAction,
52 новых исходных байта. Проверены native/compiled RTTI, event offsets, callback
ABI, dynamic/VMT entries и строгие полные proofs. Source-edit/runtime pending.
Сохранены две ошибки подготовки carrier/fixture; следующей оптимизацией выбран
узкий helper подготовки library batch, а не новые кеши или планировщик.
[Партия и критерии следующего шага](../decomp/experiments/action-dispatch-20261117/README.md).

17 ноября 2026: завершённый ds/TDS/TX64 этап опубликован через guarded publish
в `origin/main` как `6ab2d40a`: 55 новых тел /4166 байт, 19 fresh verifiers,
144 layout и124 corruption checks, текущий полный EXE побайтно равен baseline.
Source-edit/engine runtime остаются pending; ограниченный CPU fixture — отдельно.
Следующая оптимизация процесса готовится только в локальном `main` по поручению
пользователя; она не увеличивает source credit.

Локальный Process123 реализует ранний preflight, аутентифицированное возобновление
строгих proofs, однократный producer, краткую диагностику/реестр отсрочек и
профилируемый пул owned workers. Контрольные измерения четырёх прежних verifiers:
425,3с fresh,381,1с cold pool,107,8с exact-input reuse. Это одна сопоставимая серия
на двух workers, без нового source credit и без заявления общего ускорения проекта.
Числа и границы — в [benchmark](../decomp/experiments/validation-process-123/benchmark.json).
Оптимизация остаётся только в локальном `main`; её публикация запрещена текущим scope.

[Главная](../README.md) · [Актуальный прогресс](../PROGRESS.md) · [Проверки](VALIDATION.md)

Здесь сохранены подробные записи этапов из README на коммите `d70085e`
(9 ноября 2026). Числа и слова «текущий» внутри старых записей относятся к
соответствующим этапам; актуальные итоги находятся только в PROGRESS.md и ledger.
В исходной сводке были отставшие числа вне индекса и полного объёма; они
сохранены как история, правильные текущие значения вынесены в PROGRESS.md.
Сами frozen reports и исходные доказательства не изменялись.

## DS class/program construction — 17 ноября 2026, локально

[Constructors](../decomp/experiments/ds-class-program-construction-20261117/README.md)
добавили2 полных тела /183 indexed instruction bytes с первой компиляции.
Actual class108/program128, ClassKind byte96, unused4-byte class context,
ParentProgram108 и flag6=>clear7 подтверждены. Десять layouts,391 runtime
identity bytes без credit, full constructor CFG/replay и восемь refusals прошли.
Scope class caller now source-through-source; original metadata/RTL и virtual
default initialization остаются. Общий checkpoint и source-edit/runtime pending.

## DS scope class factory — 17 ноября 2026, локально

[Class declaration](../decomp/experiments/ds-scope-factories-20261117/README.md)
добавил85 indexed instruction bytes одним полным телом с первой пробы.
Actual class108/scope104, Byte/Flags ABI, восемь layouts, full CFG/replay и
шесть refusals прошли. Constant161/program122 equal-size drafts отказаны по
регистрам и вынесены из recovered без зачёта; новые перестановки не делались.
Constructor inspection показывает unused4-byte context, а не inheritance
link по имени AParent. Constructor/default initialization/metadata остаются;
общий checkpoint и source-edit/runtime pending.

## DS array virtual lifecycle and text — 17 ноября 2026, локально

[Array virtual increment](../decomp/experiments/ds-array-support-20261117/README.md)
добавил3 полных тела /295 outside-index instruction bytes под original VMT
roots+10/+1C/+20. Pascal source совпал без правок после разрешения дублированного
MAP имени IntToStr: Integer выбран полным29-byte CFG/unique native span.
CreateArray теперь вызывает source Prepare; база completion/constructor уже
source. Девять layouts,659 runtime identity bytes без credit, full CFG/replay
и девять refusals прошли.59 bytes display literals retained0 data credit;
original metadata/RTL/element virtuals остаются. Общий checkpoint и
source-edit/runtime pending.

## DS block declarations — 17 ноября 2026, локально

[Declaration increment](../decomp/experiments/ds-block-declarations-20261117/README.md)
добавил2 полных тела /330 outside-index instruction bytes под independent VMT
roots+3C/+2C. Array reuse/create204 совпал с первой byte probe; variable126
после одной flags-argument correction. Все не-RTL direct callees — accepted
source, включая separately recovered array ctor. Twelve layouts,89 runtime
identity bytes без credit, full CFG/copy/managed cleanup/replay и девять refusals
пройдены. Original metadata/RTL/masks, other declarations/parser остаются;
общий checkpoint и source-edit/runtime pending.

## DS complete array constructor — 17 ноября 2026, локально

[Array construction](../decomp/experiments/ds-array-construction-20261117/README.md)
добавил204 instruction bytes,163 indexed и41 вне индекса. Исторический диапазон
пропускал finally-handler и constructor epilogue; полное владение доведено до
RET20 перед independent ArraySize owner. Одна field-read correction после
начальных204 source bytes прошла полный proof. Name generation и typed base
ctor уже source; original class64/metadata/RTL и virtual Prepare остаются.
Девять layouts,524 runtime ABI identity bytes без credit, неизменная общая
CFG/relocation/FS секция scoped checker и восемь refusals пройдены. Общий
checkpoint и source-edit/runtime pending.

## DS nested block lifetime — 17 ноября 2026, локально

[Scope increment](../decomp/experiments/ds-block-scope-20261117/README.md)
добавил6 тел /341 instruction bytes,204 indexed и137 вне индекса. Native
VMT roots доказывают constructor92/destructor45; ещё четыре indexed owners
покрывают typed factory, notification, NewChild и ChildAt. Typed inheritance
связывает accepted compile-type/list APIs, original class104/list36. Source
frame allocator теперь получает ChildAt из этой партии. Восемь layouts,
445 runtime identity bytes без credit, full CFG/replay и семь refusals прошли.
Ctor factory исправлен по конкретному single-indirection свидетельству;
harness failures и лишняя неизменная компиляция сохранены в measurement.
Metadata/RTL/decl builders остаются; общий checkpoint и source-edit/runtime pending.

## DS watcher construction — 17 ноября 2026, локально

[Constructor increment](../decomp/experiments/ds-watcher-construction-20261117/README.md)
добавил59 indexed instruction bytes одним полным Pascal-телом с первой пробы.
Frame/Block/Line/Column и RET12 подтверждены настоящими типами, independent
native owner и вызовом bridge; plain-EBP constructor profile переиспользован
без изменения. Пройдены full CFG/replay,391 runtime identity bytes без credit,
шесть layouts и семь refusals. Original class/VMT20 и callback lifetime ещё
native; общий checkpoint и source-edit/runtime pending.

## TX64 once-only program markers — 17 ноября 2026, локально

[Entry-state/marker increment](../decomp/experiments/tx64-command-markers-20261117/README.md)
добавил два тела /105 indexed bytes с первой пробы. Claim mutates byte34 once;
program marker validates kind gates then appends kind2 through source buffer.
Fresh full CFG/ABI/replay, пять layout queries, native kind-owner extents и
шесть refusals пройдены. Debug emitter405/405 deferred без зачёта; native
bridge179 complete two-frame CFG/RET16 is ABI evidence only. Shared checkers
не изменялись. Общий checkpoint и source-edit/runtime pending.

## TX64 managed group constructor — 17 ноября 2026, локально

[Constructor increment](../decomp/experiments/tx64-mnemonic-lifetime-20261117/README.md)
добавил одно тело /73 indexed bytes с первой пробы. Source GroupFor теперь
достигает source constructor. Неизменённый strict constructor envelope,
полный CFG/replay, четыре typed-layout queries и семь refusals пройдены.
Полные runtime spans77/14/300 проверены независимо от masked catalog entries;
391 byte даёт ABI identity,0 source credit. Original class factories и metadata
сохранены; общий checkpoint и source-edit/runtime pending.

## TX64 mnemonic-name groups — 17 ноября 2026, локально

[Name-group APIs](../decomp/experiments/tx64-mnemonics-20261117/README.md)
добавили два тела /117 indexed bytes с первой source-пробы: обратный поиск
SameText и создание/регистрацию отсутствующей группы. Fresh class/managed-name
ABI, full CFG/replay, двенадцать layout queries и шесть refusals пройдены.
Resolve132→128 против125 байт deferred без зачёта и дальнейшего перебора.
Нативный Resolve теперь достигает source GroupFor; lifetime и overload data
ещё native. Общий checkpoint и source-edit/runtime pending.

## TX64 command buffer — 17 ноября 2026, локально

[Связанная группа операций](../decomp/experiments/tx64-command-buffer-20261117/README.md)
добавила шесть тел /318 indexed instruction bytes. Пять совпали с первой пробы,
Append после одной коррекции96→93 байта. Native ownership, managed-array RTTI,
реальные57-byte command/25-byte argument types, unchanged A4/A5 full CFG,
полный ABI/replay, десять layout queries и семь corruption refusals пройдены.
Native prologue pass остаётся, но его append/grow/copy зависимости теперь source.
Общий checkpoint и source-edit/runtime pending; retained RTTI/RTL дают0 credit.

## TX64 program preparation — исследование, без зачёта

[705-байтовый проход](../decomp/experiments/tx64-program-prepare-20261117/README.md)
разобран статически, две source-пробы705/706 байт не прошли строгий proof.
Черновики вынесены из recovered; установленных исходников и прироста ledger нет.
Сохранены native ownership/CFG/callee witnesses, обе причины отказа и полный
финальный архив. Существующий A4/A5 copy checker переиспользован без изменения.
Следующий связанный участок — массив команд, вставка, валидация и копирование.

## TX64 scalar widths и address reset — 17 ноября 2026, локально

[Width/address support](../decomp/experiments/tx64-widths-20261117/README.md)
добавил четыре тела /220 полных байт с первой Pascal-пробы:192 байта
индексированных инструкций и28 байт генерируемой inline jump-table data вне
индекса. Таблица входит в размер одного тела и не зачтена повторно.
Native-only ownership до пробы, unchanged strict dense-case profile,
полный CFG/ABI/replay, семь layout queries и восемь corruption refusals пройдены.
Исходная signed word-threshold проверка в unsigned режиме сохранена.
Общий checkpoint и source-edit/runtime pending.

## TX64 operand normalization — 17 ноября 2026, локально

[Packed operand increment](../decomp/experiments/tx64-operands-20261117/README.md)
добавил одно полное тело /74 indexed code bytes с первой Pascal-пробы.
Проверены25-byte operand /2-byte register layouts, девять real-type queries,
полный CFG/ABI/replay, ownership и пять corruption refusals. Selector после
одной коррекции994 против989 байт отложен без зачёта. Общий checkpoint и
source-edit/runtime pending.

## TX64 nested block frames — 17 ноября 2026, локально

[Вложенный обход](../decomp/experiments/tx64-frames-20261117/README.md)
добавил одно тело /138 indexed code bytes. Первая Pascal-формулировка совпала.
Подтверждены реальные hidden-static-link ABI, forward recursion, virtual size
и address assignment slots, полный CFG/replay и пять corruption refusals.
Внешний проход после одной коррекции остался 314 против316 байт: deferred,
не установлен и не засчитан. Общий checkpoint и source-edit/runtime pending.

## TX64 Grow и catch tail — 17 ноября 2026, локально

[Stream-growth increment](../decomp/experiments/ds-stream-growth-20261117/README.md)
добавил одно полное тело /70 байт: 60 indexed и10 независимо доказанных байт
SEH tail. Первая Pascal-проба совпала без коррекции. Unchanged empty-except
profile, fresh runtime ABI identities, full CFG/replay, три layout checks и
шесть corruption refusals пройдены. Byte writer теперь достигает source Grow,
а тот — source ResizeCode. Исходный guard Position и swallowed exceptions
сохранены. Общий checkpoint и source-edit/runtime pending.

## TX64 prepared-state output — 17 ноября 2026, локально

[Партия x86 emission](../decomp/experiments/tx64-encoding-20261117/README.md)
добавила пять тел /785 indexed code bytes: полный проход вывода подготовленной
инструкции, reset state и три clearers. Свежие строгие proofs, ownership,
16 layout checks и пять targeted refusals пройдены. Добавлен exact retained-cell
admission перед неизменённым общим prove_body; замороженные checkers сохранены.
Packing-кандидаты не совпали и не засчитаны. Общий checkpoint и source-edit/runtime pending.

## ds executable buffers — 17 ноября 2026, локально

[Партия владения буфером](../decomp/experiments/ds-code-buffer-20261117/README.md)
добавила четыре тела /243 полных байта кода: 152 indexed и91 вне индекса.
Восстановлены cache flush/protection, release, resize и shared VMT+54 setter.
Внеиндексный setter установлен независимо по четырём VMT witnesses и полному
CFG; переучёта уже принятого protection-policy helper нет. Свежие строгие
proofs, Win32 import identities, четыре layout checks и пять targeted refusals
пройдены. Native empty-install flow с неинициализированными locals сохранён;
source-edit/runtime и общий EXE checkpoint нового дерева pending.

## ds token consumption — 17 ноября 2026, локально

[Следующая связанная партия](../decomp/experiments/ds-token-consumption-20261117/README.md)
добавила четыре установленных Pascal-тела /122 indexed code bytes: matching,
consume и token factory с original TDSToken metadata. Свежие строгие proofs,
ownership и пять targeted refusals пройдены. Отдельная полная 35-байтовая
identity SameText не даёт source credit её ASM-реализации. Scanner SkipTrivia
после двух проб не совпал и исключён. Общий EXE checkpoint и source-edit/runtime pending.

## TX64 fixups и linker passes — 17 ноября 2026, локально

[Первая связанная партия](../decomp/experiments/tx64-linker-20261117/README.md)
добавила восемь уникальных установленных Pascal-тел /404 indexed code bytes.
Восстановлены запись fixup, пять обратных linker passes и два вызова виртуальных
методов программы. Пройдены свежие Pascal/MAP/full CFG/ABI/relocation/replay,
ownership, 12 layout checks и пять targeted corruption refusals. Данных и
outside-index bytes нет. Relocation и program lookup не совпали и отложены;
их статический разбор не засчитан. Общий EXE checkpoint нового дерева,
source-edit и runtime pending. Работа продолжается; публикация не поручена.

## CajScript / Innerfuse / RemObjects Pascal Script — 17 ноября 2026, локально

[Исследование происхождения скриптового движка](../decomp/experiments/pascal-script-lineage-20261117/README.md)
сопоставило 16 наборов исходников IFPS2, IFPS3 и RemObjects, включая 2013–2015,
и восемь редких маркеров по 863 Git-коммитам / 1201 уникальному Pascal/include blob.
Шесть свежих D7 source-проб скомпилированы; ещё две завершили DCC32 с 0xC0000005
без диагностики. Совпадений характерных классов, units и строк не найдено.
Буквальные тела 4–7 байт и общие structural-формы не устанавливают происхождение;
source credit — 0. Шесть ZIP replay из Web Archive не прошли SHA1/CDX и явно
ограничены исследовательским сравнением без удостоверенной vendor identity.
Самостоятельные исходники CajScript 1.0 не получены. DLL/игра не запускались;
native image, checkers, installed sources и ledger не изменены.

## Диагностический EXE/DLL-кандидат — 17 ноября 2026

В отдельной диагностической ветке собран [native-кандидат](../decomp/diagnostics/native/README.md):
41 перехват загрузчика и компилятора, VEH без подавления исключений, сохранение
наблюдений и offline file/line/source report. Привязка скриптов остаётся anchor.
Свежая компиляция/строгий CFG-relocation-replay повторно подтвердила 26 ранее
принятых Pascal-тел / 1669 байт; для них сохранены 122 диапазона строк D7 MAP.
12 новых host/static-тестов и 55 проверок совместимости прошли. Запуска игры,
DLL и native runtime-проб не было; первая проверка startup/hooks/аварийного
сохранения остаётся runtime pending. Две попытки нового точного восстановления
операций command copy отложены после несовпадения. Новый source credit — 0;
recovered manifest, ledger, установленные исходники и main не изменялись.

## Геометрия, сеть и SynEdit word wrap — 17 ноября 2026, локально

В основной mixed-проект установлены 29 оригинальных Pascal-тел /2 139 уникальных
индексированных байта: [GLScene math](../decomp/experiments/geometry-more-20261117/README.md)
22 тела /991 байт, [сеть](../decomp/experiments/network-more-20261117/README.md)
2 тела /413 байт и 24 cleanup байта вне старого индекса,
[SynEdit word wrap](../decomp/experiments/synedit-wordwrap-more-20261117/README.md)
5 тел /735 байт. Для каждого объёма сохранены свежая Pascal-компиляция, MAP,
полный CFG, проверка ABI/владения, строгие relocation и exact replay. SynEdit
использует неизменённый исходный carrier; constructor остаётся native-границей.

Локальный ledger: 11 006 тел /1 119 355 indexed и 1 138 440 полных байт,
в том числе 19 085 вне старого индекса. Физическое покрытие всего файла
1 133 618 /5 768 048 байт (19,653407877%). Полный EXE checkpoint исходного
HEAD `943ce2f3` прошёл с точным совпадением всего файла и проверкой ledger.
Подсистемы остаются смешанными: native helpers, class/data ownership,
framework и runtime-сервисы ещё нужны.
Source-edit и поведение новой партии не проверялись. Исходники в origin не
публиковались по указанию пользователя; shared coordination claims разрешены.

## Синхронизация локального main с origin — 16 ноября 2026

В локальный main слиты 15 входящих commits до `3fc463bd`; все четыре локальные
партии /378 тел сохранены. Единственный текстовый конфликт в истории разрешён
с сохранением обеих записей. Входящий discovery catalog был привязан к ledger
до этих партий. Новый [адаптер каталога](../decomp/experiments/native-index-integration-20261116/README.md)
воспроизводит исторический каталог побайтово и добавляет текущих принятых
владельцев с проверкой сохранности старых интервалов, assignments и отсутствия
пересечений. Frozen audit reports не переписываются; новых source bytes нет.

Пройдены 8 тестов CLI/интеграции каталога, детерминированная регенерация,
`preflight` и `ledger --check`. Каталог содержит 10 700 принятых владельцев и
4 941 оставшийся discovery candidate. Исходники основного EXE, manifest,
ledger, toolchain и fixed native index относительно полного checkpoint не
менялись: повторная сборка и runtime не запускались. Это локальная интеграция;
публикация main в origin не выполнялась.


## Предпосылки диагностики скриптов — 16 ноября 2026, локально

В основной проект интегрированы 26 точных Pascal-тел /1 581 indexed byte и88
байт вне фиксированного индекса. Восстановлены сохранение source/token locations,
регистрация IDSDebugger, filename markers объединённого исходника, запись
symbol/code-offset, назначение адреса символа, форматирование ошибок и финализация
линкера. Все тела получили свежие Pascal/MAP/полные CFG/finally/ABI/relocation/
replay proofs; 42 compile-only layout checks и targeted rejection checks.

Установлена прямая связь symbol → buffer+offset → assigned address. Debug hooks
передают block/frame/line/column; общий обратный PC → функция → исходный файл/строка
и stack walker не восстановлены. Пять emitter/bridge drafts отклонены строгим
proof и не установлены. Native metadata/loader/encoder/relocator/unwinding остаются.
Игра, generated DLL и runtime fixtures не запускались; новая диагностика не добавлена.

Upstream 89952c67 интегрирован с сохранением трёх прежних локальных партий и
всех исторических proofs. Ledger: 10 700 тел /1 103 506 indexed bytes;
основной проект содержит 10 620 тел. В новой метрике всего EXE установленный Pascal
и исходные данные дают 1 117 745 /5 768 048 байт =19,378219460%.

Общий checkpoint исходников `b8c1e730dac4` завершён: все четыре новых
verifier прошли в отдельных snapshots; прежние 10 322 ledger entries и их входы
сохранены; полный EXE побайтово равен baseline, SHA-256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`. Новые diagnostics proofs включают
26 тел /1 669 полных байт, 42 layout checks и 37 проверенных native boundaries.
Повторный запуск исторических suites не заявляется; runtime/source-edit остаются pending.

Проверка выявила ранее локальную неоднозначность CODE/DATA имени SysUtils.Format:
версионированный [integration adapter](../decomp/experiments/script-diagnostics-integration-20261116/README.md)
сохраняет все исходники и frozen proofs, проверяет явный compiled VA и два точных
представления LF/CRLF текстовых identity maps. Стандартный full-image guard также
обнаружил три generated JPEG sidecars; итоговый checkpoint использует существующий
`network-sockets-20261115/checkpoint.py`, архивирующий только эти outputs при полном
сохранении входов. Checkers не ослаблены. Итоговые evidence и команды сохранены в
`.local/script-diagnostics/delivery-validation.json` и указанном там validation snapshot.
Публикация main не выполнялась. Подробности: [API и механизм](../decomp/recovered/pascal-script-diagnostics/README.md).

## RTL без VCL — 16 ноября 2026, только локально

По поручению восстановить ещё 10 000–15 000 indexed bytes вне VCL добавлена
партия **117 Pascal-тел /10 151 indexed bytes** и 472 байта cleanup вне индекса:
Classes 91 /8 059, SysUtils 24 /1 678, TypInfo 2 /414. Это проверка и подключение
существующих RTL-реализаций, а не заново написанная игровая логика. Новый DPR
удерживает дополнительные API; исходные `.pas` в `pascal-fast-rtl-123` не изменены.
Исходники и ранее установленные слои VCL также не изменены.

Свежая компиляция, MAP ownership, полный CFG, ABI, relocation и exact replay
прошли проверку. Полные интервалы сверены с native owners, Pascal/DCU-слоями и
ledger. Из предварительной партии исключены 12 тел /350 байт, уже установленных
через DCU. ASM, aliases, заглушки и retention scaffolding не засчитаны.
Ненужные reservations освобождены; выбранные полные интервалы защищены claim.

Локальный итог: 10 519 тел /1 085 948 indexed bytes = 36,231382150%; в основной
сборке 10 439 тел. Preflight сохранил все прежние слои и ledger entries.
Работа **не отправлена в origin**. Общий full-EXE checkpoint, source-edit
и runtime остаются pending; старый checkpoint не подтверждает изменённое дерево.
См. [API, ownership и команды](../decomp/experiments/rtl-core-20261116/README.md).

## Controls и ComCtrls — 16 ноября 2026, только локально

По поручению «pull origin, recover next 15k–20k bytes, do not push» origin повторно
синхронизирован: новых commits после `1d70c40` нет. Предыдущая локальная партия
`72cb509` сохранена. Remote accepted ledger, локальный ledger и shared claims
исключены из выбора. Новая партия: **Controls 86 тел /9 017 indexed bytes** и
**ComCtrls 78 /8 500**; всего **164 тела /17 517 indexed bytes**, плюс 48 байт
вне индекса. Исходный carrier `pascal-vcl-142` переиспользован без изменения.

Свежая компиляция настоящего Pascal, MAP ownership, полный CFG, ABI, relocation,
exact replay и interval ownership прошли строгую проверку. Один кандидат
`Controls.TControl.SendCancelMode` /46 байт отложен из-за незамкнутой ABI-границы
с `Forms.TCustomForm.SendCancelMode`; checker не ослаблен, зачёта нет.

Локальный итог: 10 402 тела /1 075 797 indexed bytes = 35,892705933%; в основной
сборке 10 322 тела. Обе локальные партии **не отправлены в origin**. Общий EXE
checkpoint, source-edit demonstration и window/game runtime остаются pending.
См. [API, ownership и команды](../decomp/experiments/vcl-controls-20261116/README.md).

## Grids и masked-input — 16 ноября 2026, только локально

По поручению «pull origin, recover next 10k–15k bytes, do not push» локальный main
обновлён fast-forward до `1d70c40`. Remote accepted ledger и shared claims
исключены до новой работы. Из исходного VCL carrier выбрана связанная партия:
**Grids 54 тела /7 267 indexed bytes**, **Mask 17 /3 434**; всего
**71 тело /10 701 indexed bytes**, плюс 213 отдельно учтённых байт вне индекса.

Настоящие исходные Pascal, MAP lines, полный CFG, ABI, relocation и exact replay
прошли свежую проверку; выбранная группа замкнута без установки прочих кандидатов.
Новая запись `project.json` дополняет существующий manifest; preflight подтвердил
сохранность 10 167 прежних ledger entries и отсутствие interval overlaps.
Исторические исходники, checkers и frozen reports не изменены. Оригинальный
`pascal-vcl-142` переиспользован без новой копии исходников.

Локальный итог: 10 238 тел /1 058 280 indexed bytes = 35,308271760%; в основной
сборке 10 158 тел. Эта партия **не отправлена в origin**. Неиспользованные
назначения освобождены, 71 готовый интервал оставлен под local-ready shared claim.
Общий full EXE checkpoint отложен до разрешённого интеграционного окна;
source-edit demonstration и window/game runtime остаются pending.
См. [API, ownership и команды](../decomp/experiments/vcl-grid-mask-20261116/README.md).
## Уточнение неизвестных областей — 16 ноября 2026

Два Terra выполнили [дополнительный проход](../decomp/experiments/native-index-completion-20261116/README.md).
Разобраны остальные 2 953 известных входа: 2 758 замкнутых CFG-кандидатов,
одно новое предложение с прямым вызовом, 17 условных, 2 935 deferred.
Новых принятых владельцев нет. Суммарно ограниченный анализ прошли все 4 943
известных адреса; это не доказательство полноты списка функций.

В неизвестных областях ограничены 1 114 имён gl/wgl /22 759 байт с проверенными
ссылками из кода и 3 байта начала функции по VMT. Остаются 1 368 780 неизвестных
байт. Обновлены рабочий каталог и поиск `catalog --regions`; source credit и
исполняемые входы не изменены. Полная сборка и старые suites не повторялись.
При показании 6% остатка usage новые исследования остановлены для сохранения
порученного резерва 5%; полнота индекса остаётся открытой задачей.

## Рабочий индекс v2 и отбор внеиндексного кода — 16 ноября 2026

Два параллельных Terra подготовили [рабочий индекс и команду поиска](../decomp/experiments/native-index-expansion-20261116/README.md).
В одном каталоге 27 382 VA: прежние 22 368 roots, 71 дополнительный принятый
root и 4 943 внеиндексных кандидата. Все 10 322 accepted entries доступны с
полными интервалами; расширение владельцев учитывает 18 240 ранее пропущенных
байт у 638 roots. Предложения для 27 новых тел, 1 122 условных кандидата,
841 отложенный адрес и прочие неограниченные входы имеют явные статусы.

`python tools/recovery.py catalog` стал исходной точкой отбора. Предложенные
границы отделены от доказанных и не дают права установки или source credit.
Исторический native index, ledger, proofs и исполняемые входы не изменены;
18,6714% всего EXE остаются прежними. Проверены генерация/согласованность нового
индекса и реальная команда поиска; прежние компиляции и полный EXE не повторялись.

## Полный учёт EXE и замена метрики — 16 ноября 2026

После публикации Terra в `b61c80f` выполнен
[подробный аудит](../decomp/experiments/native-index-audit-20261116/README.md).
Все 5 768 048 байт файла разделены на 75 715 непересекающихся интервалов;
основной процент теперь **1 076 974 /5 768 048 = 18,671377215%** исходных байтов
основного пути сборки. 80 принятых экспериментальных тел /4 826 байт отделены
от установленного кода. BSS/TLS в памяти учтены отдельно от файла.

Собраны 74 559 наблюдений IDR/metadata/VMT, выявлены 4 943 внеиндексных адреса-
кандидата. Для 1 990 выполнен аудит границ: 27 предложений /1 221 байт,
1 122 условных кандидата /158 994 байта, 841 отложен. Старый индекс не заменялся
автоматически, новые исходники не засчитывались. Полный учёт пространства
не объявлен полным распознаванием кода/данных или готовностью игры.

Каталог источников охватывает 245 установленных слоёв, 3 347 файлов и 25
документированных строк готовности. Исторические proofs и исполняемые входы
сохранены; повторные компиляции, полная сборка и игровые тесты для этого аудита
не назначались. Использован уже опубликованный точный EXE checkpoint Terra.

## Общий checkpoint Terra и смена приоритета — 16 ноября 2026

Три параллельных GPT-6.1 Terra в отдельных клонах подготовили **155 новых тел /
15 977 indexed bytes и 82 байта вне индекса**. RTL: 8/723; VCL: 107/11 608;
Dialogs/Graphics: 40/3 646. Исходная точка 6a4347e: 10 167 тел /1 047 579 indexed
bytes; новый итог **10 322 /1 063 556 = 35,484299316%**. Это разные семейства и
не контролируемый сравнительный benchmark моделей. Скорость 1.5x интерфейсом
агентов не задавалась.

Каждая партия получила свежие Pascal/MAP/полный CFG, ABI, relocation/replay и
ownership proofs. Прежние неизменные suites не повторялись; общий публикационный
checkpoint проверяет сохранность входов, ledger и один актуальный полный EXE.
Source-edit/runtime стадии новых партий pending. Рабочие интервалы FG и
других участников исключались при отборе; их claims не менялись.

По новому поручению восстановление остановлено на этой общей партии. Следующий
приоритет — подробная инвентаризация и аудит полноты индекса, включая пропущенные
сетевые entry и другие внеиндексные кандидаты. Старый знаменатель не изменён.

## VCL controls — 16 ноября 2026

Добавлены **27 оригинальных Pascal-тел / 2 371 indexed byte** в StdCtrls,
Buttons, ExtCtrls, Grids и Themes. Свежие компиляция и строгие
Pascal/MAP/CFG/ABI/relocation/replay proofs проверяют установленные интервалы.
Именованные native зависимости остаются без source credit; редактирование и
поведение не проверялись. [Граница API и воспроизведение](../decomp/experiments/terra-vcl-20261116-c/GUIDE.md).

## Forms, Controls and ComCtrls — 16 ноября 2026

Добавлены **78 оригинальных Pascal-тел / 8 064 indexed bytes** и **27 байт
вне индекса**. Свежая компиляция и строгие Pascal/MAP/CFG/ABI/relocation/replay
proofs проверяют установленные интервалы. Именованные native зависимости
остаются без source credit; проверки редактирования и поведения остаются pending.
[Граница API и воспроизведение](../decomp/experiments/terra-vcl-20261116-b/GUIDE.md).

## Forms hint activation — 16 ноября 2026

Добавлены два оригинальных Pascal-тела Forms, **1 173 indexed bytes** и
**14 байт вне индекса**. Свежие компиляция, MAP, CFG, ABI, relocation и
replay proof охватывают целые тела. Независимо названные native вызовы
остаются границами без повторного зачёта; GUI runtime и проверка правки
остаются pending. [Руководство и воспроизведение](../decomp/experiments/terra-vcl-20261116/GUIDE.md).

## Соседние callbacks state machine — 16 ноября 2026

Четыре операции поиска объектной state machine и состояний включены в основную
сборку: **4 тела / 257 уникальных индексированных байт**. Свежие Pascal/MAP/CFG,
точный replay и проверка владения прошли. Native lookup/объекты/VMT остаются
границами; поведение правки в игре пока не проверялось. Два конструктора
состояний отложены до отдельного разбора владения. Локальный ledger:
**10 562 тела / 1 075 393 байта = 35,879226947%**.
[Доказательство и границы](../decomp/experiments/state-machine-neighbor-api-20261116/README.md).

## Итерация библиотеки state machine — 16 ноября 2026

Четыре callback тела compile, flush, load и reload включены в основную сборку:
**4 тела / 650 уникальных индексированных байт**. Свежие Pascal/MAP/CFG/ABI,
точный replay и проверка владения интервалами прошли. Коллекция, VMT состояний
и global update остаются native границами; поведение правки в игре пока не
проверялось. Локальный ledger: **10 403 тела / 1 059 159 байт = 35,337598565%**.
[Доказательство и границы](../decomp/experiments/state-machine-library-iteration-20261116/README.md).

## Треки и динамический туман камеры — 16 ноября 2026

Четыре операции поиска и изменения треков и четыре setter callback динамического
тумана включены в основную сборку: **8 тел / 331 уникальный индексированный байт**.
Свежие Pascal/MAP/CFG/ABI/link replay proofs и `camera_contract.py` (105 проверок)
прошли. Объекты остаются borrowed views, поиск и изменение треков — native
границы. Поведение правок в игре пока не проверялось. Локальный ledger:
**10 399 тел / 1 058 509 байт = 35,315912077%**.
[Доказательство и границы](../decomp/experiments/camera-track-fog-extras-20261116/README.md).

## Эластичность камеры — 16 ноября 2026

Пятнадцать script callbacks для расстояния, raycast, факторов движения и
вращения, целевого угла, расстояния и объекта включены в основную сборку:
**15 тел / 503 уникальных индексированных байта**. Свежие
Pascal/MAP/CFG/ABI/link replay proofs и `camera_contract.py` (105 проверок)
прошли. Native менеджер, проверка game object handle и методы камеры остаются
границами; классы являются borrowed views. Поведение правки в игре пока не
проверялось. Локальный ledger: **10 391 тело / 1 058 178 байт =
35,304868650%**. [Доказательство и границы](../decomp/experiments/camera-elastic-api-20261116/README.md).

## Записи LAN client — 16 ноября 2026

Шесть script callbacks для чтения metadata клиента и изменения имени игрока
включены в основную сборку: **6 тел / 529 уникальных индексированных байт**.
Свежий Pascal/MAP/CFG/ABI/link replay proof прошёл. Менеджер и записи остаются
borrowed native-owned объектами; count и item lookup остаются native boundaries.
Поиск индекса по ID (`00685664`) отложен после исходного probe и одного
целевого исправления цикла; его 72 байта не засчитаны и claim освобождён.
Поведение правки сети в игре не проверялось. Локальный ledger: **10 376 тел /
1 057 675 байт = 35,288086645%**.
[Доказательство и границы](../decomp/experiments/lan-client-records-20261116/README.md).

## API сглаживания треков камеры — 16 ноября 2026

Шесть script callbacks чтения и изменения флага smooth и двух времён движения
включены в основную сборку: **6 тел / 335 уникальных индексированных байт**.
Свежий Pascal/MAP/CFG/ABI/link replay proof прошёл, как и `camera_contract.py`
(105 проверок). Объекты остаются borrowed views; поиск трека и методы времени
пока native boundaries. При существующем менеджере и отсутствующем треке три
getter сохраняют исходный неопределённый результат. Поведение правки в игре
пока не проверено. Локальный ledger: **10 370 тел / 1 057 146 байт =
35,270437180%**. [Доказательство и границы](../decomp/experiments/camera-track-smooth-api-20261116/README.md).

## Сглаживание треков камеры — 16 ноября 2026

Пять script setters step, interval и acceleration named track включены в
основную сборку: **5 тел /229 unique indexed bytes**. Свежие
Pascal/MAP/CFG/ABI/link replay proofs и `camera_contract.py` (105 layout
checks) прошли. Native lookup и lifetime остались границами; четыре callback
предполагают, что named track существует. Локальный ledger: **10 364 тела
/1 056 811 indexed bytes = 35,259260297%**. Поведение правки не проверялось.
[Доказательства и границы](../decomp/experiments/camera-track-smoothing-20261116/README.md).

## Список треков камеры — 16 ноября 2026

Четыре script callbacks очистки, удаления, подсчёта и добавления треков
включены в основную сборку: **4 тела /155 unique indexed bytes**. Свежие
Pascal/MAP/CFG/ABI/link replay proofs и `camera_contract.py` (105 layout
checks) прошли. Native manager и list methods остались границами. При nil
manager исходный `GetCameraTrackListCount` имеет неопределённый результат;
эта ветка сохранена без выдуманного нуля. Локальный ledger: **10 359 тел
/1 056 582 indexed bytes = 35,251619981%**. Поведение правки не проверялось.
[Доказательства и границы](../decomp/experiments/camera-track-list-20261116/README.md).

## Треки и движение камеры — 16 ноября 2026

Пять script callbacks текущего индекса трека, enable списка треков и флага
движения камеры включены в основную сборку: **5 тел /168 unique indexed bytes**.
Свежие Pascal/MAP/CFG/ABI/link replay proofs и `camera_contract.py` (105 layout
checks) прошли. Native manager lookup и setters остаются границами. Локальный
ledger: **10 355 тел /1 056 427 indexed bytes = 35,246448587%**. Поведение
правки в игре пока не проверялось.
[Доказательства и границы](../decomp/experiments/camera-track-controls-20261116/README.md).

## Управление камерой и колесо мыши — 16 ноября 2026

Тринадцать script callbacks progress, wheel flags, mouse speed/factor,
handles и event distance включены в основную сборку: **13 тел /303 unique
indexed bytes**. Свежие Pascal/MAP/CFG/ABI/link replay proofs и
`camera_contract.py` (105 layout checks) прошли. Native lookup и setters
остались явными границами; `SetCameraEventWheelDelta` не зачтён после
несовпадения машинного тела. Локальный ledger: **10 350 тел /1 056 259 indexed
bytes = 35,240843464%**. Поведение правки в игре пока не проверялось.
[Доказательства и границы](../decomp/experiments/camera-controls-20261116/README.md).

## Движение камеры к метке — 16 ноября 2026

Десять script callbacks скорости, режимов маркера и autoraycast включены в
основную сборку: **10 тел /392 unique indexed bytes**. Свежие
Pascal/MAP/CFG/ABI/link replay proofs и `camera_contract.py` прошли. Native
setters и manager lookup остались явными границами. Локальный ledger:
**10 337 тел /1 055 956 indexed bytes = 35,230734224%**. Полный EXE и edited
behavior ожидают агрегатной проверки.
[Доказательства и границы](../decomp/experiments/camera-mark-20261116/README.md).

## Фокус, масштаб и frustum камеры — 16 ноября 2026

Пять script callbacks focal length, scene scale и frustum quadrangle включены
в основную сборку: **5 тел /400 unique indexed bytes**. Свежие
Pascal/MAP/CFG/ABI/link replay proofs и `camera_contract.py` прошли. Native
scene setters и manager lookup остались явными границами. Локальный ledger:
**10 327 тел /1 055 564 indexed bytes = 35,217655604%**. Полный EXE и edited
behavior ожидают агрегатной проверки.
[Доказательства и границы](../decomp/experiments/camera-focal-scene-20261116/README.md).

## Параметры ограничений и вращения камеры — 16 ноября 2026

Четыре script callbacks копирования параметров ограничений и свободного
вращения включены в основную сборку: **4 тела /468 unique indexed bytes**.
Свежие Pascal/MAP/CFG/ABI/link replay proofs и `camera_contract.py` прошли.
Native restrict setter и manager lookup остались явными границами. Локальный
ledger: **10 322 тела /1 055 164 indexed bytes = 35,204310073%**. Полный EXE
и edited behavior ожидают агрегатной проверки.
[Доказательства и границы](../decomp/experiments/camera-info-records-20261116/README.md).

## Глубина резкости игровой камеры — 16 ноября 2026

Четыре script callbacks чтения/изменения depth of view и dynamic DOF включены
в основную сборку: **4 тела /105 unique indexed bytes**. Свежие
Pascal/MAP/CFG/ABI/link replay proofs и `camera_contract.py` прошли. Native
depth setter и manager lookup остаются явными границами. Локальный ledger:
**10 318 тел /1 054 696 indexed bytes = 35,188695801%**. Полный EXE и
edited behavior ожидают агрегатной проверки.
[Доказательства и границы](../decomp/experiments/camera-depth-dof-20261116/README.md).

## Скалярные свойства игровой камеры — 16 ноября 2026

Восемь script callbacks чтения и изменения свойств камеры включены в основную
сборку: **8 тел /202 unique indexed bytes**. Свежие Pascal/MAP/CFG/ABI/link
replay proofs и `camera_contract.py` прошли. Native manager lookup и bounded
setter остались явными границами. Локальный ledger: **10 314 тел /1 054 591
indexed bytes = 35,185192599%**. Полный EXE и edited behavior ожидают
агрегатной проверки.
[Доказательства и границы](../decomp/experiments/camera-scalars-a-20261116/README.md).

## Направления игровой камеры — 16 ноября 2026

Четыре `stdcall` script callbacks left/right/forward/backward включены в
основную сборку: **4 тела /230 unique indexed bytes**. Свежие
Pascal/MAP/CFG/ABI/link replay proofs и `camera_contract.py` прошли. Native
root и camera-manager lookup остались явными заимствованными границами.
Локальный ledger: **10 306 тел /1 054 389 indexed bytes = 35,178453106%**.
Полный EXE и edited behavior ожидают агрегатной проверки.
[Доказательства и границы](../decomp/experiments/camera-directions-20261116/README.md).

## LAN выборки и параметры socket — 16 ноября 2026

Пять Pascal script callbacks для выборки чатов, кланов, участников и чтения
socket host/port включены в основную сборку: **5 тел /157 unique indexed bytes**.
Свежие Pascal/MAP/CFG/ABI/link replay proofs прошли. Native public server
остаётся владельцем данных. Локальный ledger: **10 302 тела /1 054 159 indexed
bytes = 35,170779426%**. Полный EXE и edited behavior ожидают агрегатной
проверки. [Доказательства и границы](../decomp/experiments/lan-select-20261116/README.md).

## Raycast и отсечение игровых объектов — 16 ноября 2026

Пять Pascal callback-тел управления native frame-changed callback, TLF и
проверки volume clipping включены в основную сборку: **5 тел /450 unique
indexed bytes**. Свежие Pascal/MAP/CFG/ABI/link replay proofs прошли. Native
объекты и world lookup остаются borrowed границами без source credit. Локальный
ledger: **10 297 тел /1 054 002 indexed bytes = 35,165541305%**. Соседняя
root-handle функция со static link оставлена для отдельного ABI исследования.
Полный EXE и edited behavior ожидают агрегатной проверки.
[Доказательства и границы](../decomp/experiments/game-object-raycast-20261116/README.md).

## Звуковые потоки и fade — 16 ноября 2026

Два script callback-тела для поиска/создания ambient thread и fade звука
включены в основную сборку: **2 тела /117 unique indexed bytes**. Свежие
Pascal/MAP/CFG/ABI/link replay proofs прошли. Native ambient manager и sound
handle остаются borrowed границами без source credit. Локальный ledger:
**10 292 тела /1 053 552 indexed bytes = 35,150527582%**. Соседние sound-list
и ambient fade callbacks отложены после точного probe из-за register allocation;
их claim освобождён. Полный EXE и edited behavior ожидают агрегатной проверки.
[Доказательства и границы](../decomp/experiments/snd-ambient-20261116/README.md).

## Игровая синхронизация записи — 16 ноября 2026

Восемь Pascal callback-тел выбора переменной, состояния и контекста по handle
включены в основную сборку: **8 тел /499 unique indexed bytes**. Свежие
Pascal/MAP/CFG/ABI/link replay proofs прошли. Native lookup, validators и
record manager остаются границами borrowed views без source credit. Локальный
ledger: **10 290 тел /1 053 435 indexed bytes = 35,146624014%**. Полный EXE и
edited behavior ожидают агрегатной проверки.
[Доказательства и границы](../decomp/experiments/game-record-sync-20261116/README.md).

## Клиенты публичного LAN-сервера — 16 ноября 2026

Тринадцать Pascal callback-тел поиска клиента и ID-обёрток статистики включены в
основную сборку: **13 тел /390 unique indexed bytes**. Свежие
Pascal/MAP/CFG/ABI/link replay proofs прошли. Native readiness и by-index
getter остаются границами без source credit. Четыре числовых by-index getter
отложены из-за отдельного try/except handler; их claims освобождены.
Локальный ledger: **10 282 тела /1 052 936 indexed bytes = 35,129975464%**.
Полный EXE и edited behavior ожидают агрегатной проверки.
[Доказательства и границы](../decomp/experiments/game-lan-client-20261116/README.md).

## Выгрузка и запросы игровых звуков — 16 ноября 2026

Пять Pascal callback-тел для sound source, библиотеки и ambient-потоков включены в
основную сборку: **5 тел /591 unique indexed bytes**. Свежие Pascal/MAP/CFG/ABI/link
replay proofs прошли. Native методы остаются границами borrowed views без source
credit. Предзагрузка целой библиотеки и ambient-потоков отложена из-за различий
регистрового распределения; их claims освобождены. Локальный ledger:
**10 269 тел /1 052 546 indexed bytes = 35,116963571%**. Полный EXE и edited
behavior ожидают агрегатной проверки.
[Доказательства и границы](../decomp/experiments/game-sound-unload-20261116/README.md).

## Векторы и сортировка script-массива — 16 ноября 2026

Четыре Pascal callback-тела для чтения/pop affine-vector и разворота/сортировки
integer массива включены в основную сборку: **4 тела /624 unique indexed bytes**.
Свежий Pascal/MAP/CFG/ABI/link replay proof прошёл. Push и indexed set
отложены из-за порядка вычисления адреса вектора; их claims освобождены.
Локальный ledger: **10 264 тела /1 051 955 indexed bytes = 35,097245549%**.
Полный EXE и изменённое поведение остаются непроверенными.
[Доказательства и границы](../decomp/experiments/game-array-vectors-20261116/README.md).

## Операции игровых script-массивов — 16 ноября 2026

Семь Pascal callback-тел для integer/affine-vector массивов включены в
основную сборку: **7 тел /404 unique indexed bytes**. Свежий
Pascal/MAP/CFG/ABI/link replay proof прошёл. Два соседа отложены из-за
порядка загрузки EBX/ESI; их claims освобождены. Локальный ledger:
**10 260 тел /1 051 331 indexed bytes = 35,076426521%**. Полный EXE и
изменённое поведение остаются непроверенными.
[Доказательства и границы](../decomp/experiments/game-script-arrays-20261116/README.md).

## Режимы звукового менеджера — 16 ноября 2026

Два Pascal callback-тела чтения mute/pause режима пяти групп включены в
основную сборку: **2 тела /570 unique indexed bytes**. Свежий
Pascal/MAP/CFG/ABI/link replay proof прошёл. Два setter-кандидата отложены
из-за несовпадения сохранения EBX; их claims освобождены. Локальный ledger:
**10 253 тела /1 050 927 indexed bytes = 35,062947534%**. Полный EXE и
изменённое поведение остаются непроверенными.
[Доказательства и границы](../decomp/experiments/game-sound-modes-20261116/README.md).

## Сервисы ambient sound handle — 16 ноября 2026

Два Pascal callback-тела поиска ambient thread и выбора активного звука по
имени включены в основную сборку: **2 тела /97 unique indexed bytes**. Свежий
Pascal/MAP/CFG/ABI/link replay proof прошёл. Четыре соседних кандидата
отложены из-за несовпадения регистровой формы; их claims освобождены.
Локальный ledger: **10 251 тело /1 050 357 indexed bytes = 35,043930152%**.
Полный EXE и изменённое поведение остаются непроверенными.
[Доказательства и границы](../decomp/experiments/game-ambient-handles-20261116/README.md).

## Коэффициенты звукового менеджера — 16 ноября 2026

Четыре Pascal callback-тела для высоты и масштаба звукового менеджера включены
в основную сборку: **4 тела /116 unique indexed bytes**. Свежий
Pascal/MAP/CFG/ABI/link replay proof прошёл. Borrowed root/submanager/sound
manager остаются native-owned, native методы не получают source credit.
Локальный ledger: **10 249 тел /1 050 260 indexed bytes = 35,040693861%**.
Полный EXE и изменённое поведение ещё не проверены.
[Доказательства и границы](../decomp/experiments/game-sound-factors-20261116/README.md).

## Игровые свойства sound source — 16 ноября 2026

Тридцать три Pascal callback-тела для свойств sound handle/source подключены к
основной сборке: **33 тела /913 unique indexed bytes**. Все прошли свежий
Pascal/MAP/CFG/ABI/link replay proof. Null проверяется у handle; живой source
и время его жизни остаются native контрактом. Локальный ledger после партии:
**10 245 тел /1 050 144 indexed bytes = 35,036823657%**. Общий полный EXE и
изменённое поведение пока не запускались для этого слоя.
[Доказательства и границы](../decomp/experiments/game-sound-properties-20261116/README.md).

## Игровой ambient sound script API — 16 ноября 2026

Двадцать три Pascal callback-тела для свойств live sound thread подключены к
основной сборке: **23 тела /531 unique indexed bytes**. После уточнения типа
borrowed параметра range getter/setter получили native регистровую раскладку;
все прошли свежий Pascal/MAP/CFG/ABI/link replay proof. Итог локального ledger:
**10 212 тел /1 049 231 indexed bytes = 35,006362482%**. Native методы и
время жизни thread остаются зависимостями; полный EXE и edited behavior pending.
[Доказательства и границы](../decomp/experiments/game-ambient-sound-20261116/README.md).

## Игровые сервисы state machine — 16 ноября 2026

Двенадцать Pascal callback-тел для file/parser/stack сервисов, аргументов и
checksum подключены к основной сборке: **12 тел /687 unique indexed bytes**.
Свежий Pascal/MAP/CFG/ABI/link replay proof прошёл. `SetArgDataByInd` использует
настоящий Pascal `Move` с точной native раскладкой; соседний getter имени state
не принят из-за шести байт регистрового отличия. Общий локальный ledger:
**10 189 тел /1 048 700 indexed bytes = 34,988646289%**. Полный EXE и
изменённое поведение остаются на агрегатный checkpoint.
[Доказательства и границы](../decomp/experiments/state-machine-services-20261116/README.md).

## Игровые обработчики state machine — 16 ноября 2026

Восемь Pascal callback-тел для clear, доступа к аргументам и запуска state
подключены к основной сборке: **8 тел /307 unique indexed bytes**. Свежий
Pascal/MAP/CFG/ABI/link replay proof прошёл; два соседних getter для state handle
не приняты после разницы в регистровой раскладке. Общий локальный ledger:
**10 177 тел /1 048 013 indexed bytes = 34,965725340%**. Native runtime и
списки остаются границами; общий полный EXE и edited behavior pending.
[Доказательства и границы](../decomp/experiments/state-machine-handles-20261116/README.md).

## Игровые обработчики collision — 16 ноября 2026

Два соседних обработчика game object script API восстановлены из Pascal и
подключены к основной сборке: **2 тела /127 unique indexed bytes**. Строгий
native/MAP/CFG/ABI/link replay proof прошёл для обоих; исходные VMT и методы
дочернего объекта остаются native boundaries. Обработчик LOD с нестандартным
входом через EBX и вложенный root-handle callback не засчитаны. Общий ledger:
**10 169 тел /1 047 706 indexed bytes = 34,955482644%**, ещё 18 158 вне индекса.
Общий полный EXE и изменённое поведение относятся к следующему checkpoint.
[Доказательства и границы](../decomp/experiments/game-object-handles-20261116/README.md).

## Delphi RTL: streaming, strings and properties — 16 ноября 2026

После интеграции обновлённого `main` добавлены **66 исходных Pascal-тел /5 061
уникальных indexed bytes** и **77 байт вне индекса** в полных `finally`.
Использованы удерживаемые исходники Delphi 7 `Classes`, `SysUtils`, `TypInfo`;
совпадающие по байтам `asm`/`assembler`-процедуры исключены из зачёта, а шесть
stock DCU-пересечений заменены свободными Pascal-телами. Свежая
компиляция и Pascal/MAP/CFG/ABI/replay proof прошли; точные интервалы
зарегистрированы отдельно от параллельных подсистем. Общий ledger после
объединения: **10 167 тел /1 047 579 indexed bytes = 34,951245438%**,
ещё **18 158 байт вне индекса**. Исторические frozen proofs не переписывались.
Исходники подключены к смешанной сборке; native VMT/RTTI/глобалы, stream
buffers и OS-границы остаются, source-edit/runtime ещё не проверены.
[Границы и проверка](../decomp/experiments/rtl-streaming-20261116/README.md).

## Редактор и Unicode UI — 16 ноября 2026, следующая партия

По новому поручению на 10 000–15 000 байт подготовлены и подключены 77 полных
Pascal-тел /10 086 unique indexed bytes: SynEdit 28 /6 369 и Tnt Unicode
49 /3 717. Отдельно учтены 552 байта вне индекса. Итог: 9 989 тел,
1 032 229 /2 997 258 = 34,439110680%; в основной сборке 9 909 тел.

По дополнительному указанию пользователя проверен origin `ed2f5f1`: все 333
исходных назначения и полные интервалы выбранных тел не пересекают accepted
ledger или чужие active claims. Повторная sync перед публикацией дала тот же
origin. Непрошедшие кандидаты исключены, широкие claims освобождены;
публикационное назначение содержит только 77 доказанных полных интервалов.

Новая копия SynEdit сохраняет исторические исходники и меняет только два
выражения line count в GetSelText по полному native evidence. Идентичные Unicode
wrappers разрешены через class/property ownership, неоднозначные shapes исключены.
StrCat и AddChange catch/free/reraise остаются нативными ABI-зависимостями без
source credit. Новые локальные helpers прошли 42 focused mutation checks.
Свежие компиляции новых партий и один общий полный EXE выполняются штатным
canonical checkpoint; старые suites и frozen reports не переписываются.
Source-edit demonstration, clipboard/window/game runtime остаются pending.
Подробности и команды — [UI recovery](../decomp/recovered/pascal-ui-synedit-20261116c/README.md).

## Контрольная точка перед перерывом — 16 ноября 2026

Объединены готовые пачки Niotid с опубликованным upstream `1be5376`.
Сверх него подключены **135 функций /12 438 indexed bytes**;
итог **9 912 функций /1 022 143 indexed bytes = 34,102603113%**.
В точку входят Classes, VCL/UxTheme/MultiMon, Tnt, Variants, GLScene silhouette,
lens ring, effects, behaviours и sound. Опубликованные network/Unicode UI
пачки сохранены без изменения и повторного зачёта.

Публикация использует сохранённые строгие proofs новых пачек, проверку их
входных хешей, текущий ledger и один полный EXE через уже принятый canonical
checkpoint с архивированием JPEG compiler sidecars. Исторические suites,
повторное исполнение готовых proofs и runtime/edit сценарии не запускаются.
Самостоятельность подсистем не объявлена. Черновики Objects140, Movement98ah,
Graphics145 и дальнейшие библиотеки оставлены для отдельного продолжения.
Агенты остановлены; новые направления в этой контрольной точке не начинались.

## Навигация

- [Сводка, ранние этапы и стадии модулей](#прогресс-восстановления).
- [Типы и хранение значений](#typed-value-lifetime-and-descriptor-storage--batch17).
- [Топология и поиск маршрутов](#topology-zone-storage-and-graph-links-batch20).
- [Сохранения и оставшиеся зависимости](#savereplay-tail-dependencies-batch37).
- [Импорт моделей](#model-formats53-lwo-graphmesh-import-and-objmtl-text).
- [Скриптовые API](#gameplay-script-api-registration58).
- [Контакты групп](#xgroup-cached-contact-queries-batch73).
- [Редактор SynEdit](#selected-synedit-206-source-batch78).

Следующие этапы добавляйте сюда краткой записью: дата, новые уникальные байты,
интеграция, проверенное поведение, ограничения и ссылки на отчёты. Подробные
команды и доказательства остаются в руководстве модуля и `decomp/experiments/`.

## Unicode UI — продолжение 16 ноября 2026

**+48 полных Pascal-тел /5 435 indexed bytes**, ещё **927 байт вне индекса**,
включая семь private callbacks и полные cleanup tails. Новый итог:
**1 009 705 /2 997 258 = 33,687623822%**, 9 777 уникальных тел.
Подключены исходные menu/shortcut/hint, property-streaming, list-box drawing/copy,
action assignment и wide-file APIs. Источники Tnt 2.3.0 переиспользованы без изменений.

Полные Pascal/MAP/CFG/ABI/relocation/replay и ownership proofs защищают новый слой.
Отдельный retained WStrCat ABI подтверждён символическим исполнением всех путей
и 10 mutation checks; runtime ASM не устанавливается и не получает source credit.
Общий checkpoint свежо компилирует слой и проверяет полный EXE через canonical
cache, ledger и сохранность исторических входов. Shared checkers не изменялись.
Source-edit/runtime стадии остаются pending; native data/lifetime/OS dependencies
сохранены и перечислены в [руководстве](../decomp/experiments/unicode-ui-20261116b/README.md).

## Unicode UI — 16 ноября 2026

**+76 полных Pascal-тел /5 192 indexed bytes**, ещё **260 байт вне индекса**:
230 байт cleanup tails и отдельный 30-байтовый callback сравнения helpers.
Итог: **1 004 270 /2 997 258 = 33,506291417%**, 9 729 уникальных тел.
Подключены исходные Unicode text/hint/action getters, проверка связей actions,
selection/text helpers редакторов и combobox, list-box API, streaming и menu helpers.
Переиспользованы неизменные исходники Tnt 2.3.0; aliases и DCU исключены.

Полные MAP/CFG/ABI/relocation/replay и ownership proofs воспроизводятся новым
verifier. Подготовка использует discovery carrier без повторной компиляции;
свежая итоговая компиляция выполняется в общем checkpoint вместе с одним полным
EXE через canonical cache, проверкой ledger и сохранности исторических входов.
Native helper-list/Boolean initialization доказаны как оставшиеся границы,
а не перенесены в source-owned storage. Source-edit/runtime стадии pending.
Неудачный GLScene effects probe и остальные кандидаты не засчитаны, claims освобождены.
[Точные исходники, владение, доказательства и путь правки](../decomp/experiments/unicode-ui-20261116/README.md).

## Отдельный сетевой этап — 15 ноября 2026

**+50 полных Pascal-тел /5 114 indexed bytes**, ещё 107 cleanup bytes вне
фиксированного индекса. Общий итог: **999 078 /2 997 258 = 33,333066423%**.
Работа выполнена в отдельном клоне по собственным shared claims, вне активных
VCL/RTL, GLScene и SynEdit диапазонов. Из 78 кандидатов 28 отложены с причиной
и освобождены; финальный claim охватывает только полные 50 доказанных интервалов.
Оригинальные ScktComp и Indy исходники подключены двумя слоями основной сборки.
Свежая компиляция, MAP/source ownership, полный CFG, ABI/relocation/replay и
проверка интервалов прошли без изменения прежних checkers или frozen proofs.
Новые доказательства и один текущий полный EXE проверяются на общем fast119
checkpoint; старые неизменные suites не запускаются. Source-edit, runtime и
source-owned initialization остаются pending; подсистема не объявлена завершённой.
[API, исходники, доказательства и ограничения](../decomp/experiments/network-sockets-20261115/README.md).

## Параллельное восстановление97–109 — 15 ноября 2026

Контрольная точка текущего прохода: **723 новые функции /48 210 indexed bytes**
в 27 слоях основной сборки; общий итог **910 815 /2 997 258 =30,388274883%**.
Добавлены игровые операции списков, PFX/FOW, траектории, проходимость и редактирование
рельефа; официальные SysUtils/Classes/Controls/Graphics и пять других VCL units.
Новые тела имеют свежие точные Pascal/MAP/CFG/ABI/replay/ownership proofs. Исходные
файлы Delphi7 сохранены с provenance и copyright; ASM/DCU не дают source credit.
Опубликовано в main `28586cb`: один exact full baseline95 и ledger-check прошли;
полный исторический validation, runtime/edit fixtures и игра по поручению пропущены.
Цель50% ещё не достигнута. [Объём и ограничения](../decomp/recovered/FAST_RECOVERY_20261115.md).





## Продолжение после 1f10e80 — 15 ноября 2026

**+693 тел /53 520 indexed bytes**, 19 новых слоёв.
Общий итог: **993 964 /2 997 258 = 33,162443807%**.
Восстановлены исходные RTL/VCL, SynEdit, Tnt UTF7/GetInterface, JPEG/Indy,
GLScene skeleton/mesh lists. Новые пачки прошли строгие свежие proofs в рабочих
клонах. При публикации сохранность входов и один текущий full EXE проверяются
без повторного исполнения этих proofs или исторических suites. Runtime/edit
стадии остаются pending; самостоятельность подсистем не объявлена.
[Состав и ограничения](../decomp/recovered/FAST_RECOVERY_20261115.md).

## Продолжение после28586cb — 15 ноября 2026

После опубликованной точки добавлены **404 тел /
29 629 indexed bytes** в 20 новых слоях.
Общий итог: **940 444 /2 997 258 = 31,376811739%**.
Новые группы: исходные RTL Math/StrUtils, VCL окон/мониторов/графики,
Tnt Unicode и игровые операции рельефа/пространственного выбора.
Свежие точные proofs сохранены по каждому слою; следующий полный EXE выполняется
один раз на общую публикацию. Runtime/edit fixtures и исторические suites не
выполнялись. Native метаданные, глобальные данные и владение остаются явными
границами; самостоятельность подсистем не объявлена.
[Состав и ограничения](../decomp/recovered/FAST_RECOVERY_20261115.md).

## Source-owned math data — 10 ноября 2026

[Новый путь полной сборки](../decomp/recovered/SOURCE_DATA.md) получает начальный
`TransformMath.EPSILON2` из свежего Pascal/DATA MAP. Четыре байта исходного opaque
больше не являются источником этого значения; соседние данные защищены отдельным
masked hash. Исходная shared-ячейка и fixed-address связи сохраняются.
Проверка: poisoned input → точный полный baseline; `1e-30` → `0.25` → второй
полный EXE с изменениями только в слоте; по 24 реальных ray/plane CPU-вызова.
PE entry/игра не исполнялись. Native helper-граф и другие code/data зависимости
не закрыты. Прирост покрытия: **0 тел / 0 indexed bytes**.
Доказательства и повторный запуск: [source-data-79](../decomp/experiments/source-data-79/README.md).

## Прогресс восстановления

**Обновлено: 9 ноября 2026.** Проверенный Pascal покрывает **22,349594196% байтов
индексированных функций** с учётом отдельных экспериментов. Это точная метрика покрытия исходниками, а не процент
затраченного времени или готовности всей игры.

| Слой | Уникальных тел | Байтов внутри индекса | Доля байтов индекса |
| --- | ---: | ---: | ---: |
| Pascal в основной сборке `recovered/` | 6 085 | 665 049 | 22,188580362% |
| Дополнительный Pascal в проверенных экспериментах | 80 | 4 826 | 0,161% |
| **Всего проверено из Pascal, без повторов** | **6 165** | **669 875** | **22,349594196%** |
| Готовые библиотечные DCU, отдельно от восстановленных исходников | 94 | 4 115 | 0,137% |
| Весь текущий индекс функций | 22 368 | 2 997 258 | 100% |

Batch13 adds 432 outside-index bytes to the previously documented 4,280 bytes;
batch14 adds another 75 bytes (4,787 total); batch15 adds 27 bytes (4,814 total);
batch16 adds 270 bytes of case tables/finally ownership (5,084 total);
batch17 adds 28 finally-continuation bytes (5,112 total);
batch18 adds 48 finally-continuation bytes (5,160 total).
batch19 adds 109 bytes: 45 code and 64 guarded table-data bytes (5,269 total).
batch28 adds21 finally bytes from full CFG ownership (5,290 total).
batch30 adds17 smoothing finally bytes (5,307 total).
batch32 adds14 navigation-update finally/epilogue bytes (5,321 total).
batch34 adds274 bytes of the complete previously unindexed pool destructor (5,595 total).
batch35 adds128 bytes of two complete synchronized callbacks (5,723 total).
batch37 adds14 constant-finally continuation bytes (5,737 total).
batch38 adds100 complete exception/finally/table bytes (5,837 total).
batch39 adds28 complete group finally/epilogue bytes (5,865 total);
batch40 adds42 complete child finally/epilogue bytes (5,907 total);
batch41 adds69 complete child finally/epilogue bytes (5,976 total);
batch42 adds14 complete object-writer finally/epilogue bytes (5,990 total).
batch46 adds40 independently owned inline dense-case table bytes (6,030 total).
batch47 adds402 complete3DS case-table/finally bytes (6,432 total).
batch48 adds398 complete3DS payload case-table/finally bytes (6,830 total).
batch49 adds46 complete OSW3DS importer finally bytes (6,876 total).
batch50 adds421 complete3DS material table/handler/finally bytes (7,297 total).
batch51 adds112 complete3DS mesh table/finally bytes (7,409 total).
batch52 adds860 independently bounded MD2/morph code/finally bytes (8,269 total).
batch53 adds1,746 independently owned LWO/OBJ/MTL code/finally bytes (10,015 total).
batch55 adds1,119 complete OBJ VMT-entry/finally bytes (11,134 total).
Batch61 adds86 complete managed-string/finally continuation bytes outside the index.
Regex62 adds85 owned bytes outside the index:57 cleanup/code and28 dense-case table bytes.
Environment colours62 adds28 complete finally continuation bytes.

Процент считается по уникальным байтам, а не по количеству функций. Кроме индексированных байтов доказаны 12 844 байт вне индекса: 30 байт прежних
хвостов, 43 байта finally-хвостов GLScene, 172 байта обработчиков путей и сохранений
и полный кадровый обработчик `007A6430` / 664 байта, а также 130 байт обработчиков
и продолжений map IO, а также 1 333 байта основного загрузчика карты и 328 байт первой пачки графа замков/стен, а также 136 байт импорта вариаций и OSW-узлов и 14 байт импортера пресетов и 161 байт OSW reader/conversion и 336 байт OSW graph (210 байт полных VMT-деструкторов и 126 байт продолжений) и 16 байт продолжения расширенного поиска и 49 байт очистки токенов/индексов, а также 270 байт case tables/finally этапа typed persistence и 28 байт finally продолжений жизненного цикла и 48 байт finally продолжений схем массивов и 21 байт finally продолжений топологических потоков и 17 байт finally-продолжения сглаживателя. Batch32 adds 14 finally/epilogue bytes. Всего Pascal охватывает 646 872 байт;
внеиндексированные 12 844 байт исключены из процента. Повторно восстановленный `GetCameraInfoManager` засчитан
один раз. Камера перенесена в основные Pascal-слои; остальные экспериментальные
тела учитываются отдельно. [Интерфейс и границы камеры](../decomp/recovered/CAMERA.md).
Индекс заведомо неполон: `007A6430` отсутствует, хотя принадлежность кадрового
обработчика подтверждена VMT, IDR и CFG. Историческая причина пропуска не установлена.
Полный обход 22 368 входов и точная пересборка EXE не доказывают полноту обнаружения
функций. Аудит и версионирование индекса — отдельная будущая задача; текущий
порог использует прежний знаменатель. За пределами индекса остаются код и данные, поэтому
22,349594196% нельзя считать точным процентом восстановления всего EXE.

Новая пачка сохранений и повторов добавляет **100 полное тело / 4 296 indexed bytes**:
пакетные кодеки и конструктор, загрузку записи повтора, сброс менеджера, пул пакетов,
парные операции секций воды, треков, декалей, триггеров, звука и камеры.
200 отрицательные проверки и 1 427 Delphi fixture checks отделяют восстановленный
код от явных моделей raw reader, packet loader и дочерних payloads.
Пять native-фасадов не устанавливаются и не учитываются; реальные сценарии
сохранения/воспроизведения в движке пока не проверены.
[API, формат и границы](../decomp/recovered/pascal-replay-codecs/README.md),
[полные доказательства](../decomp/experiments/save-replay-04/proof.json).

[Player/terrain/OSW/PAK increment](../decomp/recovered/pascal-save-state/README.md)
adds **54 complete functions /12 040 indexed +432 outside-index =12 472 full bytes**.
Player/command state, machine values, decal loading, legacy/current terrain grids,
56 boundary geometry updates, OSW utilities and PAK resource streams are installed
in the recovered EXE. 10 250 owned fixture checks accompany full native/MAP/CFG,
stock ABI and managed runtime-descriptor proofs. Cliff/water arrays are borrowed
class references. The empty SetSize and all 16 deferred candidates earn no credit.
A controlled terrain flagF0 edit changes one full-EXE byte and passes revised
fixtures. Native rendering, natural saves/replays and direct script PAK access
remain unverified. PAK is wired into the engine's common file-open path; that does
not demonstrate that this supplied asset snapshot mounts an archive.
[Complete proof](../decomp/experiments/save-replay-13/proof.json),
[full-EXE edit evidence](../decomp/experiments/save-replay-13/edit-demo.json).

Batch14 installs 31 terrain reconstruction bodies (7,692 indexed / 7,767 full
native bytes): height grids and seams, border mesh, cell patterns, split/material
selection, cliff/water reconstruction and proxy constructors. Two small unmatched
helpers stay native. The module has typed borrowed views and explicit native
ownership/graphics boundaries. 7,006 owned fixture checks exercise the connected
reconstruction graph; actual rendered output and natural game loading remain
untested. The controlled source edit rebuilds a complete EXE and checks revised
fixture behavior; it is separate from the unchanged byte-matching build.
[Module/API guide](../decomp/recovered/pascal-terrain-mesh/README.md),
[complete proof](../decomp/experiments/save-replay-14/proof.json),
[full-EXE edit evidence](../decomp/experiments/save-replay-14/edit-demo.json).

Batch15 installs 28 complete terrain backend / OSW bodies (4,119 indexed /
4,146 full native bytes): mask/corner/template math, definition/detail updates,
base/proxy construction, cliff batches, legacy UTF-8, filer errors, player profile
and GUI/cycle serialization. Six unmatched drafts remain outside Git and native
implementations remain installed. Borrowed layouts, managed ownership, read-only
imports and native services are explicit. Owned fixtures cover 75,853 checks;
natural rendering, game loading, network exchange and replay execution remain
untested. The controlled GUI Hint prefix edit rebuilds the complete EXE and
verifies revised OSW-tree behavior, separately from the unchanged exact baseline.
[Module/API guide](../decomp/recovered/pascal-terrain-osw/README.md),
[complete proof](../decomp/experiments/save-replay-15/proof.json),
[full-EXE edit evidence](../decomp/experiments/save-replay-15/edit-demo.json).

Batch16 installs **32 typed script-state persistence bodies /6,638 indexed +270
outside-index =6,908 full bytes** within the 30,000-byte cap. The complete
`0070B54C` reader, size/write path, callback registry and selected OSW-node paths
are editable in the main recovered EXE. Every dense-case table cell and reachable
instruction is proved. 14,839 owned checks, 148 negative checks and legacy-backend
AST equivalence accompany a three-method nested callback edit: exactly three EXE
bytes change and the revised fixtures pass. Native object ownership, parser,
interpreter callbacks and unproven kernels remain explicit boundaries. Natural
engine saves/replays are untested.
[Module/API guide](../decomp/recovered/pascal-typed-state/README.md),
[complete proof](../decomp/experiments/save-replay-16/proof.json),
[full-EXE edit evidence](../decomp/experiments/save-replay-16/edit-demo.json).



[Recursive player object payload loader](../decomp/recovered/pascal-player-graph/README.md)
adds **1 complete function /5 267 indexed +17 outside-index bytes =5 284 full bytes**.
`007C81A4` now compiles from editable Pascal into the main recovered EXE, including
its Boolean result, recursive child loading, queued references, version gates,
vector/parameter application and managed-string cleanup.8 243 owned fixture checks
and9 negative proof checks accompany eight stock ABI spans and an independently
identified imported reference-table slot. Native service/factory/child-codec models
remain explicit and earn no source credit. A controlled flag150 source edit changes
one full-EXE immediate byte and passes revised fixtures. Natural save/replay loading,
active animation paths and native backend equivalence remain untested.
[Complete proof](../decomp/experiments/save-replay-12/proof.json),
[full-EXE edit evidence](../decomp/experiments/save-replay-12/edit-demo.json).

[OSW value and binary-header kernels](../decomp/recovered/pascal-osw-values/README.md)
add **5 complete functions /877 indexed +18 outside-index bytes =895 full bytes**.
Together with document increment10, this user batch accepts **15 of18 candidates /
4 577 indexed +160 outside-index =4 737 full native bytes**, below the10 000-byte cap.
Numeric-name classification, UTF-16 hex decoding, four-component reads, three-component
serialization and binary document header/iteration are installed.72 975 owned fixture
assertions cover all UTF-16 code units, scalar frame homes, low-byte component counts,
binary callback order and caller-owned stream behavior;17 negative checks and8 stock
ABI spans accompany the complete native/MAP/CFG proof. Binary status remains the
original undefined return and must be ignored. The original WideString resize backend
is a native facade, not a falsely matched stock RTL identity. Three unmatched helpers
remain native; their local analysis is preserved without source credit. The full-EXE
marker edit changes one immediate byte and passes revised fixtures.
[Complete proof](../decomp/experiments/save-replay-11/proof.json).

[OSW document and collection serialization](../decomp/recovered/pascal-osw-document/README.md)
adds **10 complete functions / 3 700 indexed + 142 outside-index bytes = 3 842 full bytes**,
within the 10 000-byte ceiling. Structured/expanded text writing, both recursive key
helpers, owned file-stream cleanup, Integer lists, append-style multiline serializers
and named-set reading are installed. Fresh complete native/MAP/CFG,16 stock ABI spans,
managed open-array RTTI,20 974 owned fixture assertions and52 negative checks accompany
the increment. The full-EXE edit reduces the named-set maximum buffer width from8 to7;
only one immediate operand byte changes, and revised owned fixtures pass.
Path extraction, filesystem, property/collection backends, binary document writer and
unmatched helpers remain native. This is a shipped writer increment, not completion
of natural save/replay formats. [Complete proof](../decomp/experiments/save-replay-10/proof.json).

[OSW typed node properties](../decomp/recovered/pascal-osw-properties/README.md)
add **38 complete functions / 5 073 indexed + 217 outside-index bytes = 5 290 full bytes**,
within the 10 000-byte ceiling. Scalar dispatch/defaults, vector/color properties,
UTF-16 hex emission, multiline prefix handling, omission of default properties and
detachment are installed in the main recovered project. Fresh complete native/MAP/CFG,
18 stock ABI spans, seven codec identities, 2 056 owned fixture assertions and
125 negative checks accompany the increment. The full-EXE edit demonstration changes
one conditional-branch byte in the integer omission policy and passes revised fixtures.
Document parsing/framing and native storage/conversion remain explicit boundaries;
natural game save/replay loading is still untested.
[Complete proof](../decomp/experiments/save-replay-09/proof.json).

[Camera, scene and script archive extensions](../decomp/recovered/pascal-save-extensions/README.md)
add **84 complete functions / 11 779 indexed + 251 outside-index bytes = 12 030 full bytes**.
Camera/preset IO, sound module IO, terrain layer IO, script type and variable
serialization, library parser IO, scenario actions and recovery lookups are installed.
Fresh native/MAP/CFG, 18 stock ABI dependencies, owning preset RTTI and five borrowed
class identities accompany 1 095 owned fixture assertions and169 negative checks.
Native audio/value callbacks, complete player IO, values IO and natural game loads
remain open. [Complete proof](../decomp/experiments/save-replay-08/proof.json).
The full-EXE edit demonstration changes only two fog minimum operand bytes.

[Scene/composite and state-machine serialization](../decomp/recovered/pascal-scene-state/README.md)
adds **41 complete functions / 11 601 indexed + 81 outside-index bytes**:
**11 682 full native bytes within the 15 000-byte cap**. Resource reader/writer,
360-byte composite environment IO, state-machine IO and lifecycle, managed value
codecs and player scenario IO are installed. Fresh complete MAP/native CFG,
12 full stock ABI spans, managed array RTTI, 320 owned fixture assertions and
83 negative checks preserve native wire quirks. Five unmatched candidates remain
native and receive no credit. The module guide distinguishes synthetic helper
models from native backends and untested full player/machine payload runtime.
[Complete proof](../decomp/experiments/save-replay-07/proof.json).

[Bounded environment serialization](../decomp/recovered/pascal-environment-state/README.md)
adds **38 complete functions / 9 438 indexed + 98 outside-index bytes**:
**9 536 full native bytes within the 10 000-byte user cap**. Paired calendar,
environment, sky/fog, air/wind, cloud and light methods are installed. Fresh
native/MAP/CFG and stock ABI proofs, 164 owned fixture assertions and 77 negative
checks preserve wire quirks and distinguish explicit helper models from native
backends. The unmatched light-item accessor and complex composite/scene backends
remain native. [Complete proof](../decomp/experiments/save-replay-06/proof.json).

[Paired map/script/player state](../decomp/recovered/pascal-map-state/README.md)
adds 37 complete bodies / 6 036 indexed + 44 outside-index cleanup bytes.
That delivery totals **137 new functions / 10 332 indexed bytes**:
map reader/writer, full/partial player writers and relationship access, season
selection/records, script global counts and callback order. Fresh native/MAP/CFG
proofs, 34 857 owned fixture assertions and 77 negative checks supplement the
preceding 100-body stage. Native scene/environment and player-reader/child payload
boundaries remain open; this does not close the save/replay subsystem.
[Complete proof](../decomp/experiments/save-replay-05/proof.json). The 44 cleanup bytes are separate from indexed coverage.


Четвёртая пачка графа объектов добавила **21 полное тело / 3 165 indexed bytes
+ 161 байт вне индекса**: OSW stream loader `0089917C`, классификатор строк,
два рекурсивных reader, двунаправленный `GetConverted` и 16 методов преобразования.
**165 owned checks** проверяют цепочку «текст → OSW-дерево → граф замка»,
чтение/запись значений и ошибки; **60 negative checks** отвергают повреждённые
proofs и metadata. Полный EXE совпадает с эталоном; контрольная правка Boolean
меняет один operand byte и проходит изменённые fixtures. Внешние ссылки,
бинарное чтение, создание узлов и custom float helpers остаются native и в
fixtures представлены явными моделями. Проверка в движке не проводилась.
[API и владение](../decomp/recovered/pascal-osw-codecs/README.md),
[доказательства](../decomp/experiments/object-graph-04/README.md).

Седьмая пачка добавляет **3 полных тела / 1 234 indexed + 49 outside-index байт**: токенизация и настоящий разбор скобок/индексов через запятую. 166 owned checks, 30 отрицательных проверок, 15 полных RTL ABI и воспроизводимая правка через полный EXE описаны в [модуле](../decomp/recovered/pascal-osw-indices/README.md) и [доказательствах](../decomp/experiments/object-graph-07/README.md). Чтение кавычек сохраняет явную native-границу: D7-модель отличается от оригинала и не засчитывается как его исходник.

Шестая пачка добавила **6 полных тел / 830 indexed + 16 outside-index байт**: рекурсивное копирование дерева, расширенный поиск узлов, перечисления и поиск символа. 347 owned checks, 22 отрицательные проверки и полные ABI-сравнения всех 13 используемых RTL-вызовов описаны в [модуле](../decomp/recovered/pascal-osw-search/README.md) и [доказательствах](../decomp/experiments/object-graph-06/README.md). Три кандидата остались native/uncredited; сложный разбор индексов сохраняет явную native-границу. Проверка в движке не проводилась.

Пятая пачка добавила 27 полных тел OSW: владение узлами, пути, внешние ссылки/кэш и бинарное чтение дерева; 2 831 indexed + 336 outside-index байт. 154 owned checks, 84 отрицательные проверки и воспроизводимая правка конструктора через полный EXE описаны в [модуле](../decomp/recovered/pascal-osw-graph/README.md) и [доказательствах](../decomp/experiments/object-graph-05/README.md). Копирование узлов и расширенный поиск внутри узла восстановлены шестой пачкой; внешний binary writer, поиск корней и regex-движок сохраняют native-границы.

Третья пачка графа объектов добавила **полный импортер пресетов `0074A658` /
1 124 indexed bytes + 14 байт вне индекса**. Из трёх кандидатов только он прошёл
полную byte-match проверку; `00746C24` и `00895D70` остаются native из-за различий
регистров. **96 owned checks** и **5 negative checks** проверяют вложенные
Parent-пути, пустые placeholders, повторный импорт, nil-корни, частичные изменения
и владение parser при исключении. Контрольная правка CastleIndex меняет один байт
полного EXE и проходит обновлённые fixtures. Это не проверка native lexer или
загрузки в движке. [API и границы](../decomp/recovered/pascal-castle-presets/README.md),
[доказательства](../decomp/experiments/object-graph-03/README.md).

Вторая пачка графа объектов проверила 19 кандидатов и добавила **16 полных тел /
1 980 indexed bytes + 136 байт вне индекса**: импорт вариаций замков, создание,
очистку и поиск OSW-узлов, шесть типизированных чтений свойств и файловую обёртку.
**70 owned checks** и **22 negative checks** прошли; полный EXE совпадает с эталоном.
Правка sharing mode `$40` → `$20` в owned-копии меняет один байт полного EXE и
проходит обновлённый golden check. При приёмке этой пачки три кандидата (`00746C24`,
`0074A658`, `00895D70`) оставались native без зачёта; следующая пачка, описанная
выше, закрывает импортер `0074A658`.
Лексический разбор и преобразования значений в тестах заданы явными callbacks;
естественная загрузка игры не проверялась. Этап 1 остаётся незавершённым.
[API и владение](../decomp/recovered/pascal-castle-import/README.md),
[полные доказательства](../decomp/experiments/object-graph-02/README.md).

Первая пачка этапа восстановления графа объектов добавила **60 полных тел /
6 881 indexed bytes + 328 байт вне индекса**: рекурсивные коллекции замков/стен,
парные сериализаторы и восстановление владельцев и ссылок по именам. Код включён
в основную сборку; полный EXE побайтно совпадает с эталоном. **86 owned checks**
проверяют вложенность, roundtrip, циклы, отсутствующие ссылки и отбор игроков;
**66 negative checks** отвергают повреждённые proofs. Owned-правка начального
имени `Castle0` → `Castle2` проходит полный EXE и изменённые golden checks.
Генерация геометрии, импорт пресетов/вариаций, terrain/sprites и естественная
загрузка игры остаются отдельной работой. Первая пачка не завершает весь этап 1.
[API и владение](../decomp/recovered/pascal-castle-graph/README.md),
[доказательства](../decomp/experiments/object-graph-01/README.md).

Основной загрузчик `00714940` восстановлен целиком и установлен в сборке:
**5 317 Pascal-байт / четыре finally**, из них **3 984 indexed + 1 333 вне индекса**.
Полный EXE побайтно совпадает с эталоном. **659 owned checks** проверяют чтение секций,
восстановление связей через явные callbacks, выбор состояния, старый формат,
отсутствующий render buffer, render-context/GUI и finally-unwind; **13 negative checks**
отвергают повреждённые proofs. Контролируемая правка DPI 96→120 в owned-копии
меняет ровно один байт полного EXE и проходит изменённые golden checks. Игра не запускалась.
Приняты все исходные 66 кандидатов (и шесть прямых зависимостей); дочерние native
сериализаторы и естественная загрузка/отрисовка карты остаются отдельной работой.
[Исходник, API и владение](../decomp/recovered/pascal-map-loader/README.md),
[доказательства и воспроизведение](../decomp/experiments/save-replay-03/README.md).

Продолжение повторов/карт добавило **11 полных Pascal-тел / 4 557 indexed bytes
и 130 отдельно доказанных байт**: пять оставшихся входов и шесть прямых зависимостей.
В основной сборке работают исходники файловых обёрток, обоих map writers,
вставки карты в повтор, TagObject и string/section IO. Полный EXE совпадает с
эталоном; owned-правка record-kind 2→1 меняет ровно один байт и проходит golden checks.
**48 258 owned checks**, включая offscreen VCL previews и callbacks, отделены от
проверки игры. Этот этап принял 65 из исходных 66 кандидатов; оставшийся загрузчик
`00714940` принят следующим этапом выше. Модуль в целом не объявлен завершённым.
[API, формат и владение](../decomp/recovered/pascal-map-io/README.md),
[полные proofs и воспроизведение](../decomp/experiments/save-replay-02/README.md).

Первая пачка повторов/сохранений проверила **66 кандидатов** и включила в сборку
**60 полных Pascal-тел / 4 543 indexed bytes + 172 отдельно доказанных байта**.
Восстановлены 35 входов RecordCustom, 11 пакетных примитивов, девять profile API,
три функции путей и две операции записи контейнера. На завершение этой пачки 6 кандидатов сохраняли
native-реализацию; граф объектов карты и полный файловый формат ещё не восстановлены.
27 436 owned CPU/callback checks и отрицательные proof tests отделены от работы движка
и реального сохранения матча. Пять Save-входов используют отдельный строгий
версионированный профиль вложенных SEH; прежние общие checkers не изменены.
[API, формат и ограничения](../decomp/recovered/pascal-save-replay/README.md),
[полные proofs всех кандидатов](../decomp/experiments/save-replay-01/README.md).

Первая ограниченная пачка объектов данных GLScene проверила **50 адресов**:
**38 полных Pascal-тел / 1 968 indexed bytes** включены в основную сборку,
12 отказов сохранены. Проверены координаты, узлы/сплайны, типизированные списки,
владение ссылками, Boolean streaming и новые borrowed Matrix/Pointer views.
Нативный VMT-интерфейс PersistentClasses адаптирован отдельно; прежние frozen
исходники не изменены. Путь правки TPtrList.GrowthDelta 16→32 даёт ровно один
изменённый байт в полном EXE и проходит owned CPU fixtures. Engine/rendering не
запускались. Следующая пачка — только после подтверждения пользователя.
[API и ограничения](../decomp/recovered/pascal-glscene-data-01/README.md),
[полные proofs и воспроизведение](../decomp/experiments/glscene-data-01/README.md).

Lifecycle-продолжение GLScene приняло **все 22 метода** выбранного пакета:
**2 083 новых indexed bytes + 43 внеиндексных байта** полных finally-хвостов.
Общий checker и знаменатель не изменены; 6 728 CPU checks, 64 constructor unwinds
и отрицательные proof tests отделены от engine/rendering.
[API, владение и ограничения](../decomp/recovered/pascal-glscene-lifecycle/README.md),
[полные доказательства](../decomp/experiments/glscene-lifecycle-20261025/README.md).

Новый этап GLScene проверил все **127 кандидатов** пяти групп и добавил
**93 полных Pascal-тела / 3 939 indexed bytes**. 34 кандидата не засчитаны;
причины и все исходные доказательства сохранены. Полный baseline сравнивается
побайтно без запуска игры; 44 820 CPU-проверок покрывают обозначенные операции.
[API, типы, владение и ограничения](../decomp/recovered/pascal-glscene-scene/README.md),
[аудит всех кандидатов и fresh proofs](../decomp/experiments/glscene-scene-batch-20261025/README.md).

Расширенный пакет исторической GLScene добавил **40 полных Pascal-тел / 2 923
новых индексированных байта**: векторы, массивы, построение матриц, нормали,
кватернионы, углы, видимость и отражения. Две source layers включены в основную
сборку; численные owned CPU-фикстуры выполнили 23 891 проверку.
Весь upstream carrier и его inline ASM не засчитываются: установлен только
явный список доказанных Pascal-тел. [API и native-границы](../decomp/recovered/pascal-glscene-math/README.md),
[полные доказательства и повторная проверка](../decomp/experiments/glscene-math-batch-20261025/README.md).

Продолжение поиска исторических GLScene дало три новых доказанных Pascal-тела:
`MatrixDecompose`, `QuaternionSlerp` и извлечение плоскостей видимости —
**1 706 новых индексированных байт**. Они включены в основную сборку;
API и native-границы описаны в [модуле преобразований](../decomp/recovered/pascal-math-transform/README.md).
Проверка baseline выполняется компиляцией и сравнением байтов без запуска игры;
11 309 CPU-фикстур проверяют обозначенные численные сценарии с отдельными
реализациями helpers, не native helpers и не весь GLScene.
[Исходники, полные доказательства и воспроизводимая проверка](../decomp/experiments/math-transform-recovery-20261025/README.md).

Новый этап по отдельному поручению на покрытие: три агента GPT‑6.1 Sol восстановили
**70 новых тел / 4 135 индексированных байт**, включённых в основную сборку.
Геометрия и матрицы: 21 / 2 121; контейнеры и UTF‑16: 26 / 1 157;
координаты и объекты сцены: 23 / 857. Прирост — **0,137959429 процентного пункта**.
Полные MAP/CFG proofs и Delphi-фикстуры отделены от проверки поведения в игре:
новый этап не объявляет эти подсистемы целиком завершёнными.
[Отчёт, квота и воспроизводимая проверка](../decomp/experiments/coverage-push-20261025/README.md).

Новый кадровый слой: **20 полных тел**, 14 982 новых индексированных байта и
664 вне индекса. Восстановлены свободная/упругая камера, слежение, ограничения
высоты, динамические параметры и таймеры. Все 20 тел повторно скомпилированы
и доказаны; 219 проверок с фикстурами прошли; полная основная сборка точна.
[Отчёт этапа](../decomp/experiments/camera-module-20261016/README.md),
[ledger покрытия](../decomp/experiments/camera-module-20261016/coverage-final.json).

Предыдущий порог **≥1,000% достигнут без округления**: минимум 29 973 байта,
фактически 30 000; тот этап остановлен. Завершён этап интеграции выбранных
слоёв камеры в основную сборку и покрытия **≥1,500%**
(минимум 44 959 уникальных индексированных байт). Перенос уже доказанного кода
в основную сборку не считается новым покрытием. **Порог 1,5% достигнут: 44 982 ≥ 44 959.**
В том камерном этапе выбор новых функций остановлен. Окружение участников и публикация проходят
через `setup → doctor → sync → claim → run → validate → publish`.
Следующий объём камеры — сделать работу с ней удобной и проверяемой:
собственная копия, понятный API, осмотр правки, полный EXE и изолированная проверка.
Это не объявление всей подсистемы завершённой и не постоянное назначение участников.

| Модуль и объём | Готовность | Следующая проверяемая цель |
| --- | --- | --- |
| [Selected SynEdit2.0.6, batch78](../decomp/recovered/pascal-synedit78/README.md):169 bodies /14,840 full bytes | Integrated selected Pascal entries;14,648 indexed bytes, complete byte/CFG/SEH/table proof,364 negatives; actual tab-policy edit through two full EXEs,66,101 owned scenarios /777,886 checks each, stack/FS/register and unchanged CODE checks | Native owning editor classes/initialization, interactive windows and exception paths remain untested; unmatched methods stay native |
| [Native tools, batch78](../decomp/recovered/pascal-native-tools78/README.md):3 bodies /2,666 bytes | Integrated82 default key rows and Fire/Fountain rebinding readers; full proof,34 negatives, real Delphi streams, actual source edit through two full EXEs and129 owned scenarios each | Native manager lookup/lifetime, collection semantics, natural game execution and exception paths remain explicit boundaries |
| [Script values, этап61](../decomp/recovered/pascal-script-values/README.md):816 тел /50 347 full bytes | Интегрированы755 script API и61 native service; полные Pascal/MAP/CFG/SEH/relocation proofs,4 952 negatives,1 777 owned CPU checks; Pascal-правка в полном EXE и исполнение101 байта из обоих образов с явными callbacks | Managed state/collection loops, native VM/compiler и owning types; natural game frames/rendering отдельно |
| Group streams, batch39: 2 bodies /4 152 full bytes | Integrated: full byte/CFG/ABI and layout evidence, 385 owned CPU checks, 16 negatives; optional-formation edit to full EXE and 409 checks | Native child formats/lifetime, virtual state targets, representative real files; six unmatched tail functions |
| Object graph writer / camera collection, batch42:3 bodies /3 370 full bytes | Integrated: full byte/CFG/SEH/ABI evidence, 3 860 CPU assertions, 25 negatives and 105 fresh camera layout checks; version-tag source edit through two full EXEs | Earlier named direct-child frontier exhausted; six original difficult functions, unknown virtual dispatch and natural-file/lifetime validation remain |
| State/library children, batch41:20 bodies /9 179 full bytes | Integrated: full byte/CFG/SEH/ABI evidence, 1 870 CPU assertions, 129 negatives; actual reader-buffer edit through two full EXEs | Native child/type/parser services, borrowed lifetime, natural corpus; 3 previously named direct children and six original difficult functions |
| Child state streams, batch40:16 bodies /3 433 full bytes | Integrated: complete byte/CFG/ABI and borrowed-layout evidence, 4 414 CPU assertions, 93 negatives; actual flag-selector edit through full EXE | Native child services/factories, natural corpus and lifetime; 22 previously named children plus unresolved virtual targets and original difficult tail |
| Terrain backend / OSW, batch15: 28 bodies /4 146 bytes | Integrated: complete byte proof, 75 853 owned checks, 68 negative checks and GUI Hint edit to full EXE | Six unmatched kernels, script value case-table evidence, natural loading/rendering/network/replay validation |
| Typed script persistence, batch16: 32 bodies /6 908 bytes | Integrated and editable: complete code/table proofs, 14 839 owned checks, 148 negatives and consistent size/write/read edit to full EXE | Native parser/interpreter/storage, four deferred kernels, natural save/load and replay execution |
| Array schemas/post queue, batch18: 15 bodies /1 775 bytes | Integrated and editable: full MAP/CFG/ABI and factory/managed-layout contracts, 2 420 CPU checks, 47 negatives, one-byte post arity edit to full EXE | Five deferred kernels, native parser/factory/interpreter, natural save/load/replay |
| Typed value lifetime/descriptors, batch17: 62 bodies /3 385 bytes | Integrated and editable: full MAP/CFG/ABI proofs, 5 120 owned CPU checks, 180 negatives, one-byte callback arity edit to full EXE | Native copy/two loaders/argument getter, schema construction and post/interpreter services, natural save/load/replay |
| Terrain mesh/cell reconstruction, batch14: 31 bodies /7 767 bytes | Integrated: full MAP/CFG proof, 7 006 owned checks, exact EXE and source edit evidence | Further native dependencies; natural terrain rendering remains untested |
| Player/terrain/OSW/PAK: 54 bodies /12 472 bytes | Integrated: byte proof, owned fixtures and source edit to full EXE | Terrain follow-ups above extend this increment; reference dispatch and natural save/replay validation remain |
| Импорт вариаций и OSW-узлы, вторая пачка этапа 1: 16 из 19 кандидатов | Интегрированы exact-тела, 70 owned / 22 negative checks, exact EXE и однобайтовая sharing-mode правка | Три byte-matching отказа, native lexer/converters и остальные дочерние графы; этап 1 не завершён |
| Граф замков/стен, первая пачка этапа 1: 60 тел | Интегрирован; полные MAP/CFG/ABI proofs, exact EXE, 86 owned checks, 66 negative checks и проверяемая naming-правка | Оставшиеся конструкторы, импорт пресетов/вариаций и другие дочерние графы; естественная загрузка/геометрия отдельно |
| GLScene lifecycle/texture continuation, 22 тела | Интегрирован; полные MAP/CFG/identity proofs, 6 728 CPU checks, 64 constructor unwinds и negative tests | Проверяемые edits и engine/render lifecycle; private ABI views не являются owning типами |
| GLScene: новый объём сцены/списков/текстур/GLState/connectivity, 93 тела | Восстановлен и интегрирован; строгие полные proofs, exact EXE и 44 820 owned CPU checks | 22 прежних proof-отказа закрыты lifecycle-этапом; 12 selection/identity исключений остаются, renderer/engine lifetime отдельно |
| Геометрия, контейнеры/UTF‑16 и объекты сцены: новый объём 70 тел | Исходники с API и native-границами интегрированы; строгие proofs и 92 463 Delphi fixture checks | Проверяемые полезные правки в полном EXE и сценарии движка; внешние зависимости пока сохраняются |
| Камера: пресеты, движение и кадровый слой, 59 доказанных тел | Интегрирован; CLI создаёт, осматривает и собирает правку; 105 compiler layout checks; ограниченный managed-рецепт PresetApply прошёл полный EXE и Delphi-фикстуры; cosine/cubic A/B прошёл естественные кадры на owned-карте | Изменённый managed EXE в движке, активные границы, обычное управление и оставшиеся native-границы |
| Камера: естественный кадровый конвейер | 25 октября baseline/cubic прошли переход 8 единиц за 600 мс по естественному таймеру и настоящий transform на карте; idle Flag26C временно выключен и восстановлен, высота включена | Активные bounds, обычное управление после остановки, остальные режимы и rendered output |

| Направление | Проверенный результат | Что остаётся |
| --- | --- | --- |
| Сборка всей игры | Смешанный EXE из Pascal, ASM и бинарных остатков совпадает с оригиналом | Заменять остатки проверенными, редактируемыми исходниками |
| Проверка сложных функций | Поддержаны выбранные x87-инструкции, косвенные CALL и строгие формы Delphi `finally`; есть кеш отказов и предварительная проверка | Расширять ABI, типы, владение диапазонами и остальные формы SEH |
| Пресеты камеры | Все 30 выбранных функций / 3 755 байт совпали после компиляции; исторические 309 сценарных проверок; новый ограниченный PresetApply-рецепт: 702 Delphi fixture checks каждого варианта | Внешние зависимости, native-проверка нового рецепта и произвольные lifetime edits |
| Движение камеры | 9 полных функций / 3 868 новых байт совпали; 264 сценарных проверки; найден потребитель времени сглаживания | Естественные кадры на карте и оставшиеся нативные границы |
| Изменение из Pascal в игре | A/B-запуск подтвердил: оригинал начинает движение к X=128, изменённый EXE сразу устанавливает X=128 | Проверка движения по кадрам, длительности перехода и работы на загруженной карте |
| Шаг движения в настоящем движке | Исторические явные шаги по 150 мс и новый owned A/B с естественным таймером на карте подтвердили разные cosine/cubic кривые и transform | Активные границы, обычный idle/input после остановки и rendering |

Runtime-повтор 16 октября: baseline снова прошёл шаги камеры; edited-запуск не
дошёл до главного окна при предупреждении о компиляции скриптов. В окружении
включены Workshop-моды; точный виновный мод/скрипт не установлен. Ранее успешная
A/B-пара и свежие полные SHA образов сохранены. Выявлена запись игрой общего
`mods.ini` через junction; будущие тесты требуют полного owned asset snapshot.
Установленные моды наши инструменты не отключали.
[Подробности и границы проверки](../decomp/experiments/camera-module-20261016/README.md).

Проверка инструментария 16 октября: **118 общих тестов, 16 тестов contributor
workflow и 5 отрицательных проверок кадрового слоя прошли**. Все 20 тел кадрового
слоя повторно скомпилированы и доказаны; 219 fixture checks прошли. Пресеты и
движение также включены в основную сборку. Текущий этап удобства редактирования
описан в [руководстве камеры](../decomp/recovered/CAMERA.md); естественный переход
на owned-карте отдельно подтверждён 25 октября в ограниченном сценарии ниже. Новые кандидаты
возобновлены только по отдельному поручению на покрытие 25 октября, описанному выше.
Полностью редактируемые исходники всей игры пока не восстановлены.

Рабочий интерфейс камеры: `camera init --project .local/my-camera --example cubic`,
`camera inspect --project .local/my-camera`, `camera build --project .local/my-camera`
через `python decomp/decomp.py`. Прошли 8 регрессий workflow и 7 проверок размещения; свежая полная
сборка baseline совпала с исходным EXE, cubic изменил только `UpdateCameraMovement`
(488 → 538 байт), остальные 57 тел camera-слоёв повторно доказаны.
[Результаты этапа удобства редактирования и границы
проверки](../decomp/experiments/camera-editability-20261023/README.md).

25 октября добавлен исполняемый контракт модуля: настоящий Delphi компилирует
три исходные единицы и проверяет **105 размеров/смещений/ширин девяти views**.
Отчёт перечисляет 18 установленных скриптовых API и все native bindings с
точными Pascal-владельцами и использующими их принятыми телами. В частности,
borrowed preset view движения имеет 117 байт, owning-record менеджера — 120;
они не взаимозаменяемы для выделения/копирования/финализации.
Ограниченный рецепт `PresetApply` позволяет умножить сглаженную целевую фокусную
длину на decimal от 0.125 до 8, сохраняя всю остальную единицу и managed lifetime.
Свежие baseline/0.5 EXE собраны; изменилось только тело **594 → 601 байт**;
настоящие Delphi-строки проверены в фикстурах, а игровые helpers там явно
заменены. Произвольные managed edits и выполнение этой правки в движке не
объявляются доказанными. [Проверки и критерии оставшегося объёма](../decomp/experiments/camera-completion-20261025/README.md).

Свежий owned A/B 25 октября загрузил карты с 18 units и подтвердил естественный
переход на 8 единиц за 600 мс для baseline/cubic, включая реальный transform.
`Bounded=0` сохранён, высота включена; `Flag26C` временно выключен и восстановлен.
Пресеты восстановлены, собственные PID остановлены. Rendering, активные bounds,
обычное управление после остановки и native-проверка managed-рецепта остаются
отдельными объёмами. [Полный отчёт](../decomp/experiments/camera-runtime-20261025/run-1792883467752425500/report.json).

Проверка 23 октября: owned snapshot содержит 17 160 файлов / 7 383 042 646 байт. Baseline-процесс
дошёл до меню; native bridge отклонил `start_skirmish` с `error_code=3` при
`project_mode=0`. Причина не установлена; это не доказательство сетевого матча.
Карта не загружена, camera-пробник не запускался, cubic-процесс также не запускался;
собственный PID остановлен без повторов. На том этапе естественные кадры и rendering
не были проверены; новый результат 25 октября и его отдельные границы приведены выше.

Weekly Usage этапа 25 октября перед итоговой проверкой/публикацией: **4% → 7%**
использовано, **93% осталось**. Это целочисленный расход всего аккаунта, включая
координатора; [снимок и границы](../decomp/experiments/camera-completion-20261025/usage-before-publication.json).

Weekly Usage этапа 23 октября перед итоговой проверкой/публикацией: **2% → 5%**
использовано, **95% осталось**; пользовательский минимум — 90% свободной квоты.
Это целочисленный показатель всего аккаунта, включая координатора, а не отдельный
расход трёх Sol-агентов. [Снимок и границы замера](../decomp/experiments/camera-editability-20261023/usage-before-publication.json).

Этап общей камеры и contributor workflow добавил **14 982 новых индексированных
байта**. Недельный индикатор `codex.primary` показал **15% → 19%**, видимая разница
**+4 процентных пункта** при том же окне 10 080 минут и reset `1792649594`.
Это целочисленный показатель всего аккаунта: расход Sol, задержка счётчика и
накладные расходы родительского чата отдельно не измерены. Снимок перед финальной
проверкой/публикацией и границы замера — в
[отчёте этапа](../decomp/experiments/camera-module-20261016/README.md).

В предыдущем этапе движения добавлено **3 868 уникальных индексированных байт**. Общий недельный
индикатор квоты `codex.primary` показал **15% → 15%**, видимая разница **0 процентных
пунктов**. Это целочисленный счётчик всего аккаунта, а не доказательство нулевого
расхода или замер токенов одной модели; задержка обновления и накладные расходы
родительского чата не отделяются. Снимки и ограничения измерения сохранены в
[отчёте этапа](../decomp/experiments/camera-motion-20261016/README.md).

Источники счётчиков и доказательств:
[исходный аудит](../decomp/experiments/workflow-audit-20261016/README.md),
[ABI и повторный замер](../decomp/experiments/recovery-pipeline-20261016/README.md),
[FPU/SEH и косвенные вызовы](../decomp/experiments/complex-recovery-20261016/README.md),
[пресеты камеры и проверка изменения в игре](../decomp/experiments/camera-presets-20261016/README.md),
[движение, точный счётчик и замер квоты](../decomp/experiments/camera-motion-20261016/README.md).
Состав основной сборки задаёт [manifest](../decomp/recovered/project.json).

### Последние этапы

| Дата | Результат | Коммит |
| --- | --- | --- |
| 2026-10-16 | Точное восстановление всех 18 CameraInfo API и 12 внутренних функций | `19799d2` |
| 2026-10-16 | Сценарные тесты, повторная компиляция и A/B-проверка изменения из Pascal в движке | `9762d1b` |
| 2026-10-16 | Движение камеры: 9 тел / 3 868 байт; достигнут точный порог 1% и восстановление остановлено | `1752d0f` |
| 2026-11-07 |94 полных тела /5 558 новых индексных байт: числовые script API и геометрия группы; full-EXE edit +39 189 CPU checks | `1137cec` |

После каждого завершённого этапа восстановления обновляем этот раздел вместе
с кодом: дату, счётчики без повторов, ссылки на доказательства, ограничения и
следующий участок. В журнал добавляем завершённые результаты; попытки и
отказы сохраняем в отчётах экспериментов.


The bounded environment increment adds 98 independent cleanup bytes outside the fixed index; these are excluded from the indexed percentage.

Scene/composite batch 07 adds 81 independently proved cleanup bytes outside the fixed index; they are excluded from its percentage. At batch07, full source coverage was127,871 bytes including those outside the index.

Archive batch08 adds251 independently proved cleanup/continuation bytes outside the fixed index. At batch08, full source coverage was139,901 bytes including3,886 outside-index bytes.

OSW property batch09 adds217 independently proved cleanup/continuation bytes outside the fixed index. At batch09, full source coverage was145,191 bytes including4,103 outside-index bytes.

OSW document batch10 adds142 independently bounded cleanup/continuation bytes outside the fixed index. At batch10, full source coverage was149,033 bytes including4,245 outside-index bytes.

OSW value increment11 adds18 independently bounded bytes outside the fixed index. Current source coverage is155,212 full bytes, of which4,280 outside-index bytes are excluded from the indexed percentage.

## Typed value lifetime and descriptor storage — batch17

62 новых полных тела / 3 385 native-байт (3 357 indexed +28 outside-index)
включены в основную сборку: инициализация/финализация вложенных значений,
выделение и освобождение payload, подготовка типов, поиск/хранение дескрипторов,
завершение дочерних схем и четыре callback-адаптера. Уже принятый getter
`00520F94` используется без повторного зачёта. Полный EXE сохраняет исходный SHA256.
5 120 owned CPU checks и 180 отрицательных проверок сопровождают точные proofs.
Правка порога Measure-callback 6→5 пересобирает полный EXE с изменением одного
байта и проходит пересмотренные фикстуры; игра не запускается.
CopyValue, LoadKnown, LoadNodes и getter аргумента остаются native;
не совпавшие черновики и результаты компилятора остаются вне Git.
Лимит 30 000 байт не означает, что недоказанные тела можно засчитать до лимита.
[API, владение, правки и границы](../decomp/recovered/pascal-typed-lifecycle/README.md).

## Array schemas and post queue — batch18

2 November 2026: **15 complete bodies /1,727 indexed +48 outside-index =1,775 full
native bytes**. Array schema lookup/recursive creation, symbol/display names,
normalization, argument access and queued post lifecycle are integrated into the
main recovered project. Original factory class-reference slots, instance widths
and managed fields are checked independently. Native parsing, allocation,
virtual factories and dynamic invocation remain explicit boundaries.

2,420 CPU checks /1,645 modeled calls and 47 negative checks accompany a complete
EXE edit: post arity limit4 ->3 changes exactly one byte and passes revised
fixtures. No game process or natural save/replay scenario was run. Five unmatched
kernels remain native; no failed draft, binary or compiler log is committed.
Source coverage is **186,505 /2,997,258 =6.222520717%**. The denominator and old
frozen reports remain unchanged; the persistence subsystem is not complete.
[API, ownership and reproducible edits](../decomp/recovered/pascal-schema-state/README.md),
[complete evidence](../decomp/experiments/save-replay-18/README.md).

## Serialization kernels and restore dependencies (batch19)

59 complete bodies are integrated: 10,742 full native bytes, comprising 10,633
indexed bytes and 109 outside-index bytes (45 code +64 guarded case-table data).
CopyValue, LoadArray and LoadKnown are now source-backed. LoadNodes and LoadClass
still fail full matching and remain native with zero source credit. Connected
source covers descriptor lifetime, map/worker reset, player/group restoration,
mode transitions, texture preparation, topology propagation and custom headers.
The separate strict case/finally profile preserves earlier checkers and accounts
for every instruction and table byte. Complete descriptor sizes and managed-field
tables are checked, including the string at +44h in TDSTypeCompileBase.

Owned CPU fixtures cover transfer/wire callbacks, descriptors and obstacle-grid
topology; natural game saves/replays, rendering and installed scripts remain
unverified. This is an integrated increment, not subsystem completion. The source
edit demonstration changes array recursion callback policy in an owned project
copy and checks the complete EXE and revised CPU behavior.

Coverage: **197,138 /2,997,258 =6.577278299%**. Historical proofs and the denominator
remain unchanged. [API and ownership](../decomp/recovered/pascal-serialization-kernels/README.md),
[complete evidence](../decomp/experiments/save-replay-19/README.md).


## Topology zone storage and graph links (batch20)

The main project adds **23 complete bodies /5,265 indexed bytes**, with zero new
outside-index bytes and a 10,000-byte full-body ceiling. Zone save/load, nested
track arrays, neighbour portals, graph links/hops and topology accessors now have
editable Pascal. Native geometry, pathfinding, heap dispatch and topology lifetime
remain explicit boundaries. Full layouts and managed-array metadata are checked;
the old borrowed zone view is documented as non-owning.

793 CPU checks compare independent golden wire bytes, duplicate index fields,
version-zero/future tails, masks, minimum-cost portals and hop tables; 77 negative
checks cover link proofs, RTTI and allocator ABI. An owned version-marker edit
changes one byte in the complete EXE and passes revised fixtures. Natural game
save/replay execution remains unverified, and persistence is not complete.

Coverage: **202,403 /2,997,258 =6.752938853%**. The denominator and historical
proofs remain unchanged. See the [API/ownership guide](../decomp/recovered/pascal-topology-storage/README.md)
and [complete evidence](../decomp/experiments/save-replay-20/README.md).


## World grid updates and coordinates (batch21)

The main project adds **11 complete bodies /1,806 indexed bytes**, zero outside
index, below the 10,000-byte ceiling. Coordinate transforms, dirty/rectangle path
resets, temporary height/object changes and multi-level count updates are now
editable. Borrowed world/cell/context views preserve native ownership boundaries;
profile allocation/registration and native object lifetime remain engine services.
The prior batch20 verifier runs completely unchanged before the new proofs.

570 independent CPU checks, 32 replay mutations and four borrowed-layout negatives
cover count pyramids, restoration, dirty sentinels, coordinates and used offsets.
An owned dirty-reset cost edit changes one byte in the full EXE and passes revised
fixtures. Natural game/save/replay execution remains unverified.

Coverage: **204,209 /2,997,258 =6.813193926%**. The fixed denominator and older
proofs remain unchanged. See the [API/ownership guide](../decomp/recovered/pascal-topology-grid/README.md)
and [evidence](../decomp/experiments/save-replay-21/README.md).


## Zone-gradient paths and track simplification (batch22)

The main project adds **five complete bodies /2,025 indexed bytes**: three public
methods and two bounded nested helpers, zero outside index, below the 10,000-byte
ceiling. Zone-to-zone gradient construction, exact cached copying, one-pass
simplification and visibility-based masking/compaction are editable. Native
visibility/clipping, larger route processing and object lifetime remain boundaries.
Original array metadata and the old storage source stay unchanged; the point's
third word is explicitly exposed as a raw marker in this construction path.

12,395 CPU assertions cover route lengths 0..24, four visibility modes, analytic
simplification cases, all eight gradient directions, ties, missing/wrong-zone
steps, raw marker/padding bits and cached copies. Fifteen replay mutations and
eight unchanged metadata negatives run against the new carrier, after complete
unchanged batch21/batch20 verification. An owned marker edit changes exactly two
bytes in the complete EXE and passes revised fixtures. Natural game/save/replay
execution remains unverified.

Coverage: **206,234 /2,997,258 =6.880755677%**. Fixed denominator and historical
proofs remain unchanged. See the [API/ownership guide](../decomp/recovered/pascal-topology-paths/README.md)
and [evidence](../decomp/experiments/save-replay-22/README.md).


## Weighted/unit-distance searches and center routes (batch23)

The main project adds **five complete bodies /2,858 indexed bytes**: four public
methods and one nested helper, zero outside index, below the 10,000-byte ceiling.
Weighted graph search, unit-distance traversal with tied-predecessor selection,
single-target setup and cell-to-center reconstruction are editable. Portal
insertion reuses the accepted path builder. The multiplier at zone+34 is exposed
through a borrowed Single prefix; native lifetime and old metadata stay unchanged.

13,319 CPU assertions compare graph distances with independent repeated-relaxation
oracles, check route direction/costs, disconnected graphs, target and result flags,
eight center-gradient directions and portal insertion. Fifteen replay mutations
and eight unchanged metadata negatives run after complete previous verification.
An owned negative-sentinel edit changes two bytes in the full EXE and passes
revised fixtures. Native large planning and natural game/save/replay remain outside
the verified behavior scope.

Coverage: **209,092 /2,997,258 =6.976109497%**. The fixed denominator and old
proofs remain unchanged. See the [API/ownership guide](../decomp/recovered/pascal-topology-search/README.md)
and [evidence](../decomp/experiments/save-replay-23/README.md).


## Zone seed classification (batch24)

The main project now includes the complete Classify body at `007DCDF0`:
928 indexed/full bytes, zero outside-index bytes, under the 10,000-byte cap.
The already accepted135-byte TryAdjacent helper is freshly re-proved without
duplicate coverage. Regular reseeding, grid seed allocation and eight-neighbor
distance propagation retain the native tie priority and radius cutoff. The full
previous verifier chain and original metadata/allocator checks remain active.
48,035 owned CPU assertions compare independent shortest distances and check
zone predecessor chains, obstacles, radius limits and subrectangles. Six replay
mutations and eight unchanged metadata negatives also pass. The owned radius
edit is exercised through a complete EXE rebuild and revised CPU expectations.
Native factory, component finalization and incremental region maintenance remain
boundaries; natural save/replay execution is not established.
Coverage: **210,020 /2,997,258 =7.007071130%**. The denominator and historical
reports remain unchanged. See the [API and ownership guide](../decomp/recovered/pascal-topology-components/README.md)
and [evidence](../decomp/experiments/save-replay-24/README.md).


## Topology connectivity and cell-neighbor lookup (batch25)

The main project integrates two complete bodies /553 indexed/full bytes, zero
outside-index bytes, under the 10,000-byte cap. FinishBuild labels directed zone
components using the native eligible-root policy and queue services. The bounded
FindCell helper of the still-native incremental update finds the first matching
neighbor in clipped XY order; its captured caller frame is independently pinned.
The full previous proof chain and unchanged metadata/allocator checks remain active.
42,947 owned CPU assertions compare independent graph closure and exhaustive grid
expectations, including duplicate/self edges and both queue allocation models.
Six replay mutations, eight unchanged metadata negatives and four added ABI/frame
mutations also pass. The owned root-policy edit is tested through a complete EXE
and revised independent fixtures. Native queue lifetime and larger update/planning
parents remain boundaries; natural game/save/replay behavior is not established.
Coverage: **210,573 /2,997,258 =7.025521326%**. The denominator and historical
reports remain unchanged. See the [API and ownership guide](../decomp/recovered/pascal-topology-connectivity/README.md)
and [evidence](../decomp/experiments/save-replay-25/README.md).


## Incremental topology-region update (batch26)

The main project integrates the complete UpdateRegion body at `007DE2C0`:
2,237 indexed/full bytes, zero outside-index bytes, under the 10,000-byte ceiling.
The already accepted 191-byte FindCell helper is re-proved with this captured
frame without duplicate credit. Region clipping, touched-zone invalidation,
saved bounds, phase order, managed neighbor filtering, hop invalidation and cell
chain cleanup retain native behavior, including temporary zone Count writes and
partial context state after exceptions. The full previous proof chain and all
original metadata/allocator checks remain unchanged. The additional record
binding uses the unchanged parser for the complete 28-byte managed schema.
36,683 owned CPU assertions, six replay mutations, eight old metadata negatives
and three new record mutations exercise this increment. An owned secondary-context
edit is tested through a complete EXE and revised callback expectations. Child
phases remain explicit models; natural gameplay/save/replay behavior is unverified.
Coverage: **212,810 /2,997,258 =7.100156209%**. The denominator and historical
reports remain unchanged. See the [API and ownership guide](../decomp/recovered/pascal-topology-update/README.md)
and [evidence](../decomp/experiments/save-replay-26/README.md).


## Cached cell-chain routing (batch27)

The main project integrates six complete bodies /4,402 indexed/full bytes, zero
outside-index bytes, under the 10,000-byte ceiling. The recovered public route
method and five nested helpers expose cache lookup, chain tracing, directional
traversal and point construction. Native duplicates, endpoint-pair failure output,
boundary success and label-blind rollback are retained. All five helpers are also
byte-proved under an uninstalled CPU host from the same shared Pascal include;
those aliases and the prior107-byte coordinate conversion add no duplicate credit.
The complete previous proof chain and original metadata/allocator checks remain
active. 227,577 CPU assertions use exhaustive neighborhood grids, independent
cache lookup and cycle-distance/compression oracles. Thirty-six replay mutations,
eight unchanged metadata negatives and four retained-service mutations also pass.
An owned raw-marker edit is tested through the full EXE and revised CPU fixtures.
The original geometry predicate remains a modeled native boundary; natural
gameplay/save/replay behavior and malformed/nonfinite inputs are unverified.
Coverage: **217,212 /2,997,258 =7.247023780%**. The denominator and historical
reports remain unchanged. See the [API and ownership guide](../decomp/recovered/pascal-topology-contours/README.md)
and [evidence](../decomp/experiments/save-replay-27/README.md).


## Topology geometry, queries and state streams (batch28)

The main project integrates twelve complete source bodies /4,492 full bytes:
4,471 indexed bytes and21 additional finally bytes. Two prior coordinate
conversions are independently re-proved without duplicate installation or credit.
Geometry wrappers, defined component queries, graph/route distances, route-cache
cleanup and topology state streams are editable. Original undefined corner/tie
branches, discarded clamp results, native stream/resolver ownership and partial
exception state are preserved. This increment does not finish the large object
planner or geometric smoothing, and does not establish natural save compatibility.
The complete unchanged previous proof chain passes, alongside5,564 new CPU checks,
42 replay mutations, original metadata negatives, three strict zone-array
mutations and four retained-service/data mutations. The unchanged parser verifies
the additional zone-pointer array; no checker or old frozen report is modified.
An owned visibility-mode edit is verified through the complete EXE, exactly one
changed byte and revised checks against the edited source. Native geometry,
stream and object behavior remain explicit models; the game is not launched.
Coverage: **221,683 /2,997,258 =7.396193454%**; total separately reported
outside-index source is5,290 bytes. The50,000-byte ceiling is unchanged.
See the [API and preconditions](../decomp/recovered/pascal-topology-geometry/README.md)
and [complete evidence](../decomp/experiments/save-replay-28/README.md).

### Route relocation and captured helpers (batch29)

Four complete bodies add **1,083 indexed/full Pascal bytes**, bringing unique
coverage to **222,766 /2,997,258 =7.432326480%** (2,113 bodies). All four are
installed in the recovered EXE. Relocation, the default planner wrapper and two
captured-frame helpers are editable; native smoothing and full planning remain
unfinished and receive no credit. The uninstalled helper host reproduces the
native parent-frame slots and caller cleanup. Original proof/metadata/allocator
gates and the complete previous batch28 chain are freshly reproduced.
113,629 owned CPU assertions use explicit native-service models and verify
enabled-point traversal, full-record compaction, position selection and fallback.
Twelve source-proof, eight metadata, seventeen native-span and one captured-frame
negative checks reject corruption. An isolated flag6-to4 edit changes exactly one
byte of the complete EXE and passes revised CPU expectations. Borrowed prefixes
grant no native allocation or lifetime rights. Natural game/save/replay execution
remains unverified; this is a shipped increment, not completion of the planner.
[API and editing guide](../decomp/recovered/pascal-route-planner/README.md),
[full proof](../decomp/experiments/save-replay-29/proof.json),
[edit evidence](../decomp/experiments/save-replay-29/edit-demo.json).

### Complete route smoothing (batch30)

The complete `Smooth 007DB9C8` adds **3,013 Pascal bytes**:2,996 indexed and17
independently owned finally bytes. Unique indexed coverage is now
**225,762 /2,997,258 =7.532284508%** (2,114 bodies). Only this complete body is
newly installed; its two captured helpers are freshly reproved aliases of batch29
and earn no duplicate coverage. Existing Boolean/finally, CFG, metadata and
allocator checkers remain unchanged, and the complete prior proof chain executes.

26,975 owned CPU assertions cover route compaction/insertion, natural captured
frames, cell/intersection outcomes, partial False results, raw record preservation
and exception cleanup. A source edit reducing the probe step cap1.0->0.5 changes
one byte of the complete EXE and passes revised candidate-displacement checks.
Geometry decisions use explicit callbacks. The observed reserved frame word and
typed readonly XY lanes preserve the native ABI without granting allocation rights.
Known missing-endpoint/uninitialized-vector hazards and natural game/save/replay
execution remain outside verified behavior. The10,044-byte full planner remains
native; the larger task and subsystem remain open.
[API and edit commands](../decomp/recovered/pascal-route-smoothing/README.md),
[complete proof](../decomp/experiments/save-replay-30/proof.json),
[edit evidence](../decomp/experiments/save-replay-30/edit-demo.json).


### Complete object route planning (batch31)

The full `Plan 007E0D8C` is now installed editable Pascal: **one complete body /
10,044 indexed and full bytes**, without extra outside-index credit. This closes
the linked six-body source-recovery batch. It does not establish completion of
movement, topology or persistence behavior. The complete288-byte frame,
2,807-instruction closed CFG, native bindings, metadata and prior batch30 chain
are independently checked; no previous frozen report or checker is changed.

580 owned CPU scenarios verify direct paths, snapping/jitter, category recovery,
contiguous target grouping and start-zone sorting, visible endpoint trimming,
context/flags, layout and failure-state contracts using explicit service models.
Hard alternative/clip repairs, natural gameplay/saves/replays and native lifetime
remain unverified. The owned portal-expansion edit demo provides the reproducible
source -> full EXE -> revised CPU flag-contract workflow.
[API, ownership and editing guide](../decomp/recovered/pascal-route-planning/README.md),
[complete evidence](../decomp/experiments/save-replay-31/proof.json),
[owned edit evidence](../decomp/experiments/save-replay-31/edit-demo.json).

### Map navigation-pool update (batch32)

Two complete editable bodies, `Cleanup 007D816C` and `Update 007D8A14`, add
**4,596 indexed / 4,610 full bytes**, including 14 outside-index finally/epilogue
bytes. Both are installed in the recovered EXE using the original strict
MAP/CFG/SEH/address checkers unchanged. The entire batch31 proof chain is retained
and freshly reproduced. This increment updates navigation labels from terrain;
it does not establish completion of a save/replay format or the larger subsystem.

74 owned CPU scenarios /34,637 checks cover golden cleanup grids, eight ordered
height samples per tile, slope/material labels, protected values, dirty/cache
state and managed-string exceptions. Native services and sampling use explicit
models; natural gameplay, sampler execution and malformed data remain unverified.
An owned dirty-policy edit rebuilds the full EXE, changes exactly one byte and
passes revised CPU goldens.
[API and ownership](../decomp/recovered/pascal-navigation-pool/README.md),
[complete evidence](../decomp/experiments/save-replay-32/proof.json),
[owned edit evidence](../decomp/experiments/save-replay-32/edit-demo.json).

### Pool collision/cache/resize (batch33)

Eleven complete editable bodies add **3,195 indexed/full bytes**, without outside-
index credit. Cell/pool construction, occupancy scans/cache, cell-label changes,
rectangle refresh, rotated collision masks and destructive storage/profile resize
are installed in the recovered EXE. Full108-byte pool size, all four managed
slots,32-byte cells and original native factory VMT/allocation sizes are checked.
A separate exact eight-byte constructor envelope preserves the original strict
checkers; the entire unchanged batch32 proof chain is freshly reproduced.

72 owned CPU scenarios /5,558 assertions cover collision/cache goldens,25 dimension
pairs, dyadic profile sizes, rotated/clipped masks, rounding, constructor defaults
and injected model-factory failures. Model lifetime balances to zero; natural
engine lifetime, rendering and destructive-resize failure recovery remain open.
The original clear-cache behavior on1-to0 label changes is preserved and tested.
An owned ResetLabels dirty-policy edit rebuilds a full EXE with exactly one byte
changed and passes revised CPU goldens.
[API, ownership and constraints](../decomp/recovered/pascal-pool-collision/README.md),
[complete proof](../decomp/experiments/save-replay-33/proof.json),
[owned edit evidence](../decomp/experiments/save-replay-33/edit-demo.json).


## Pool lifetime and request wrappers (batch34)

The complete274-byte TXWorld destructor and sixteen worker wrappers /340 indexed
bytes are now installed from Pascal. Two setters /22 bytes were already accepted
experimental source and are integrated without duplicate credit: the new coverage
is318 indexed and274 outside-index bytes. The index denominator and all old frozen
reports/checkers stay unchanged.

The full108-byte owning pool layout, all four managed fields, original native
VMT/destructor slot, complete MAP/CFG/finally bodies and retained service preimages
are checked.81 owned CPU assertions exercise destruction order, managed profile
finalization, worker guards, option fields, every request argument, normal/exception
string balance and failed-stop ownership. An owned absent-worker-policy edit reaches
the full EXE as exactly two changed bytes and passes revised CPU checks. Native OS
threading/queues and collection destructors remain explicit models; partial native
construction failure and natural game/save/replay execution are not established.
[API and lifetime limits](../decomp/recovered/pascal-pool-lifecycle/README.md),
[complete proof](../decomp/experiments/save-replay-34/proof.json).


## Worker queue and priority (batch35)

Nine complete bodies /659 native bytes are proved:531 indexed and128
outside the fixed index. Eight bodies are installed by the new layer; the7-byte
QueueCount was already installed by the base primitive layer and is reused once.
New coverage is524 indexed
and128 outside-index bytes. The two callbacks have independent native method-pointer
references and complete CFG ownership. Full52-byte TPathData allocation and its
managed String field are checked; original native VMTs remain in use. Worker/list/
actor prefix views do not authorize native allocation or destruction.

20,651 CPU scenarios /41,388 assertions cover bounded priority combinations,
submission payloads and managed references, duplicate/reuse/stale markers, urgent
swaps, all-duplicate cancellation, callbacks, four thread-state pairs and original
failure side effects. An owned urgency-convention edit changes one branch byte in
the full EXE and passes revised CPU callers. OS threads, synchronization, priority
and list services remain explicit models; concurrent engine/save/replay behavior
and shutdown races are not established. Prior checkers/reports and the fixed
index denominator remain unchanged.
[API, ownership and failure contracts](../decomp/recovered/pascal-worker-queue/README.md),
[complete proof](../decomp/experiments/save-replay-35/proof.json).


## Topology game/script API (batch36)

All61 Topology-prefixed entries add **6,115 indexed/full native bytes**, with no
outside-index increase. Creation, object/group registration, path planning,
settings, cell/zone/track/neighbour queries, region/weighted/graph searches,
collision contours and topology file wrappers are installed from editable Pascal.
All public stdcall arguments/returns, the original84-byte topology factory,
inherited managed fields and borrowed context/weight views have explicit proofs.
Existing recovered storage/search/planner/geometry bodies remain reused.

415 owned CPU assertions /67 scenarios cover defaults, layouts, indices/strides,
retained-call arguments, repeated context lookup, managed strings, constructor
assignment and original exception side effects. The legacy High-1 goal-flag loop
and contour angle behavior are preserved. An owned zero-column-policy edit
rebuilds a full EXE with exactly one branch byte changed and passes revised CPU
goldens. Context, handles, constructor and remaining native services use explicit
models or earlier accepted source; natural script/game/save/replay execution is
unverified. This ships the API increment, not the complete scripting or persistence
subsystem. Old frozen proofs/checkers and the fixed denominator stay unchanged.
[API, ownership and supported edits](../decomp/recovered/pascal-topology-api/README.md),
[complete evidence](../decomp/experiments/save-replay-36/proof.json),
[owned edit evidence](../decomp/experiments/save-replay-36/edit-demo.json).


## Save/replay tail dependencies (batch37)

25 complete bodies add **1,306 indexed +14 outside-index =1,320 full bytes**:
track/decal section readers, library writing, item/tile lookup, packing and
camera/composite state dependencies, Variant constants, variable construction and
terrain writing.131,172 owned CPU checks include exact terrain output and original
failure side effects. Native factory/GC layouts and retained helper ABI boundaries
are explicit; fixtures do not establish successful library document serialization
or natural game/map/save/replay behavior.

This closes25 of44 eligible bodies from the known tail;19 /5,915 indexed bytes
remain. Four stock/empty inventory entries earn no source credit. The save/replay
subsystem is still incomplete. Existing frozen proofs and denominator are unchanged.
[API, ownership, edits and remaining scope](../decomp/recovered/pascal-save-tail/README.md),
[complete proof](../decomp/experiments/save-replay-37/proof.json),
[owned source-to-full-EXE edit](../decomp/experiments/save-replay-37/edit-demo.json).


## Save/replay closure increment (batch38)

Thirteen complete bodies add **3,391 indexed +100 outside-index =3,491 full native bytes**:
packet stream/raw reading, descriptor argument lookup, encoded group handles,
player writing, deferred reference resolution, value writing, the complete player
constructor, water attachment, OSW full names/set writing, typed-node loading and
terrain pattern retrieval. The main recovered build installs all thirteen.
397 owned CPU checks cover the declared fixture scope. The source-to-full-EXE
water-default edit100->101 changes exactly one native immediate and is checked
by the CPU fixture. Native engine execution is outside this increment.

Current source coverage is **255,251 /2,997,258 =8.516150428%**; main build
**2,170 bodies /250,425 indexed /256,262 full bytes**. The fixed denominator,
all earlier source and frozen checkers remain unchanged. A versioned compiler
profile omits path-dependent assertion literals in uninstalled carrier helpers;
all installed bodies still require complete native byte/CFG/ABI proofs. The
original engine assertion helper remains bound and installed as before.

**Save/replay/map formats are not complete.** Of the19 known tail candidates,
6 /2,524 indexed bytes still lack a complete byte match. A table-aware audit
covers250 installed serialization roots with zero undecoded roots. It identifies
35 additional retained direct serialization boundaries /17,237 indexed bytes,
65 unclassified direct targets and1,310 virtual/indirect callsites. These are
separate inventories, not a summed estimate of all remaining format code.
Virtual receivers, format ownership, versions, malformed inputs and representative
round trips still need review. Earlier "known tail" inventories were not closure
proofs for the entire subsystem.

[API, ownership and reproducible edits](../decomp/recovered/pascal-save-closure/README.md),
[complete body evidence](../decomp/experiments/save-replay-38/proof.json),
[source-edit evidence](../decomp/experiments/save-replay-38/edit-demo.json),
[closure audit](../decomp/experiments/save-replay-38/closure-audit.json).


Batch39 integrates group Load/Save at `007B0598`/`007B0E38`: **2 complete bodies /4,124 indexed +28 outside-index =4,152 full bytes**. Coverage is **259,375 /2,997,258 =8.653742854%**; the main source build contains2,172 bodies /254,549 indexed /260,414 full bytes. The unique source total is2,252 bodies /265,240 full bytes, including80 additional experimental bodies. The denominator and historical frozen evidence are unchanged.

Complete byte/CFG/address proofs, actual432-byte group/managed-field metadata, the original native member class-test slot and imported clock pointer-cell contract accompany385 owned CPU assertions and16 negative mutations. The owned optional-formation Boolean edit builds complete EXEs with exactly one changed byte;409 fixture assertions observe both added child chunks. No game or installed files are touched. Native child codecs are explicit model boundaries in these CPU fixtures.

The bounded audit decodes252 installed roots. **Save/replay/map formats remain incomplete**: six known candidates /2,524 indexed bytes still have unmatched compiler output;38 retained direct child serializers /14,427 indexed bytes and unresolved virtual calls remain. The latter is a lower bound within the declared roots, not an estimate of all missing code. Successful representative real-file loading, native object lifetime and post-load behavior still require validation. Failed research prototypes and generated compiler products stay outside Git.

[Group API and ownership](../decomp/recovered/pascal-group-streams/README.md), [body/CPU evidence](../decomp/experiments/save-replay-39/proof.json), [source edit](../decomp/experiments/save-replay-39/edit-demo.json), [frontier audit](../decomp/experiments/save-replay-39/closure-audit.json).


Fresh validation DAG maintenance (4 November 2026): no new source coverage. The immutable historical archive retains all48 verification obligations through32 standalone roots; unchanged verifier36 freshly checks20..35, reducing that chain from153 to17 executions. Original checkers, Pascal and frozen reports remain unchanged. Sequential same-commit archive measurements: 4131.050 s -> 976.291 s (4.231x); new scheduler additionally passes38 rejection tests and8 real corrupted-input trials with positive controls before/after. No cross-run execution cache, game launch or new packages. [Runner, quality checks and scope](../decomp/experiments/validation-dag-01/README.md).

Batch40 installs **16 complete child-stream bodies /3,391 indexed +42 outside-index =3,433 full bytes**. Unique source coverage is **262,766 /2,997,258 =8.766879595%**. The main source build contains2,188 bodies /257,940 indexed /263,847 full bytes; the unique total is2,268 bodies /268,673 full bytes with5,907 separately counted outside-index bytes. All previous frozen proof inputs and the denominator are unchanged. Full MAP/CFG/ABI proofs,93 rejection tests and4,414 owned CPU assertions cover the shipped increment. An actual first-flag selector edit builds complete baseline/edited EXEs, requires exactly one mask-immediate-byte difference and observes the changed encoding across256 flag combinations. No game process or installed files are used. The bounded frontier still retains22 previously named child serializers /11,036 indexed bytes, the six original difficult candidates and unresolved virtual/factory/post-load work; saves/replays/maps remain incomplete. [API and ownership](../decomp/recovered/pascal-child-streams/README.md), [fresh proof](../decomp/experiments/save-replay-40/proof.json), [source edit](../decomp/experiments/save-replay-40/edit-demo.json), [bounded frontier](../decomp/experiments/save-replay-40/frontier.json).


Batch43 deferred the six difficult original save/replay/schema/profile functions with zero source credit: full byte/CFG mismatches remain and the shared claim was released. Research prototypes remain ignored; saves/replays/maps are still incomplete.

GLScene-derived bitmap/colors, batch44: **11 complete production bodies /1,496 indexed native bytes**. Main source:2,222 bodies /271,902 indexed /277,892 full; unique union:2,302 bodies /276,728 indexed /282,718 full, **9.232705359%** of the unchanged2,997,258-byte index. The native `TOSWBitmap32` has24bytes, while the source prefix has20; the unmodeled native tail is preserved and source VMTs/helpers are not installed. Full MAP/CFG/address proof,115 rejection trials, three Python -O refusals and33,582,040 owned CPU assertions cover the increment, including all RGB combinations for two alpha operations, independent brightness/gamma LUTs and all25 color-vector imports. An actual alpha-divisor edit changes one byte of a complete EXE and the exhaustive fixture observes it. Image-file decoders, rendering and native bitmap lifetime remain untested. [API/ownership](../decomp/recovered/pascal-bitmap-cpu/README.md), [proof](../decomp/experiments/glscene-bitmap-44/proof.json), [source edit](../decomp/experiments/glscene-bitmap-44/edit-demo.json). No old checker/frozen report, denominator, installed game or dependency changed.


Bitmap export, batch45: **1 complete production body /231 indexed native bytes** at004C25FC. Main source:2,223 bodies /272,133 indexed /278,123 full; unique union:2,303 bodies /276,959 indexed /282,949 full, **9.240412404%** of the unchanged2,997,258-byte index. Full Pascal/MAP/CFG proof, actual borrowed20/native24 bitmap extents, real D7 TBitmap60/TGraphic40 metadata and seven complete stock spans accompany16,218 owned CPU/VCL assertions,17 corruptions, one rejected layout edit with a restored positive control, and three Python -O refusals. Tests cover new/provided bitmap ownership, BGRA/vertical/alpha semantics, source/canary preservation, actual memory BMP RGB roundtrips and scanline faults. An actual alpha-source edit changes one memory displacement byte of the full EXE and exports green as alpha. Native import004C2528 and unindexed alpha routines remain deferred with zero credit; natural game assets/rendering/native lifetime are not validated. [API/ownership](../decomp/recovered/pascal-bitmap-exchange/README.md), [proof](../decomp/experiments/bitmap-exchange-45/proof.json), [source edit](../decomp/experiments/bitmap-exchange-45/edit-demo.json). Previous frozen reports/checkers, the denominator, installed game and dependencies remain unchanged.


Mesh geometry, batch46: **56 complete production bodies /9,822 indexed bytes** plus40 complete inline case-table bytes,9,862 full bytes. Main source:2,279 bodies /281,955 indexed /287,985 full; unique Pascal union:2,359 bodies /286,781 indexed /292,811 full, **9.568111921%** of the unchanged2,997,258-byte index. Complete MAP/CFG/constructor/case/relocation proofs retain all original checkers. The ABI contract checks11 class extents,20 installed virtual slots,10 imports and the native captured-normal-helper frame.7,951 owned CPU/model checks cover normals, five face-group modes, scatter/tangent geometry, bounds, primitive state and child faults, extra-UV quirks, morph/skin/cache dispatch and GL-call/expanded-buffer traces;240 corruptions are rejected, plus three Python -O refusals. A controlled default primary-UV edit reaches the complete EXE as exactly one immediate byte. Translate004F7544, helper004F7554 and delayed-finally list extraction004FB3F0 remain uncredited; the general renderer, child/native services, dynamic skeleton class and natural asset/save/replay/rendered behavior remain boundaries. No carrier VMT or fixture model is installed. This is a usable source/proof/edit increment, not closure of the full mesh subsystem. [API/ownership](../decomp/recovered/pascal-mesh-geometry/README.md), [proof](../decomp/experiments/mesh-geometry-46/proof.json), [source edit](../decomp/experiments/mesh-geometry-46/edit-demo.json).

3DS support, batch47: **45 complete production bodies / 8,451 indexed bytes** plus 402 complete case-table/finally bytes, 8,853 full bytes. Main source: 2,324 bodies / 290,406 indexed / 296,838 full; unique Pascal union: 2,404 bodies / 295,232 indexed / 301,664 full, **9.850069630%** of the unchanged 2,997,258-byte index. Complete MAP/CFG/constructor/case/SEH/relocation proofs reuse all existing strict checkers. Five class layouts/parents, five installed virtual slots, recursive managed material/mesh/node descriptors and four imported defaults match native metadata. 67,294 owned CPU assertions cover all16-bit node tags, primitive/key reads, cache ownership/release, modeled parent graphs and synthetic nested/XDATA streams; 220 corruptions and three Python -O runs are rejected. An actual database material-dirty default edit changes exactly one byte of the complete EXE and passes the revised fixtures. All45 support candidates are recovered, while the payload decoder, OSW import/conversion, utilities, file-factory/destructor lifetime and natural/rendered assets remain native or untested. Source VMTs and fixture models are not installed. [API/ownership](../decomp/recovered/pascal-3ds-support/README.md), [proof](../decomp/experiments/3ds-support-47/proof.json), [source edit](../decomp/experiments/3ds-support-47/edit-demo.json).

3DS payloads, batch48: **2 complete production bodies / 8,635 indexed bytes** plus 398 independently owned case-table/finally bytes, 9,033 full bytes. Main source: 2,326 bodies / 299,041 indexed / 305,871 full; unique Pascal union: 2,406 bodies / 303,867 indexed / 310,697 full, **10.138166284%** of the unchanged 2,997,258-byte index. Complete decoder0054C79C and raw release00547C2C now compile from Pascal. A separate strict case/copy/finally profile admits only canonical A5/F3A5 and pins frame zeroing and managed cleanup during edits; all old checkers and frozen inputs remain unchanged. 3,582 owned CPU assertions,37 corrupted-evidence refusals, five compatibility mutations and four Python -O refusals cover the stated scope. An actual box-map loop edit reaches a complete EXE as one changed byte and passes revised fixtures. All old ledger obligations run freshly in an exact batch47 archive, separately from the current full build/source/edit proof. Native VMTs, helpers, factory/destructor policy and OSW3DS conversion remain native. The original raw release does not finalize managed payload strings; this behavior is preserved and documented. Natural assets, game rendering and malformed-input robustness are untested. [API/ownership](../decomp/recovered/pascal-3ds-payload/README.md), [proof](../decomp/experiments/3ds-payload-48/proof.json), [source edit](../decomp/experiments/3ds-payload-48/edit-demo.json).

OSW3DS import, batch49: **3 complete production bodies /1,998 indexed bytes** plus46 independently owned finally bytes,2,044 full bytes. Main source:2,329 bodies /301,039 indexed /307,915 full; unique Pascal union:2,409 bodies /305,865 indexed /312,741 full, **10.204827212%** of the unchanged2,997,258-byte index. Import0054F314, captured DuplicateVertex0054F230 and capabilities0054EFD8 compile from real Pascal. Source/native20-byte reader views,96-byte mesh and36-byte group factories, managed resource name, virtual slots0x10/0x20, exact captured frame and two ordinary finally frames are checked.133,945 owned CPU assertions,84 corruptions,39 retained native pins and three Python -O refusals accompany a one-byte full-EXE orientation edit with revised normal expectations. Existing backend, old checkers, source and frozen proofs remain unchanged. Material typed-except0054EFE4 and four ASM bit services stay native; extraction/factory/vector/material implementations in CPU fixtures are explicit uninstalled models. Natural assets, texture loading, rendering, native lifetime and hostile-input/allocation-failure behavior remain unverified. [API/ownership](../decomp/recovered/pascal-3ds-import/README.md), [proof](../decomp/experiments/3ds-import-49/proof.json), [source edit](../decomp/experiments/3ds-import-49/edit-demo.json).

3DS materials, batch50: **45 complete production bodies /5,619 indexed bytes**
plus421 independently owned table/handler/finally bytes,6,040 full bytes.
Main source:2,374 bodies /306,658 indexed /313,955 full; unique Pascal union:
2,454 bodies /311,484 indexed /318,781 full, **10.392298561%** of the unchanged
2,997,258-byte index. Material helper0054EFE4, MAT_ENTRY00548A18, bitmap parser,
initializers and CPU texture/library state now compile from Pascal. The separate
strict typed-except profile preserves all older checkers and admits one explicit
backend dispatch; old obligations execute freshly in an exact batch49 archive.
7,374 owned CPU assertions,207 corruptions,three compatibility mutations and four
Python -O refusals accompany an actual one-byte full-EXE material-mode edit.
Native factories/VMTs, naming, decoding/extraction wrappers, image codecs,
notifications/rendering and74 provisional candidates remain boundaries. Natural
assets, native lifetime, GPU and allocation-failure behavior are unverified.
[API/ownership](../decomp/recovered/pascal-3ds-material/README.md),
[proof](../decomp/experiments/3ds-material-50/proof.json),
[source edit](../decomp/experiments/3ds-material-50/edit-demo.json).


3DS mesh extraction batch51 (5 November 2026): **32 complete Pascal bodies /
6,410 indexed +112 outside-index =6,522 full bytes** are installed in the main
recovered project. Mesh counts/extraction, vertices/faces/UV/vertex flags,
smoothing, material groups, matrix/boxmap/mapping/procedural data and object
flags are connected to the existing reader. Chunk ordering/search/list updates,
exact error helpers and mesh/material/light/camera/motion releases are included.

Main source:2,406 bodies /313,068 indexed /320,477 full; unique Pascal union:
2,486 bodies /317,894 indexed /325,303 full, **10.606160698%** of the unchanged
2,997,258-byte index. Outside-index source totals7,409 bytes. Experimental80
bodies /4,826 indexed bytes and DCU94 /4,115 bytes remain separate.

67,936 owned CPU assertions and211 negative trials accompany complete native/
MAP/CFG proofs,17 semantic imported-slot contracts and the explicit incoming
EDX aggregate-result ABI. A supported map-scale edit changes exactly one byte
in the full EXE and passes revised CPU expectations. Existing sources/checkers/
frozen reports and historical verifier routing remain unchanged. Original raw
managed-name cleanup limitations remain explicit; no natural-asset, rendering,
hostile-input, allocation-failure or complete3DS-subsystem claim is made.

[API and ownership](../decomp/recovered/pascal-3ds-mesh/README.md),
[proof](../decomp/experiments/3ds-mesh-51/proof.json),
[source edit](../decomp/experiments/3ds-mesh-51/edit-demo.json).


MD2 frame import and morph ownership batch52 (5 November 2026): **23 complete
Pascal bodies /1,439 indexed +860 outside-index =2,299 full bytes** are installed.
The reader owns one contiguous model allocation; the importer creates decimal-
named frame targets, reverses triangles, converts UV, rebuilds normals and
selects pose0. Morph target/list/mesh lifecycle, primitive serialization, owner
repair, translation, clearing and pose copying are included. The154-byte Lerp
entry remains native after unmatched register allocation; no source credit.

Main source:2,429 bodies /314,507 indexed /322,776 full; unique Pascal union:
2,509 bodies /319,333 indexed /327,602 full, **10.654171246%** of the unchanged
2,997,258-byte index. Outside-index source totals8,269 bytes. Experimental80
bodies /4,826 indexed bytes and DCU94 /4,115 bytes remain separate.

5,771 owned CPU assertions and130 negative trials accompany full native/MAP/CFG,
class/managed-field/virtual-slot evidence and two uncredited stock RTL ABI spans.
The source UV edit V=-T to V=Abs(T) changes exactly three bytes in a complete
EXE and passes revised CPU expectations. Source VMTs/service models are not
installed. Natural assets, actor scheduling, rendering, malformed-input safety
and native engine lifetime remain unverified.

A bounded audit accounts for all38 indexed Utils3DS entries and their complete
bodies/alignment/literal pools. Historical high-level light/camera/keyframer
getters add no indexed candidate there; raw decoding was already accepted in
batch48. This is not a completeness claim for the whole EXE. Historical sources,
checkers, evidence and verifier routing remain unchanged.

[API and ownership](../decomp/recovered/pascal-md2-model/README.md),
[proof](../decomp/experiments/md2-model-52/proof.json),
[source edit](../decomp/experiments/md2-model-52/edit-demo.json),
[bounded3DS audit](../decomp/experiments/md2-model-52/3ds-frontier.json).

## Model formats53: LWO graph/mesh import and OBJ/MTL text

108 new complete Pascal bodies /11,666 full native bytes:9,920 indexed and1,746
outside-index bytes. Installed in `recovered/project.json`; original VMTs and
retained material/math/allocation boundaries stay native. LWO graph ownership,
normals and per-corner UV import, OBJ buffered lines/errors and MTL
normalization/property/default-vector lookup are editable source increments.
23 class contracts,74 selected virtual bindings,504 negative cases and4,506
owned CPU checks pass. A real LWO path-policy edit changes one immediate byte
in the full EXE and passes revised fixtures. MTL constant-pool edits remain
rejected by the existing builder. Old checkers/reports remain unchanged.

Main source:2,537 bodies /324,427 indexed /334,442 full; unique Pascal union:
2,617 bodies /329,253 indexed /339,268 full, **10.985140418%** of the unchanged
2,997,258-byte index. Outside-index source totals10,015 bytes. Experimental80
bodies /4,826 indexed and DCU94 /4,115 remain separate and unchanged.
Natural assets, engine lifetime, GPU, texture loading, malformed-input safety and
allocation failure are not claimed. OBJ mesh loading/export and LWO material
services remain native. See [module API/ownership guide](../decomp/recovered/pascal-lwo-model/README.md).

## Validation cache54

An opt-in path adds content-addressed Delphi/NASM artifacts, exact-baseline reuse,
an authenticated immutable-history certificate and isolated bounded verifier
execution. Original checkers, default CLI and frozen historical reports remain
unchanged. Fresh preservation checks and all new obligations remain mandatory;
unknown dependencies refuse caching. This maintenance grants zero source credit:
the unique Pascal union remains329,253 /2,997,258 bytes, **10.985140418%**.
See [commands, trust boundaries and regression evidence](../decomp/experiments/validation-cache-54/README.md).

Measured history: cold 8271.6s, warm 26.4s; complete baseline: cold 310.8s, warm 44.1s. The independent original12-command comparison took 9605.4s. These are stage timings, excluding additional fresh module checks; see the benchmark measurement note.

## Model assets55

55 complete editable OBJ/actor bodies are installed:9,062 full /7,943 indexed
bytes, including the original OBJ stream loader and exporter.16 class contracts,
10 selected virtual bindings,283 negative cases and1,948 owned CPU checks pass.
An actual SetAnimations edit changes one immediate byte in the full EXE and
passes revised fixtures. Native scene/material/skeleton services remain explicit.
Main source:2,592 bodies /332,370 indexed /343,504 full. Unique Pascal union:
2,672 bodies /337,196 indexed /348,330 full, **11.250149303%**. Outside-index
source totals11,134 bytes. The denominator and old frozen proofs are unchanged.
This does not complete all asset formats or animation. See the
[module API and limits](../decomp/recovered/pascal-model-assets/README.md).


## Typed list operations56

25 additional complete Pascal bodies /1,011 indexed and full bytes are installed
for base-list sizing/reset/delete/reverse, typed vector/scalar access and stacks,
integer removal/search/series. Unique source union:2,697 bodies /338,207 indexed /
349,341 full bytes = **11.283880133%**; main source:2,617 bodies /333,381 indexed /
344,515 full bytes = **11.122866300%**. The11,134 outside-index bytes and fixed
2,997,258-byte denominator are unchanged. Candidate pools are not coverage.

Seven class layouts, the installed base Assign slot, imported zero vectors,
99 negative cases and15,379 owned CPU checks accompany complete Pascal/MAP/CFG
proof. A real AddSerie direction edit changes exactly one opcode byte at004AA6E2
in the full EXE; revised CPU expectations pass. Native constructors, memory and
search dependencies remain uninstalled fixture models; native VMTs are preserved.
No engine lifetime, rendered frame or natural asset validation is claimed.
[API and ownership](../decomp/recovered/pascal-vector-lists/README.md),
[fresh proof/edit obligations](../decomp/experiments/geometry-math-56/README.md).

## OpenGL loader/context helpers57

117 new complete Pascal bodies add30,091 full bytes:28,891 indexed +1,200
outside-index. Unique source union:2,814 bodies /367,098 indexed /379,432 full
bytes = **12.247794484%**. Main source:2,734 bodies /362,272 indexed /374,606
full bytes = **12.086780651%**. Outside-index total12,334; denominator2,997,258
is unchanged. This is a partial integrated GL API, not complete rendering recovery.

Named GL/WGL lookup and249 flags, cached driver queries, texture-coordinate
routes and selected context/handle/shader/manager helpers are editable.15 class
contracts,12 virtual bindings,426 negative cases and6,938 owned CPU checks pass.
The large loader has a separate exact named grammar; old graph/SEH checkers and
frozen proofs are unchanged. The complete baseline is byte-exact. A renderer-digit
source edit changes one CMP immediate in the full EXE and passes revised fixtures.
Original driver/import/lifetime boundaries and all engine VMTs remain explicit;
no game, natural GPU context, rendered frame or real driver validation is claimed.
[API/ownership](../decomp/recovered/pascal-opengl/README.md), [proof/edit obligations](../decomp/experiments/opengl-loader-57/README.md).

## Gameplay script API registration58

13 complete production Pascal bodies add **61,985 full=indexed bytes**, zero
outside-index. Unique source union: **2,827 bodies /429,083 indexed /441,417 full
bytes =14.315851355%**. Main source: **2,747 bodies /424,257 indexed /436,591 full
bytes =14.154837521%**. The fixed denominator remains2,997,258 indexed bytes;
12,334 outside-index bytes remain separate. Experimental source and stock DCU
counts are unchanged.

The shipped increment registers3,639 exact script declarations for objects,
groups, environment, map values, players, calendar, GUI, triggers, user values,
behaviours, query machinery and parsers. Named bindings retain3,637 original
native handler entries; their implementations and the compiler/VM are not
recovered or counted by this batch. Borrowed dispatch prefix and slot30 are
proven; no full owning VM object layout or callback ABI is claimed.

Complete MAP/CFG/relocation proofs and366 rejection tests supplement39,017 owned
CPU assertions against independently decoded native registration traces. The
baseline complete EXE is byte-exact. A real environment-registration return-status
edit changes exactly two opcode bytes in the complete EXE and passes the revised
CPU expectations. Game/VM execution remains outside this fixture evidence.
No older checker, frozen report or validation cache policy is changed.

[API/ownership](../decomp/recovered/pascal-script-api/README.md),
[proof and edit obligations](../decomp/experiments/script-api-58/README.md).

## Script gameplay API59

**2,079 actual handler bodies /75,905 indexed bytes** plus **five registration
bodies /18,363 indexed +15 outside-index bytes** are installed in the main
project. Total increment: **2,084 bodies /94,268 indexed /94,283 full bytes**.
Unique source union: **4,911 bodies /523,351 indexed /535,700 full bytes
=17.460992681%**. Main source: **4,831 bodies /518,525 indexed /530,874 full
bytes =17.299978847%**. The denominator remains2,997,258 indexed bytes;
12,349 outside-index bytes remain separate. Experimental/DCU counts are unchanged.

Typed source entry points expose object/group/GUI/world/player/calendar,
map/network/file, state/behaviour, query/parser, audio and editor access and
native-method adapters. The remaining registrars preserve873 function entries,
36 variable bindings and56 type/constant declarations. Recovered callbacks
refer to actual Pascal entries. VM/compiler, opaque native engine helpers,
variable factories and native owners remain separate boundaries, with zero
source credit for their models, linkage identities or VMTs.

All bodies pass full MAP/CFG/relocation proof; the network finally uses the old
strict checker unchanged. Independent ABI parsing checks every public interface
and25 byref arguments.16,306 owned CPU assertions cover layouts, representative
real field/string/virtual/reference APIs and all965 original registrar events;
11,036 malformed inputs are rejected. The complete baseline EXE is exact.
A real missing-object fallback edit changes exactly two opcode bytes in the
complete EXE and passes revised CPU expectations. VM/game/network/rendered
behavior is not claimed by these fixture tests.

[API/ownership and supported edits](../decomp/recovered/pascal-script-gameplay/README.md),
[independent proof/edit obligations](../decomp/experiments/script-gameplay-59/README.md).


## Числовые script ABI и геометрия построения группы — этап60

**94 новых полных production Pascal-тела /5 558 индексных и полных байт**:
88 числовых script API и шесть настоящих kernels геометрии группы. Уникальные
исходники: **5 005 тел /528 909 indexed /541 258 full bytes =17,646428836%**.
Основная сборка: **4 925 тел /524 083 indexed /536 432 full bytes =17,485415003%**.
Знаменатель2 997 258 и12 349 внеиндексных байт не меняются; experimental Pascal
и штатные DCU остаются отдельными. Повторы API, linkage shims и модели не засчитаны.

Четыре угла, центры первого/последнего рядов, выбор основного/резервного направления
и несимметричные масштабы построения доступны как типизированные editable kernels
за установленными API. Scalar defaults, значения object/group/GUI/map/world
и12-байтные record results включены в `recovered/project.json`. Borrowed-префиксы
группы332 байта и formation76 байт не дают owning lifetime. Два float-запроса
сохраняют стековые аргументы через промежуточный getter; отброшенные результаты
сохраняют исходный порядок вычисления.

Полные Pascal/MAP/index/CFG/relocation proofs используют старые bounds/SEH checkers.
39 189 собственных CPU assertions упражняют все94 настоящих тела;572 отрицательных
случая отвергают повреждения proofs, границ, кода, returns, ABI и serialized PE.
Настоящая source-правка выбора направления меняет ровно один conditional opcode
в полном EXE и проходит revised CPU expectations. Native service/math models
явные и не устанавливаются. VM, игровые кадры, rendering, native allocation/lifetime,
нулевые векторы и особые числовые значения не проверены.

При сверке зависимостей обнаружены три старые векторные реализации set0 с inline
asm, которые прежний ledger классифицирует как Pascal. Метрики выше следуют этому
ledger; исправление исходного baseline требует отдельного аудита/cache epoch.
Новый прирост не содержит inline asm и не учитывает эти зависимости повторно.

Завершён меньший связанный объём, чем запрошенные100–200KB. Фронтир оставшихся
1 777 script-тел /182 440 байт дал307 скомпилированных кандидатов и94 exact API
(шесть camera-event bindings исключены). Три дополнительно обследованных крупных
native-метода содержат72 276 индексных байт и сложные movement/frame/geometry
границы. Зачёт недоказанных тел или ослабление старых checkers не дали бы
пригодного модуля. Claims всех неустановленных кандидатов освобождены;
точный94-body claim сохранён для локальной передачи. Scripting и движение групп
остаются незавершёнными подсистемами.

[API, владение и правки](../decomp/recovered/pascal-script-numeric/README.md),
[свежие доказательства и ограничения](../decomp/experiments/script-numeric-60/README.md).


Regex62 installs **37 complete compiler/parser/property bodies /8,255 indexed
+85 outside-index =8,340 owned bytes**. Fresh full proofs,173 negative controls
and650 owned source checks accompany native/source class sizes336/20. The actual
Pascal HexDig edit changes one complete-EXE byte; each mapped image passes16,166
checks across all256 byte inputs, hidden-frame/virtual-callback ABI, stack and
callee-saved registers. Constructor, matcher, error/escape helpers and natural
engine lifetime remain explicit native boundaries. The whole regex engine is
not complete. [API and limits](../decomp/recovered/pascal-regex/README.md),
[fresh proof](../decomp/experiments/regex-62/README.md).


## Environment colours62

Installed six complete Pascal bodies /13,276 new indexed /13,304 owned bytes.
The borrowed item/table views expose RGBA, fog/scalars,24 hourly defaults and
legacy value-map/CSV readers.31 negative controls,3,355 source checks and14,325
mapped checks per actual baseline/edited full EXE passed. A Pascal change to
hour0 SkyDomeTop.R255->254 changes exactly one EXE byte. The four installed
bodies stay unchanged in memory; retained string-clear uses an explicit owned
callback. Native constructors/VMT/lifetime, VFS and rendering remain boundaries.
The historical CSV MoonAmbient alpha-column27 behavior is preserved.

[API and ownership](../decomp/recovered/pascal-environment-colours/README.md),
[fresh evidence and behavior scope](../decomp/experiments/environment-colours-62/README.md).


## FMOD loader62

Two complete Pascal bodies /3,921 new indexed bytes: a named226-export loader
and an idempotent module unloader. All names/terminators/slots/initial states are
pinned, with239 refused corruptions and466 owned source checks. An actual Pascal
fallback-branch edit changes one full-EXE byte; each mapped image passes286,144
checks including PE HIGHLOW relocation,226 lookup names/slots and ABI. DLL services
are three explicit owned callbacks; no real library, game, audio or device runs.
Twelve additional exports remain opaque Pointer signatures. The regression edit
is counterfactual, not a recommended deployed loading policy.

[API and boundaries](../decomp/recovered/pascal-audio-loader/README.md),
[fresh evidence](../decomp/experiments/audio-loader-62/README.md).


## Render settings62

Six installed Pascal methods add4,634 indexed /4,674 owned bytes. Typed borrowed
views expose shader paths/caches, HDR and river parameters.48 negative controls,
3,605 source checks and253,520 mapped checks per complete baseline/edited EXE
passed. One Pascal field-selection edit changes one EXE byte. Real VFS/GPU,
native exception unwinding and owning lifetime remain boundaries.

[API and ownership](../decomp/recovered/pascal-render-settings/README.md),
[evidence and limits](../decomp/experiments/render-settings-62/README.md).


## Scene profiles62

Eleven installed Pascal bodies add6,473 indexed /6,541 owned bytes, with named
UI/map profiles, water uniforms and eight scene parameter views.104 refused
corruptions and297,792 source CPU checks passed. An actual Pascal MinWidth
fallback-field edit changes one full-EXE byte. Each mapped complete image passes
411,095 checks, including1024 calls,2560 ordered reads, all256 RGB values and
ABI/guards. One retained parser-Integer callback is redirected; installed
functions are unchanged. Native parser/VFS/lifetime/game/renderer remain boundaries.

[API, ownership and limits](../decomp/recovered/pascal-scene-profiles/README.md),
[fresh evidence](../decomp/experiments/scene-profiles-62/README.md).


## Scene resource parameters62

Eleven complete Pascal bodies add13,847 indexed /13,975 owned bytes. Named APIs
cover resource-definition orchestration and terrain/castle/UI/material/decal/
sky/light/water parameters.94 negative controls and151,070 source CPU checks
passed. An actual Pascal Name->ProfileName fallback edit changes one full-EXE
byte; the full6235-byte resource reader passes508,213 mapped checks per image.
112 explicit service/RTL entries and four retained global reference cells use
owned models; the selected target body stays unchanged. Native engine/VFS/script/
GPU/owning-lifetime/exception behavior and natural game frames remain unverified.

[API, ownership and limits](../decomp/recovered/pascal-scene-resource-parameters/README.md),
[fresh evidence](../decomp/experiments/scene-resource-parameters-62/README.md).


## Validation flow63

Обслуживание без прироста покрытия: ограничение разведки, пилот перед масштабированием,
фазовый журнал, resource-aware scheduling, отдельные короткие workspace шести
демонстраций, один архив HEAD и немедленная очистка независимых snapshots.
Все прежние checkers, frozen evidence и Pascal-исходники сохранены; historical
cache54 остаётся на прежней эпохе. Отдельный opt-in аудит epoch62 допускает
сертификат только после полного свежего прогона и сохраняет новые проверки свежими.
Холодный cache53 требует явного запуска.
Профили окружения, личные пути, лаунчеры и runtime-отчёты остаются в ignored .local.
Покрытие неизменно:629576 /2997258 =21,005065296%,5894 тела.
[Правила и команды](../RECOVERY_WORKFLOW.md), [аудит и ограничения](../decomp/experiments/validation-flow-63/README.md).


Validation flow63 v2 сохраняет исходный v1 checker/proof в immutable checkpoint
и проверяет текущий append-only префикс отдельно. Новые Pascal-слои не требуют
перезаписи старых frozen evidence. Для дальнейшей работы используйте
[versioned v2 driver](../decomp/experiments/validation-flow-63-v2/README.md); epoch62
сертифицируется только полным свежим запуском, а новые obligations остаются fresh.


## Typed profile readers64

Eight complete readers add 2,975 indexed and 60 outside-index bytes.
Total: **5,902 bodies /632,551 indexed /645,395 owned bytes =21.104322684%**.
Main build: **5,822 bodies /627,725 indexed /640,569 owned =20.943308851%**.
Typed seasonal/camera/motion/animation/shader/trace/joint/extent APIs, borrowed
ownership and retained parser/setter/live-global boundaries are documented.
Strict proofs and source CPU tests cover all eight; the full-EXE mapped edit
demonstration covers the seasonal reader. Other native behavior remains bounded
by the explicit service models. This smaller batch stops before the requested
20–50k checkpoint because candidate yield did not justify expansion.
[API](../decomp/recovered/pascal-scene-profile-readers/README.md),
[evidence and limits](../decomp/experiments/scene-profile-readers-64/README.md).


## Script object PFX/state API65

Eleven complete callbacks add1,477 unique indexed/owned bytes, with no new
outside-index credit. Total: **5,913 bodies /634,028 indexed /646,872 owned =21.153601058%**.
Main build: **5,833 bodies /629,202 indexed /642,046 owned =20.992587225%**.
Typed stdcall PFX lookup/scaling, direction snapshots and byte-sized state tags
are integrated.83 negatives and21,594,770 source checks passed. A Pascal guard
edit changes one complete-EXE byte; each image executes24,576 PFX lookup calls
and22,880,743 mapped checks with14 explicit service models. Other callbacks have
source CPU tests and strict complete-body proofs. Native engine/PFX creation,
rendering, owning lifetimes and exceptional scaling inputs remain boundaries.
The smaller increment stops before20–50k because measured family yield did not
justify scaling; the refused visual-transition body has zero credit.
[API](../decomp/recovered/pascal-script-object-api-65/README.md),
[evidence and limitations](../decomp/experiments/script-object-api-65/README.md).


## Project options66

Six complete callbacks add4,359 unique indexed /4,420 owned /61 outside-index
bytes. Current total: **5,919 bodies /638,387 indexed /651,292 owned =21.299033984%**.
Main build: **5,839 bodies /633,561 indexed /646,466 owned =21.138020150%**.
The 31-key string dispatcher and four remaining conversion wrappers expose
borrowed typed views and explicit retained graphics/audio/resource boundaries.
Fresh strict Pascal/MAP/CFG/SEH/relocation and negative checks are mandatory.
A Pascal DOF fallback edit changes exactly two bytes of the complete EXE;
baseline and edited images execute both complete dispatch callbacks in owned
mapped fixtures with explicit entry models and stack/FS/nonvolatile guards.
Only DOF/SSAO/FXAA, unknown-key paths and source conversion wrappers have the
stated behavior checks. Native graphics/audio services and owning lifetimes
remain unexecuted boundaries. The smaller coherent API closes before20–50k;
accepted siblings and native boundaries receive no new source credit.
[API](../decomp/recovered/pascal-project-options-66/README.md), [evidence](../decomp/experiments/project-options-66/README.md).


### Archive file-loading template transfer (batch70)

Nineteen complete filename-loading methods add **1,874 indexed /2,007 owned bytes**,
including133 separately owned finally-epilogue bytes. Total: **5,938 bodies /
640,261 indexed /653,299 owned =21.361557797%**. Main build: **5,858 bodies /
635,435 indexed /648,473 owned =21.200543964%**. The fixed denominator is unchanged.
Address-qualified borrowed views expose the exact managed filename fields and
retained class-specific stream loaders; native class names and owning types remain
unresolved. Views cannot be allocated, copied or destroyed as native objects.
No facade bodies, source VMTs or identity data are installed or credited.

All nineteen complete source/MAP/CFG/SEH/HIGHLOW proofs,157 corrupt-input refusals
and29,013 source CPU checks pass. An actual Pascal open-mode edit changes one byte
in the complete EXE; each owned mapped image passes256,092 checks across all nineteen
wrappers. Native filesystem/decoder/owning lifetime and mapped exception unwinding
are outside this behavior claim; source fixtures separately check open/load exceptions.
This is the full small template family, not a20–50k mass-recovery claim.
[API and ownership](../decomp/recovered/pascal-archive-loaders-70/README.md),
[proofs and limits](../decomp/experiments/archive-loaders-70/README.md).


### Additional Script API declaration catalogs (batch71)

Two complete registration bodies add **5,543 unique indexed/owned Pascal bytes**
and expose325 ordered declarations. Total: **5,940 bodies /645,804 indexed /
658,842 owned =21.546493495%**. Main build: **5,860 bodies /640,978 indexed /
654,016 owned =21.385479662%**. No outside-index increment; the denominator remains fixed.
The increment recovers declaration registration only. All325 retained native
handlers, linkage cells, source registrar VMTs and fixture code remain uninstalled
and receive zero source credit. Existing registrar ABI and native callback boundaries
are explicit; script declarations do not establish native callback signatures.

Complete Pascal/MAP/CFG/HIGHLOW proofs,58 corruption refusals, an independent
native argument/CALL oracle and3,275 actual source CPU checks pass. Source fixtures
check exact declarations/handler identities/order/status and first/last registration
abort propagation. A real Pascal completion-status edit changes two full-EXE bytes;
both full images pass247271 mapped checks across all325 registrations.
The only receiver is an owned recording registrar VMT. Native callbacks, VM,
platform/Steam/camera APIs, native owning lifetime, PE entry and game are not executed.
This completes the selected bounded catalog family, not the Script API implementation.
[API and ownership](../decomp/recovered/pascal-script-registry-71/README.md),
[proofs and behavior limits](../decomp/experiments/script-registry-71/README.md).


### XGroup cached contact queries (batch73)

The connected table-reader and selector family adds **23 complete source bodies /
1,479 unique indexed and owned bytes**. Total **5,963 bodies /647,283 indexed /
660,321 owned =21.595838596%**; main build **5,883 bodies /642,457 indexed /
655,495 owned =21.434824763%**. The fixed denominator and outside-index total are unchanged.
One existing 47-byte friend-handle method is freshly re-proved as a zero-credit
alias and is not installed twice. TXGroup native identity and borrowed prefix
extents are checked; source VMTs and owning lifetime remain native boundaries.

All 23 full Pascal/MAP/CFG/relocation proofs pass, with89 negative checks and
303,271 owned source CPU assertions. A freshly compiled nested-if
equivalent is refused for register-byte differences: the accepted combined `and`
form reproduces native allocation without register normalization. A real Pascal
distance-fallback edit changes exactly three complete-EXE bytes; both owned images
pass698,876 mapped assertions on actual installed functions, with no entry patches
or service models. Stack/FS/four nonvolatile registers are checked around all ten
selectors. Finite stable buffer fixtures do not establish negative-index safety,
nonfinite behavior, native production/geometry, owning lifetime or game execution.
This completes the selected pure cached-contact API, not the whole XGroup subsystem.
[API and ownership](../decomp/recovered/pascal-group-contacts-73/README.md),
[proof and behavior scope](../decomp/experiments/group-contacts-73/README.md).


### XGroup enemy/friend contact production (batch74)

Three complete Pascal bodies add **922 unique indexed and owned bytes**: enemy
producer390, nested player visitor360 and friend producer172. Total **5,966 bodies /
648,205 indexed /661,243 owned =21.626600046%**; main build **5,886 bodies /643,379
indexed /656,417 owned =21.465586212%**. The denominator and outside-index total are
unchanged. Two existing20-byte count helpers are freshly proved zero-credit aliases.
The large24432-byte state updater is separate and contributes no credit here.

The increment integrates editable table production with typed borrowed layouts,
timestamp caching, first-minimum ordering, raw distance/quarter lanes and explicit
native player/geometry/container boundaries. The nested Pascal visitor has its own
MAP/CFG/body proof and real parent static-link context. Full strict proofs,
29 negative cases and176,449 source checks pass. Retained clock-cell identity and
HIGHLOW controls are fresh; a compiled packed-lane mutation is refused for changed
stack offsets. Historical checkers and frozen evidence are preserved.

A real Pascal enemy-threshold edit (`<=` to `<`) changes one complete-EXE byte;
both owned images pass240 table/cache/guard/ABI scenarios (419,426/419,309 assertions).
All three installed bodies execute; no installed source entry is replaced.
There are twelve explicit native service models (eleven entry callbacks and one
owned virtual Clear) and one owned clock-cell redirect. Native geometry/discovery,
collection allocation, owning lifetime, nonfinite inputs, native exception
unwinding, PE entry and game execution are not established. This closes the selected
contact production family, not the full XGroup updater or subsystem.
[API and ownership](../decomp/recovered/pascal-group-producer-74/README.md),
[proof and behavior scope](../decomp/experiments/group-producer-74/README.md).


### Group contact distance and real native geometry pilot (batch75)

One complete Pascal body adds **514 unique indexed and owned bytes**. Total
**5,967 bodies /648,719 indexed /661,757 owned =21.643749053%**; main build
**5,887 bodies /643,893 indexed /656,931 owned =21.482735220%**. Four existing232-byte
corners are freshly re-proved zero-credit dependencies. The denominator and13,038
outside-index bytes are unchanged. Quarter298 and plane77 remain deferred for
strict stack-frame mismatches; no unproved body or placeholder receives credit.

The distance API reuses existing typed borrowed views, with fresh size/offset,
native TXGroup432-byte ownership-boundary, full Pascal/MAP/CFG/SEH/HIGHLOW and
10 negative controls. Fresh source CPU passes970 finite scenarios /1,363,382
assertions using eight source-only bridges to real native helpers, no geometry
result models. Owned full-image execution patches no function entry or clock cell.
A real Pascal overlap-class edit changes exactly two complete EXE bytes; the
altitude-overlap result changes0→5. Both complete images pass970 scenarios.

This is a bounded real-native pilot, not whole-subsystem completion: only scalar,
finite, precomputed/zero-grid frames are established. Active grid recomputation,
owning lifetime, nonfinite/degenerate inputs, exception unwinding, natural frames,
PE entry and installed game execution are excluded. Prior producer tests retain
their explicitly documented service models.
[API/ownership/commands](../decomp/recovered/pascal-contact-geometry-75/README.md),
[proof and exact behavior scope](../decomp/experiments/contact-geometry-75/README.md).


### Sequential serializers and persistent-list fixups (batch76)

26 complete Pascal methods add **3,842 unique indexed and owned bytes**. Total
**5,993 bodies /652,561 indexed /665,599 owned =21.771932880%**; main build
**5,913 bodies /647,735 indexed /660,773 owned =21.610919047%**. The fixed denominator
and13,038 outside-index bytes are unchanged. Two exact empty base filer methods
are fresh zero-credit dependencies. No aliases, unproved helpers or placeholders
earn source credit.

This sequential mixed queue delivers list owner-reference fixups, face material
versions and index-mode extension, movement/state/physical serializers, an animated
sprite writer, decal-child export and particle-effect scale. Fresh full
Pascal/MAP/CFG/SEH/HIGHLOW proofs and119 negative controls pass. Source CPU passes
114 scenarios /273,408 assertions using real pinned RTL streams
and31 explicit retained object/accessor/error/factory/registry boundary models.
Additional virtual filer/capacity/index-list callbacks are explicit owned models.
The selected26 source entries are never replaced by models in mapped execution.

Actual Pascal `Count>0`→`Count>=0` changes exactly one full EXE byte at004A9591.
Both images pass114 scenarios; empty records gain one zero-byte raw read while
positive payloads and other serializers retain expected wire behavior. Baseline
matches the pinned complete EXE SHA. These are owned-buffer tests, not natural
engine/lifetime/factory semantics, full native exception unwinding, rendered game
frames or PE-entry execution.

The39-member reserved queue was reviewed;13 methods /8,857 bytes remain deferred
for native global/RTTI identity, nested owning factories/child layouts or two-frame
finally ownership. Per-VA reasons are recorded without accepting those bodies.
This bounded increment does not complete the corresponding subsystems.
[API/types/ownership/edit commands](../decomp/recovered/pascal-recovery-queue-76/README.md),
[proof scope and deferred queue](../decomp/experiments/sequential-recovery-76/README.md).


### Default editor keys and live-manager readers (batch78)

Three complete Pascal bodies add **2,666 unique indexed=owned bytes**. Total
**5,996 bodies /655,227 indexed /668,265 owned =21.860880845%**; main build
**5,916 bodies /650,401 indexed /663,439 owned =21.699867012%**. The fixed denominator
and13,038 outside-index bytes remain unchanged. Carrier stubs/VMTs, runtime
aliases, models, DCUs and other unproved library candidates earn no source credit.

This bounded source increment supplies82 default editor command/key/modifier
entries and the FireFX/FountainFX manager-rebinding readers. Complete fresh
Pascal/MAP/CFG/finally/relocation proofs and34 corrupt-input refusals pass.
Source CPU checks129 scenarios /255,641 assertions. The actual Pascal first-key
edit changes one byte at008A7EC2; both complete EXEs pass129 mapped scenarios /
255,799 assertions. Baseline equals the pinned full EXE SHA.

Borrowed Fire/Fountain prefixes are24/48 and260/296 bytes. The manager reference
is the proved pointer-to-live-variable8FBFA0 ->8F4D4C, published by native
constructor76072C. Native lookup/kind/base/setter/completion/collection behavior
remains explicit retained boundaries; fixtures use owned models for them and real
Delphi streams. No PE entry, game, Steam, real helper lifecycle, native game
exception unwinding or rendered frames are tested. This is an integrated source
increment, not completion of these subsystems or their owning data/lifecycle.
[API/types/edit scope](../decomp/recovered/pascal-native-tools78/README.md),
[proof and behavior scope](../decomp/experiments/native-tools-78/README.md).


### Selected SynEdit 2.0.6 source (batch78)

**169 complete Pascal entries /14,648 new unique indexed bytes /14,840 full
bytes** are installed in the main build. The192 outside-index bytes are separate;
the fixed2,997,258-byte denominator is unchanged. Combined with the three
native-tools entries, this source task adds172 bodies /17,314 indexed bytes.
Total **6,165 bodies /669,875 indexed /683,105 full =22.349594196%**; main build
**6,085 bodies /665,049 indexed /678,279 full =22.188580362%**. Total outside-index
ownership is13,230bytes. Stock DCUs, aliases, imports, VMTs and models earn no
source credit; the shared coordinate alias is counted once.

Official upstream source supplies selected coordinate/tab/text-buffer/undo,
word-wrap, highlighter/search and editor/caret/selection/scroll methods. A minimal
fresh ABI closure replaces the broad discovery survey in routine validation;
old experiment build/verify entry points are not nested. Complete strict
Pascal/MAP/CFG/SEH/case-table/HIGHLOW proof and corrupt-input controls remain
mandatory. Native static character-table ownership has an independent unit-root
and full writer proof plus compiler BSS extents.

The real Pascal tab-policy edit changes one byte at008A30B5. Both complete EXEs
pass66,101 owned scenarios each, with explicit stack/FS/EBX/ESI/EDI/EBP checks,
guarded data and an unchanged complete CODE section; no selected or dependency
entry is patched. Full baseline SHA remains pinned. Native editor objects,
framework lifetime and initialization remain native. Interactive editor windows,
gameplay and exception unwinding are untested: this does not complete SynEdit.
[Installed API, ownership and edit scope](../decomp/recovered/pascal-synedit78/README.md),
[proof and behavior evidence](../decomp/experiments/synedit-78/README.md).


### Script API state/property callbacks (batch80)

**502 complete installed bodies /50,560 indexed /50,965 full bytes**, including405
separately owned outside-index bytes. No global binary scan was repeated: the
existing catalog was overlaid with current accepted/claimed intervals, then
related API methods were recovered with existing strict checkers. Unmatched ABI,
captured-frame, register-allocation and managed-lifetime cases remain native.
Two fresh qualification compiles agreed before integration; no historical
checker/report or index denominator was changed.

Unique source union: **6,667 bodies /720,435 indexed /734,070 full bytes =
24.036469333%** of2,997,258 indexed bytes. Outside-index total:13,635 bytes.
Main mixed build: **6,587 bodies /715,609 indexed /729,244 full bytes =
23.875455500%**. This is partial editable API recovery, not completion of GUI,
gameplay or scripting.

The complete baseline EXE matches its pinned SHA-256. A real Pascal comparison
edit changes one EXE byte and its behavior. Each owned image fixture executes
4,626 calls of12 installed callbacks with387,265 assertions; Context/Resolve are
explicit models.163 real-source layout checks and2,285 corrupt-input refusals
accompany the complete native/MAP/CFG/SEH/HIGHLOW proof. No game, PE entry,
Steam, installed profile/mod change or source remote push is involved.

[Editable API/types/ownership](../decomp/recovered/pascal-script-state-80/README.md),
[proof and behavior scope](../decomp/experiments/script-state-80/README.md).


## Map, track, terrain and region source increment 81

308 complete installed Pascal bodies: **50,112 indexed /50,453 full bytes**,
including341 separately owned outside-index continuation bytes.168 registered
stdcall callbacks and140 native methods/helpers cover connected graph paths,
height/tile/pattern grids, water, AI regions, profile catalogs and resource APIs.
The existing catalog was overlaid with accepted/claimed intervals; no global
rescan, checker weakening, partial-body credit or denominator change was used.

Current unique Pascal union: **6,975 bodies /770,547 indexed /784,523 full bytes
= 25.708397475%**. Main build: **6,895 bodies /765,721 indexed /779,697 full bytes
= 25.547383642%**. Outside-index total13,976 bytes, separate from the fixed
2,997,258-byte denominator. This is an editable increment, not subsystem closure.

Two fresh source qualification compiles agree. Full native/MAP/CFG/SEH/HIGHLOW
proof, 1403 corrupt-input refusals and 117 real-source layout tests
accompany the exact full baseline and one-byte Pascal edit. Both full images
execute twelve installed bodies in owned CPU fixtures (4,424 calls and
293,787 checks per image). Context/lookups/math/string/range helpers are explicit
models; natural game/VM/GUI, driver calls and native owning lifetimes remain
untested. Fresh camera_contract also passed105 actual layout checks.

[API, types, ownership and editing](../decomp/recovered/pascal-script-map-81/README.md)
and [proof scope](../decomp/experiments/script-map-81/README.md). Unmatched methods
and SynEdit79 remain native/deferred with zero added credit. No source push.

## 10 ноября 2026 — ограниченная проверка обслуживания

`tools/recovery_validate.py --maintenance` проверяет сохранность принятого
`origin/main`, требует неизменных установленных слоёв/исходников/счётчиков и
выполняет свежие полную сборку, ledger и все новые verifiers. Старые результаты
сохраняются как ранее принятые, без заявления об их повторном исполнении.
Новый код/рост покрытия этим режимом не принимается. Полный исторический режим
сохранён отдельно. Прерванный холодный прогон не считается сертификатом.
Это исправление workflow, **0 новых тел / 0 indexed bytes**.


## Terrain asset libraries83 — 10 ноября 2026

В основную сборку добавлены **44 полных Pascal-тела /3 559 indexed bytes**,
без новых внеиндексных байтов. Уникальное покрытие: **770 547 →774 106**,
**25,708397475% →25,827139339%**, прирост **0,118741863 п.п.** Знаменатель
2 997 258 сохранён; дополнительный экспериментальный Pascal не засчитан повторно.

[Модуль](../decomp/recovered/pascal-asset-libraries-83/README.md) содержит выбор
тайлов и паттернов, corner-дескрипторы, чтение XML-профиля распределения,
сброс индексов animation-name, assignment/сеттеры cliff-объекта, деформацию
меша четырьмя corner heights и распространение индекса материала/очистку библиотеки.
Тип границы material index уточнён до Integer; corner heights не названы rotation.

[Доказательство](../decomp/experiments/asset-libraries-83/proof.json) повторяет
реальную D7-компиляцию, независимые полные MAP/native CFG/SEH/HIGHLOW bounds,
200 отрицательных тестов и 64 проверки настоящих source layouts. Старые checkers,
frozen reports и индекс не менялись. Конструктор, один XML-загрузчик и несколько
несовпавших helpers исключены; новых исключений анализатора для них нет.

[Правка исходника](../decomp/experiments/asset-libraries-83/edit-demo.json)
создаёт точный полный baseline и изменённый полный EXE. Pascal invalid-selection
sentinel -1→-2 и запрет отрицательного X scale меняют ровно два байта.
Три owned CPU-фикстуры проходят на обоих образах: **34 372 вызова /1 791 968
проверок**, включая независимую barycentric-модель деформации, все 256
cliff-дескрипторов, имена, nil/fallback, XML-профили и modeled reverse deletion.
Проверяемые тела не подменяются; tile-фикстура явно моделирует85070C,
а отдельная catalog-фикстура исполняет его установленное тело.

Это связанный пригодный для правок инкремент, не завершение asset-подсистемы.
Borrowed views не дают права owning allocation/free; parser/list/model/parent
и lifetime-границы частично моделируются. Часть вызываемых адресов уже имеет
принятый Pascal в других слоях и повторного прироста не даёт. Нет исполнения
игры, renderer, фабрик или естественного native lifetime. Публикационная проверка
использует полный versioned validation-policy80; maintenance mode не принимается
за проверку новых исходников. Локальные временные файлы/бинарные продукты не
входят в исходный коммит.


## Water resource dataflow84 — 10 ноября 2026

Добавлены **13 полных Pascal-тел /2 419 indexed/full bytes**, без внеиндексного
прироста. Уникально **774 106 →776 525**, **25,827139339% →25,907846438%**,
**+0,080707100 п.п.** Вместе с этапом83 это **57 тел /5 978 новых indexed bytes**,
**+0,199448963 п.п.** Знаменатель и старые frozen evidence сохранены.

[Модуль](../decomp/recovered/pascal-water-resources-84/README.md) переиспользует
существующие `WaterParameters` и `WaterUniformNames` через `unit_directories`.
Новые методы связывают lookup ресурсов, normal/diffuse/custom material caches,
defaults/копирование имён uniforms, применение параметров к runtime и условную
отправку uniforms. Это выбранная часть water pipeline, не полный renderer.

[Proof](../decomp/experiments/water-resources-84/proof.json): две воспроизводимые
D7-компиляции, полные независимые native/MAP/CFG/relocation/ownership proofs,
**63 отрицательных теста /73 layout-проверки**. Проверка настоящего компилятора
поймала выравнивание пустого descendant runtime; вместо расширенного metadata
использован alias того же borrowed runtime-типа. Старые типы/checkers не менялись.
Маска defaults — именованные четыре байта исходных read-only данных, без source-data
установки или повторного зачёта. XML-loader с отвергнутым unreachable compiler byte
исключён без нового исключения анализатора.

[Исходная правка](../decomp/experiments/water-resources-84/edit-demo.json) меняет
маршрут reflection uniform name на wave-name, **ровно один байт полного EXE**.
Оба образа проходят **4 518 вызовов /780 790 проверок**: все флаги и неиспользуемые
верхние биты, nil/disabled heightmap/shadow, scalar/vector/matrix payload, lookup,
материалы, source→runtime→uniform names, SP/FS/nonvolatile и неизменность тел.
List/count/index helpers используют исходные native-пути; list clear и внешние
GL/text/material/custom/shadow операции явно моделируются. Свежий repo-owned camera
contract дополнительно прошёл105 проверок; camera implementation не менялась.

Borrowed prefix контекста104 байта, matrix value64, vectors8/16 не дают права
создавать/копировать/освобождать полных native-владельцев. Нет исполнения GL,
игрового entry, фабрик, естественного кадра или native owning lifetime. В Git
входят только исходники, проверяющий код, доказательства и документация; продукты
компиляции, журналы и машинные пути остаются локальными.

## Texture user registration86 — 11 ноября 2026

Два полных метода `004F051C` / `004F0528`, **18 indexed/full bytes**, вне индекса
0. [Модуль](../decomp/recovered/pascal-texture-users-86/README.md) устраняет две
opaque native-границы учёта пользователей текстуры. Список, владельцы и их lifetime
остаются native; view совместим с префиксом TCollectionItem и не является owning.
Новые тела установлены в recovered/project.json; исходные archive declarations
и старые frozen proofs не менялись.

[Proof](../decomp/experiments/texture-users-86/proof.json): существующие строгие
Pascal/MAP/CFG/relocation/ownership checkers, 12 отрицательных случаев и 46
проверок настоящего D7 layout/RTL. Сохраняются forwarding nil, duplicates и
первое удаление из списка. Native alignment вне обоих 9-байтовых тел не засчитан.

[Правка исходника](../decomp/experiments/texture-users-86/edit-demo.json) использует
существующий material caller: Notify вместо Registered управляет подписками.
Ровно два байта полного EXE меняются; новые адаптеры остаются byte-exact, и
настоящий caller вызывает их в обоих образах. **336 вызовов /491 948 проверок**:
24 случая flags/owner/lookup на образ, nil/duplicate/high-bit pointers, порядок
списков, SP/FS/nonvolatile, guards и неизменность mapped image. List/string
границы используют реальные fixture RTL adapters; lookup/change явно modeled.
Это не проверка native owner/destructor, renderer или естественной игры.


## Asset resources, source and native boundaries (88)

11 ноября 2026. Добавлены **190 полных Pascal-тел /25 539 индексных байт**,
**25 734 байт полных интервалов** (195 вне индекса), все в основной сборке.
Уникальный итог: **7 224 тел /802 082 indexed /816 253 full =26,760525787%**;
основная сборка: **7 144 тела /797 256 indexed**. Знаменатель2 997 258 сохранён.

[Модуль](../decomp/recovered/pascal-assets-88/README.md) охватывает DXT/DDS buffers,
выбор анимаций, bitmap и octree geometry, fade/XML, материалы, particle script
API, shader bindings, cliff margins, разделение material resources и movement
profiles. Размеры/владение/native factory boundaries описаны явно; классы
movement100/104 не подменяют camera views117/120. Native VMT/таблицы/allocator/GL
и другие зависимости остаются; самостоятельность всего asset subsystem не заявлена.

[Proof](../decomp/experiments/asset-resources-88/proof.json) воспроизводит полные
Pascal/MAP/CFG/SEH/relocation/link доказательства существующими checkers, проверяет
настоящий D7 ABI и1 078 отрицательных случая. Изменение регистра, stack slot,
порядка ветвлений или managed-string lifetime не маскируется. Не совпавшие
черновики сохранены только локально; deferred.json объясняет отложенные тела.

[Правка](../decomp/experiments/asset-resources-88/edit-demo.json): полный baseline
EXE byte-exact; маска DXT31→15 меняет ровно один байт. В обоих полных образах
исполняются настоящие decoder/geometry/particle lookup callees с собственными
данными, без моделей функций и code patches. Particle fixture временно задаёт
пять data cells с восстановлением и использует caller-owned managed strings;
native immutable-literal allocation, фабрики/GL/игра не проверены. Исходные
модули и frozen proofs прежних этапов не изменены.

Checkpoint87 отдельно устранил повторное выполнение75 исторических проверок
при append-only изменениях. После одноразовой аутентифицированной сертификации
обычный маршрут сохраняет fresh-проверки нового кода, текущий полный EXE и ledger.
Новые source bytes не засчитываются за счёт этого кэша.


## Texture controls90 — shader activation and mipmap parameters

Fourteen complete methods add566 unique indexed /584 full proved bytes, with an
independently claimed18-byte finally gap outside the unchanged index. The union
is7,238 bodies /802,648 indexed bytes =26.779409714%;7,158 bodies are installed in
the main mixed project. The full proved union is816,837 bytes, including14,189
outside-index bytes. This is an increment, not completion of shader/texture work.

The actual source uses borrowed72-byte shader,24-byte mipmap and224-byte texture
views and a32-byte handle prefix. Apply/Unapply forward a104-byte context by var.
An initial pointer-only draft exposed the call ABI difference; the typed version
matches. A missing known HandleFinally binding was supplied without changing a
checker. Unsupported constructor FS patterns were deferred before compilation.

Fresh proof includes complete Pascal/MAP/CFG/SEH/HIGHLOW/replay and ownership,
65 negative controls and18 real D7 layout checks. A default MaxLOD1000→999 source
edit changes exactly two bytes of the complete EXE. Each baseline/edited image
executes all14 methods with685,526 checks in an owned mapped CPU fixture. Nine
explicit native service entry models and four synthetic virtual callbacks are
declared; selected source bodies remain unpatched. No game/PE entry, real GL
driver/context, natural frames, owning lifetime or exception unwinding was tested.

The guarded pilot EXE pair was reused for CPU test-only corrections. Timings,
unsuccessful attempts, journals, compiler logs and binary artifacts stay ignored.
See the [source guide](../decomp/recovered/pascal-texture-controls-90/README.md)
and [proof/fixture](../decomp/experiments/texture-controls-90/README.md).


## Script, grid and spatial services91 — 12 November2026

487 complete ordinary Pascal bodies add50,081 unique indexed/full native bytes,
without changing the fixed2,997,258-byte denominator. The union becomes7,725
bodies /852,729 indexed bytes =28.450303577%;7,645 bodies /847,903 indexed bytes
are in the main mixed project. Full proved union866,918 includes the unchanged
14,189 outside-index bytes. Source stubs, VMTs, retained data and failed drafts
earn no source credit; this is a partial increment, not subsystem completion.

The increment covers script/state services, group grid lookup/layout, track and
terrain state, spatial queries/bounds/sector geometry, actor transforms and
parent relations, planar/ballistic math, attachments, army rectangle/metric and
membership routines, update partitioning, numeric parser callbacks and published
scalar/object/callback-storage properties. Caller-specific Vector3/4 record
results, Single/Extended distinctions, nested parent frames, field widths,
ordered comparisons, native defects and undefined-return preconditions remain
explicit. Unmatched ABI/register/SEH cases were deferred, not weakened or counted.

Fresh whole-body Pascal/MAP/CFG/link/replay and ownership proofs include2,346
negative controls and1,581 actual Delphi7 ABI checks. Existing frozen checkers
remain unchanged; ordinary source spans remain empty and SEH profiles are not
expanded. New method-field tests inspect TMethod Code/Data storage explicitly,
avoiding bare procedural-expression address/size semantics. Partial views cannot
be allocated, copied or freed as owning native objects. Callback pairs are storage
only; their actual invocation signatures and receiver lifetimes are not claimed.

Current source built the complete pinned baseline and a second full EXE with two
ExtPoint selector bytes changed. Each image passed436,915 owned mapped CPU checks,
3,661 installed-body calls and2,974 explicit model calls across12 actual bodies.
Independent new Single-field and method-pair storage fixtures preserve all
nonfield bytes and guards without executing native callbacks. No PE/game entry,
installed assets/mods/profile, real GUI/GL, natural frames, constructors or owning
engine lifetime were exercised. Journals, timing, compiler logs and binary
artifacts remain ignored. See the [source guide](../decomp/recovered/pascal-script-services-91/README.md)
and [complete proof/fixture](../decomp/experiments/script-services-91/README.md).


## Этап92: запросы рельефа и ядро кистей — 12 ноября 2026

В основную сборку добавлены 25 полных Pascal-тел / 4 569 уникальных индексных
байт. Общий итог: 7 750 тел / 857 298 indexed bytes из 2 997 258 =
28,602742907%. Прирост — 0,152439330 процентного пункта. Внеиндексные 14 189
байт и фиксированный знаменатель не менялись. Установлены dimension forwarding,
чтение ячеек, преобразования координат и уклонов, пять операций кисти, изменение
высот, сглаживание с настоящей вложенной процедурой и constrained vertex sample.

Использованы прежние строгие Pascal/MAP/CFG/relocation checkers без изменения
профилей SEH и без пропусков байтов. Свежая совместная проверка прошла 127
отрицательных тестов и 40 проверок реальных типов Delphi7. Native extents и
borrowed prefixes проверены отдельно; оба тела пары SmoothTerrain/SmoothAt
установлены и доказаны вместе со static link и cleanup вызывающей стороны.
Нативный X-axis vector сохранён через существующий строгий live-vector contract;
данные, VMT, заглушки и инициализаторы не устанавливаются и не дают source credit.

Сохранены оригинальная width-based проверка Y в occupancy, порядок параметров
Round/Radius/Delta, порядок floating comparisons и lifetime record temporaries.
Maximum-pattern helper имеет отдельный binding; старый minimum binding не менялся.
Крупный mark propagator 1 105 байт и cleanup parent 536 байт отложены после
ограниченного числа вариантов. Их private nested drafts не вошли в результат.
Ориентир 50–100 КБ в этой порции не достигнут; размер каталога кандидатов не
выдан за доказанное покрытие.

Полный текущий baseline снова имеет закреплённый SHA256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
Правка companion dimension в SetWidth меняет ровно один байт полного EXE;
оба образа проходят по 511 664 owned mapped CPU checks, 976 вызовов четырёх
установленных тел и 104 вызова двух явных native models. PE entry, игра,
рендер, engine allocations и естественные кадры не исполнялись. Исторические
frozen отчёты и checkers не менялись; промежуточные бинарники и журналы вне Git.
API и воспроизведение: [модуль](../decomp/recovered/pascal-terrain-queries-92/README.md),
[полные доказательства и fixture](../decomp/experiments/terrain-queries-92/README.md).


## Этап93: кэш секторов рельефа — 12 ноября 2026

Добавлены Invalidate `00817F70` (233 байта), Rebuild `0081805C` (401) и
ReleaseCache `008185F0` (150): три полных Pascal-тела / 784 уникальных indexed
bytes. Итого 7 753 тела / 858 082 из 2 997 258 = 28,628900148%.
Внеиндексные 14 189 байт и знаменатель не менялись. Checkers CFG/MAP/SEH не
изменены. Фиксированный data ABI сверяет два уровня массивов, PPTypeInfo,
знаковые SmallInt/ShortInt, HIGHLOW и native owning extent сектора 48 байт
при borrowed prefix 40. 33 отрицательных теста и21 проверка реальных типов D7.
Новые source VMT, RTTI и constructor stub не устанавливаются и не считаются.

Полный baseline5768048 байт сохраняет SHA256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
Правка Invalidate: sentinel -2 → -3 меняет один байт EXE. Оба полных образа
прошли по459141 проверке и384 вызова трёх установленных методов: инвалидация,
empty-cache release и no-rebuild branch. Нет entry patches или callback models;
DynArrayClear исполнен только с nil-массивами. Непустое освобождение, выделение
секторов, engine ownership и renderer пока не проверены поведением. Подсистема
не объявляется завершённой. Старые frozen-доказательства не изменены.

[API и ограничения](../decomp/recovered/pascal-heightfield-cache-93/README.md),
[полные доказательства и воспроизведение](../decomp/experiments/heightfield-cache-93/README.md).


## Этап94: геометрические буферы сектора — 12 ноября 2026

В основную сборку включены9 полных Pascal-тел /1 064 новых indexed bytes:
конструкторы сектора48 и группы16 байт, AddGroup/GetGroup, lazy list handle,
AppendVertex183, AppendQuad349, Stitch252 и typed face dispatch28.
Итого7 762 тела /859 146 из2 997 258 =28,664399261%.
Внеиндексные14 189 байт и знаменатель прежние. Октябрьский строгий профиль
конструкторов использован без изменений; прежние CFG/MAP/SEH checkers неизменны.
Новые fixed data contracts сверяют44/80-байтные unmanaged arrays и16-байтные
managed buckets, вложенные поля, HIGHLOW и class reference cells.
Source VMT/RTTI, stubs и helpers не устанавливаются и не считаются новым кодом.

Полный baseline сохраняет SHA256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
Поддержанная правка меняет резерв AppendVertex100 →64. CPU-стенд исполняет8
установленных тел; проверяет рост массивов, сохранность старых и входных вершин,
quad/UV,16 сочетаний Count0..3/face count0..3, method Code/Data callback,
инициализацию конструкторов DL0, getter и lazy handles с32-битными границами.
Записи стека/FS/nonvolatile registers и1064 байта тел сохраняются.
Выделение массивов, native list/handle и прочие внешние services заданы6 явными
моделями. AddGroup owning allocation, constructor DL1, реальные engine lifetime,
деструкция, PE entry и renderer не проверены этим стендом.

Основной renderer00818920 /5 400 байт не восстановлен: отдельные height callback,
temporary row lifetime, normal/cache и OpenGL ветви требуют следующего объёма.
Его shared claim освобождён;9 доказанных методов заняты до публикации main.
Старые frozen proofs не изменены. Бинарники и журналы остаются вне Git.
[API и ограничения](../decomp/recovered/pascal-sector-geometry-94/README.md),
[доказательства и воспроизведение](../decomp/experiments/sector-geometry-94/README.md).

Callback descriptor capacity is not established by the pointer ABI: source
TFaceDescriptions exposes a borrowed4-slot prefix, followed by72 opaque bytes.
The fixture uses counts0..3; this does not establish the native maximum or allow
allocating standalone callback buffers from the source view. Context also has
unmodeled native managed storage at+4: never source-allocate/finalize/copy it.


## 95. Cached current validation baseline

The preferred guarded validator now routes its single current baseline command
through the existing authenticated cache in a stable, owned workspace. Unchanged
current inputs reuse the complete exact EXE; changed units retain per-carrier
invalidation. The old CLI and every frozen checker remain unchanged. Historical
certificates and all current verifier obligations are still mandatory.

Twelve fresh routing/cache regressions pass. A separate real build experiment
materializes the current full image twice, observes zero compiler/assembler
misses on the repeat, and proves that one temporary source edit recompiles
exactly one carrier and changes one EXE byte. This experiment is not nested in
the routine verifier. Timings and build artifacts stay outside Git.

Recovered-source accounting remains 7 762 bodies / 859 146 indexed bytes,
28.664399261%; this maintenance step grants zero source credit.
[Route, scope and reproduction](../decomp/experiments/validation-baseline-95/README.md).
## GUI scrollbar position — 12 ноября 2026

В общую сборку добавлены два полных Pascal-тела /256 indexed bytes: scalar
getter нормированной позиции и setter с исходным clamping. Они не вызывают
другие функции и не пересекают зарезервированную работу по terrain/cache.
Существующие script wrappers используют прежние native VA, теперь занятые
доказанным исходным кодом. Итог: 7 226 уникальных тел /802 338 indexed bytes
(26,769066927%); знаменатель и прежние frozen proofs не изменены.

[Proof](../decomp/experiments/gui-scroll-position/proof.json) сохраняет полный
Pascal/MAP/CFG/relocation evidence, 15 отказов на повреждённые входы и проверки
настоящих D7 offsets/widths. Python независимо генерирует 864 scalar-сценария:
обе ориентации, разные/неположительные размеры, clamping, signed zero, infinity
и quiet NaN с явно маскированными x87 exceptions. Borrowed buffers и native
владельцы не смешиваются.

[Source edit](../decomp/experiments/gui-scroll-position/edit-demo.json) меняет
выбор оси согласованно в обоих методах: два branch-байта полного EXE. Baseline
побайтно точен; из обоих полных образов исполняются реальные неизменённые entry
bytes на owned buffers, без callback models и code patches. Полный mapped image,
guards, стек/FS и nonvolatile registers сохраняются.

Четыре байта read-only zero-константы ещё берутся из original image; equality
source literal доказана, но полная сборка пока не генерирует этот слот из source.
GUI lookup, создание/освобождение native объектов, input/events, rendering и игра
остаются native или непроверенными. Это scalar API increment, не завершённый GUI.
[API, ownership, воспроизведение и следующий шаг](../decomp/recovered/pascal-gui-scroll-position/README.md).

## GUI scrollbar: source-owned zero — 12 ноября 2026

Новый [путь полной сборки](../decomp/recovered/pascal-gui-scroll-data/README.md)
генерирует read-only comparison zero из типизированной Pascal-константы до ASM
и replay. Одновременно сохраняется прежняя source-generation EPSILON2. Оба
исходных payload игнорируются; остальные opaque bytes и прежние исходники,
checkers, proofs и установленный manifest сохранены. Это устранение зависимости
по четырём байтам, без повторного source credit: 7 226 тел /802 338 indexed bytes.

Свежий proof проверяет настоящий compiler/MAP/type contract, три poison patterns,
шесть отказов, точный полный baseline и прежнюю правку двух branch bytes. Из обоих
полных образов исполняются 864 независимых scalar-сценария /2 592 вызова каждого
образа с прежними полными ABI/buffer/image проверками. Это не исполнение игры.

Отдельный owned x86 OpenGL preflight обнаружил GDI Generic/OpenGL 1.1 без
multitexture, shader и framebuffer entry points. На этом хосте реальный GUI
input/rendering не проверен; нужен graphics-capable owned runtime. Установленные
assets, mods и профиль не менялись, игровой процесс не запускался. Maintenance
validation сохраняет accepted history и заново проверяет полный EXE/ledger/новый
verifier; это не повторное исполнение исторических тестов.


## Этап96: подготовка и геометрия рельефа — 12 ноября 2026

В основную смешанную сборку включены 11 полных Pascal-тел / 2 801 новых indexed
bytes: обработка слоёв высот498, граничный треугольник1211, нормаль474,
pattern height244, подготовка контекста236, callback setters82 и SetData56.
Старые CFG/MAP/SEH/checkers и frozen proofs неизменны. Повторно используется
фиксированный metadata contract этапа94; source context обязан иметь те же
managed type slots. Пройден61 отрицательный тест и60 реальных проверок Delphi7
размеров/смещений; защищены также readonly0.5, HIGHLOW и virtual Changed+A0.
Source VMT/RTTI, stubs и вспомогательные границы не устанавливаются и не дают
нового зачёта. Знаменатель2 997 258 и внеиндексные14 189 байт прежние.

Перед своим изменением интегрированы upstream GUI-scroll increments:256 байт /2
тела принадлежат upstream и не считаются результатом этапа96. Итог7775 тел /
862203 indexed bytes =28,766392483%;7695 тел установлены в основной сборке.
Слияния сохраняют старые commit IDs, на которые ссылаются frozen доказательства.

Полный baseline сохраняет SHA256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
Правка SetAllHeights из Pascal меняет уведомление A на B и ровно один байт EXE.
CPU-стенд выполняет два настоящих установленных тела из обоих полных образов,
64 случая /128 вызовов на образ, четыре явные модели native services, проверки
guard/stack/FS/nonvolatile и неизменности mapped image. Девять остальных тел
полностью byte/ABI-доказаны, но их engine behavior этим стендом не проверен.
PE entry, renderer/OpenGL, реальные allocations/destruction/lifetime и кадры
движка не исполнялись. Borrowed views не являются owning-классами; контекст460
содержит непромоделированное managed поле+4, face descriptor prefix4 не доказывает
полную ёмкость. Native services/data/VMT/metadata остаются зависимостями.

Без зачёта отложены0081197C/1260,0080E26C/2186,00817DBC/56 после лимита вариантов
и строгих отказов. Sphere не начата; её claim и остальные свободные кандидаты
освобождены по просьбе пользователя завершить текущую порцию. Точный claim11
методов остаётся до публикации пользователем. Исходники, API, ограничения и
воспроизводимые команды находятся в
[руководстве модуля](../decomp/recovered/pascal-terrain-preparation-96/README.md) и
[доказательствах](../decomp/experiments/terrain-preparation-96/README.md).
Бинарники, логи, черновики и журнал времени в Git не добавляются. Source push
не выполняется; результат готовится только в локальном main.

## GUI cursor: политика, каталог и обновление — 13 ноября 2026

В основную смешанную сборку подключены восемь полных Pascal-тел /402 новых
indexed bytes. Координаты, индекс и enabled-флаг связаны с восстановленными
каталожным доступом, поиском по ID, attachment и Refresh. Все кандидаты совпали
с первого варианта исходника. Width/height используют уже принятые тела этапа91;
повторного зачёта нет. Итог: 7 783 тела /862 605 indexed bytes =28,779804742%;
7 703 тела /857 779 indexed bytes находятся в основной сборке. Знаменатель
2 997 258 и внеиндексные 14 189 байт неизменны.

Доказаны полный Pascal/MAP/CFG/replay, владение интервалами, native ABI bindings
и отрицательные контроли. Полный baseline сохраняет исходный SHA256, правка
политики индекса меняет ровно один branch byte. Source CPU стенды выполняют
102 scalar и76 связанных вызовов для обеих политик, включая64 комбинации Refresh.
Реальные recovered bodies и Classes RTL исполняются на собственных данных;
host/material/visibility/dimension services моделируются явно. Полный mapped
образ, PE entry, allocation/destruction, input и rendering не исполнялись.
Borrowed prefixes не дают права создавать или освобождать native объекты.

Прежний сбой Delphi в неизменённом asset88 устранён коротким owned cache path;
исходники, компилятор, flags, frozen checkers/proofs и настройки безопасности не
менялись. Ранний трёхфункциональный pilot-proof сохранён отдельно без зачёта.
[API, зависимости и правка](../decomp/recovered/pascal-gui-cursor-scalars/README.md),
[полные доказательства](../decomp/experiments/gui-cursor-scalars/README.md).
Это локальная интеграция; публикация и полный исторический validation отдельно
требуют установленного маршрута CONTRIBUTING.md.


## Локальная партия LAN game session — 16 ноября 2026

Три callback-функции настройки и подключения сетевой игры восстановлены в
`pascal-lan-game-session-20261116`: 266 новых индексированных байт. Полный
Pascal/MAP/CFG/ABI/link replay и проверка владения пройдены; исходники
подключены к основному проекту и accepted ledger. Native root, session manager
и game info остаются заимствованными объектами, native create/join — границы.
Правка исходника и работа сети ещё не проверены. При локальной итоговой
проверке полный EXE собран побайтно (5 768 048 байт,
SHA-256 `1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`).
Формальный fast119 checkpoint не выдал receipt: после сборки кэш сообщил
`Project inputs changed during build`; журналы сохранены локально. Публикация
по поручению пользователя не выполняется.

[Исходник и границы](../decomp/recovered/pascal-lan-game-session-20261116/README.md),
[полный proof](../decomp/experiments/lan-game-session-20261116/README.md).

## Локальная партия XGroup — 16 ноября 2026

По отдельному поручению на XGroup с ограничением в четыре часа установлены
34 новых Pascal-тела /1 607 уникальных индексированных байт в семи слоях:
состояние и позиция (399), направление и списки (285), участники и команды
(471), коллекция групп (91), удаление участника (221), действия (89),
знак скаляра и число участников (51).
Для каждого слоя сохранены исходник, MAP, полный CFG, строгие ABI/relocation/
replay proofs, входные хеши и проверка владения; ledger и manifest обновлены.
Ни RTL, ни VCL не изменялись. Шестислойный HEAD `d9190e3a` прошёл manifest121:
свежие proofs, сохранность входов, ledger и полный EXE 5 768 048 байт с SHA256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
Седьмой слой установлен позднее. Общий manifest121 checkpoint исходного HEAD
`8e5f7c60` прошёл: все семь свежих verifiers и весь EXE побайтово совпали с
закреплённым baseline при сохранности исторических входов. Его
локальный полный физический аудит показывает 1 131 455 исходных байт из
5 768 048. Правка исходника и поведение в движке остаются pending.

Отложены кандидаты с несовпадением точного тела после ограниченного probe:
высота/ширина, поворот вектора, action lookup, временная высота world,
track add/delete/clear, active count и два центра колонн. Конструктор
коллекции требует отдельного exception-frame proof; вложенный callback
walkability требует уточнения ABI захваченного стека. Крупные геометрические,
видимость и path-функции не утверждаются восстановленными. Детали и адреса —
в [руководствах слоёв](../decomp/recovered/pascal-xgroup-ops-20261116/README.md)
и [proofs](../decomp/experiments/xgroup-ops-20261116/README.md).
Публикация исходников на origin не выполняется по указанию пользователя;
remote использован только для coordination claims.

## Согласование narrative inputs — 17 ноября 2026

Первый общий checkpoint отказал до EXE по защищённому README старого модуля.
Пользовательская roadmap и полный обновлённый текст модуля сохранены в
[новом каталоге](../decomp/experiments/script-error-roadmap-20261117/README.md);
[полные пояснения модуля](../decomp/experiments/script-error-roadmap-20261117/SCRIPT_DIAGNOSTICS_MODULE_NOTES.md)
содержат исходные добавления без потери текста. Закреплённый historical README
восстановлен побайтово; новые ссылки вынесены в разрешённые narrative документы.
Валидатор, checkers и frozen proofs не менялись.

## Derived catalog checkpoint route ? 17 November 2026

Catalog122 permits only an exactly regenerated native_index_v2 discovery overlay,
with an unchanged generator and no changed historical proof pin. Five focused
acceptance/refusal tests passed. Manifest121/Fast119/Policy80, source checkers and
frozen reports remain unchanged; whole-image and ownership obligations remain.
This tooling change adds zero source credit. The aggregate checkpoint is pending.

## TX64 CPU fixture and isolated DCC transport ? 17 November 2026

The owned standalone fixture passes1084 checks for six accepted width/record-clear
bodies, each strictly proved in the test EXE before execution. Source and EXE
snapshots, owned PID and compiler/library identities are retained in the
[fixture evidence](../decomp/experiments/tx64-cpu-fixture-20261117/result.json).
The unsigned negative-input width2 behavior is preserved. Engine runtime and the
source-edit/full-EXE behavior path remain pending; no new source credit.

The aggregate attempt failed on a DCC access violation in deep constructor
staging paths. Relative search paths alone failed; short owned junctions to all
identical source/library directories passed the unchanged complete verifier.
Catalog122 now transports only authenticated DCC paths, preserving switches,
order and resolved identities; focused tests cover its boundaries. Historical
compiler, source and body checkers remain unchanged. The original user roadmap
path has also been restored verbatim and pinned among55 inherited additions.
The final aggregate checkpoint remains pending.

Canonical-cache95 uses a marked sibling workspace outside the detached checkout.
DCC transport bounds both to the same shared Git workspace and refuses external
targets; seven path tests cover canonical siblings, identity and cleanup.
Final guarded receipt and full wall-time journal/report remain in ignored .local
according to the measurement workflow; narrative documents do not assert that
a merely scheduled checkpoint passed.

### 21 ноября 2026, проверка коротких виртуальных методов

В отдельном клоне три адреса с именами IDR вида `sub_…` получили привязку через виртуальные таблицы Delphi, свежий MAP и полный replay. Приняты 12 байт в Classes и Graphics. [Сравнение сканеров и доказательства](../decomp/experiments/recovery-optimization-suite-20261121/README.md).

21 ноября, cadencer subscriptions. Добавлено 9 тел и 387 байт. [Доказательства](../decomp/experiments/cadencer-subscriber-properties-20261121/README.md).

21 ноября, effect renderer subscriptions. Добавлено 24 тел и 718 байт. [Доказательства](../decomp/experiments/effect-renderer-subscriptions-20261121/README.md).

21 ноября, stock Variant operators. Добавлено 12 тел и 450 байт. [Доказательства](../decomp/experiments/stock-variant-operators-20261121/README.md).

21 ноября, HDR shader source selectors. Добавлено 40 тел и 2080 байт. [Доказательства](../decomp/experiments/hdr-shader-sources-20261121/README.md).

21 ноября, сборка 40 строк GLSL из редактируемых шейдеров, 68 492 физических байта. [Проверка](../decomp/experiments/hdr-glsl-storage-20261121/README.md).

21 ноября, исходные декларации 20 регистраторов. 4 837 строк, 388 260 новых физических байт. [Отчёт](../decomp/experiments/script-declaration-storage-20261121/README.md).

21 ноября, 1 288 строк из одиннадцати Pascal-модулей, 31 053 физических байта. [Отчёт](../decomp/experiments/pascal-constant-storage-20261121/README.md).

21 ноября, формы редактора и таблицы строк Windows. Добавлено 42 497 физических байт. [Проверка](../decomp/experiments/editor-resource-sources-20261121/README.md).

21 ноября, разметка редактора AIX и отладчика скриптов без битовых карт. Добавлено 17 024 физических байт. [Проверка](../decomp/experiments/editor-form-layout-20261121/README.md).

# Delphi Variants из Pascal

29 тел из штатного Delphi 7 `Variants.pas` дают **11 940 байт** исходного покрытия (10 079 в индексе, 1 861 — таблицы case и хвосты обработчиков). `IntOp` (встроенный asm) доказан побайтно только как зависимость без зачёта. Цикл `AnyOp` → `_VarOp` → `SimpleVarOp` доказан совместно: заданы только пары цикла, и каждая подтверждена точным доказательством своего тела. [Доказательства](proof.json) · [Входы](inputs-sha256.json) · [Цели](cases.json)

| VA | Тело | Байт (в индексе) | Профиль |
|---|---|---:|---|
| `0041FD74` | `_VarNeg` | 749 (581) | dense_case |
| `0041F454` | `NullCompare` | 230 (230) | ordinary |
| `0041DFD0` | `_VarFromInt` | 60 (60) | ordinary |
| `0041DE58` | `_VarToIntf` | 185 (185) | ordinary |
| `0041F608` | `StringCompare` | 105 (91) | frames |
| `0041C178` | `_VarToSingle` | 397 (283) | except |
| `0041B2D0` | `_VarToInt64` | 1088 (881) | except |
| `0041A80C` | `_VarToInteger` | 1097 (899) | except |
| `0041AC5C` | `_VarToShortInt` | 175 (148) | except |
| `0041AD0C` | `_VarToByte` | 166 (139) | except |
| `0041ADB4` | `_VarToSmallInt` | 247 (174) | except |
| `0041AEAC` | `_VarToWord` | 216 (89) | except |
| `0041AF84` | `_VarToLongWord` | 232 (157) | except |
| `0041B8CC` | `_VarToBoolean` | 836 (668) | dense_case |
| `0041ED94` | `NullOp` | 169 (169) | ordinary |
| `0041EE40` | `EmptyOp` | 149 (137) | frames |
| `0041C550` | `_VarToDate` | 846 (678) | dense_case |
| `0041CAB8` | `_VarToCurrency` | 965 (797) | dense_case |
| `0041E8F0` | `AnyOp` | 138 (131) | frames |
| `0041E97C` | `RealOp` | 146 (146) | ordinary |
| `0041EA10` | `DateOp` | 114 (114) | ordinary |
| `0041EB9C` | `Int64Op` | 501 (413) | except |
| `0041EED8` | `CurrOp` | 388 (388) | ordinary |
| `0041E4CC` | `VarStrCat` | 177 (164) | frames |
| `0041A448` | `_VarCast` | 553 (469) | dense_case |
| `0041E580` | `VarOpRare` | 842 (807) | frames |
| `0041F060` | `SimpleVarOp` | 633 (589) | dense_case |
| `0041F2DC` | `_VarOp` | 142 (142) | ordinary |
| `0041F674` | `VarCompareSimple` | 394 (350) | dense_case |

Тела с профилями исключений установлены в отдельных слоях по профилю
(`…-except-<profile>`), как требует политика фиксированных слотов сборщика.
Профиль `d7-except-sparse-case-v6` ([cfg](../../toolchain/c3/d7_except_sparse_cfg.py),
[link](../../toolchain/c3/d7_except_sparse_link.py), [install](../../toolchain/c3/d7_except_sparse_install.py),
тесты `tools/test_d7_except_sparse.py`) — копия замороженного v2 с двумя
расширениями: двухуровневый разреженный `case` (байтовая таблица селекторов и
таблица адресов, каждая ячейка проверена) и прямой рекурсивный вызов собственного
входа как новая активация. Сборщик `fixed-map-bindings-127/mixed.py` добавляет
этот профиль поверх существующей цепочки; прочие строки делегируются без изменений.
Полная локальная сборка дерева совпала с эталоном побайтно.

## Источник и API

Исходник — уже установленный [C3StockVariants.pas](../../recovered/pascal-variant-source-probe-20261121/C3StockVariants.pas):
закреплённый Delphi 7 `Variants.pas` с одной заменой имени unit. Слой использует тот же
носитель `VariantOperationProbe.dpr`, что и [stock-variant-operators](../stock-variant-operators-20261121/README.md);
DPR уже удерживает `_VarNeg` и `_VarFromInt`, `NullCompare` попадает в DLL через `VarCompareValue`.
Все три — register ABI. `_VarNeg` изменяет переданный Variant на месте и для строковых, OLE и
пользовательских типов делегирует уже доказанным обработчикам; `_VarFromInt` записывает целое в
`TVarData` вызывающей стороны с типом из `CRangeToType`; `NullCompare` возвращает результат
сравнения по глобальным правилам `NullEqualityRule`/`NullMagnitudeRule`. Владение Variant,
строками и интерфейсами остаётся у вызывающей стороны и Variant runtime.

## Доказательство

`verify.py` заново компилирует носитель, находит каждое тело по MAP и строкам исходника,
проверяет владение всеми фрагментами индекса, отсутствие пересечений с установленными слоями и
ledger, полный CFG и строгий replay. Для `_VarNeg` используется существующий линкер плотных
`case`: таблица, guard, ячейки и релокации проверяются в обоих образах.

Привязки:

- прежние якоря [stock-variant-operators](../stock-variant-operators-20261121/verify.py)
  (`setup`), включая OleAut32 `VarNeg` и принятые `Negate*`;
- `System.@HandleFinally` ↔ `0x404D1C` из каталога finally-обработчиков;
- типизированные данные Variants (`CBooleanToRelationship`, `CRangeToType`, правила Null):
  операнд `NullAsStringValue` в оригинальной finalization `0x420A04` при совпадающей
  маскированной форме кода, затем побайтное равенство первых 420 байт инициализированного
  DATA блока unit с одинаковыми позициями релокаций. Привязка дана только символам внутри
  сравнённого префикса; данные source credit не получают.
- `VarCastError` (две перегрузки) ↔ принятое тело `0x4192B4` из `fast-script-98af`: перегрузка выбирается
  по совпадению маскированного тела с принятым нативным.
- GUID `IInterface` для `_VarToIntf`: 16 одинаковых байт без релокаций на следующем выровненном
  адресе после тела в обоих образах; source credit не получает.

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/variants-pascal-remainder-20261122/verify.py
```

## Отложено

Исследовательские пробы того же носителя (скрипт не сохранён) показали следующие блокеры:

- `NullOp` → `_VarToBoolean`, `SimpleVarOp` → `NullOp`, `_VarOp` → `SimpleVarOp`, `_VarAdd/_VarSub/_VarMul/_VarRDiv` → `_VarOp`:
  цепочка закрывается после доказательства `_VarToBoolean` (несколько фрагментов, finally).
- `_VarToLStr`, `_VarToWStr`, `VarCompareRare`, `VarCompareAny`, `VarTo{L,W}StrCustom`: другая версия исходника.
- `VarCompareSimple` (dense-case): `_VarToInteger` теперь доказан — кандидат на следующую партию.
- `StringCompare`, `FindCustomVariantType`: finally-кадр регистрируется через `xor edx,edx`, а не
  `xor eax,eax`; существующие профили finally его не принимают.
- `_VarToLStr`, `_VarToWStr`: нативное тело резервирует иное число локальных строк, чем D7 `Variants.pas`
  (другая версия исходника), так что это не только пробел профиля.
- `VarArrayCopyForEach`, `FindVarData`: длины свежего и исходного тел различаются.
- `VarInvalidNullOp` занят другим участником.

## Стадии

Свежие MAP/CFG/ABI/replay proofs, ownership, ledger и preflight выполнены.
**Полный EXE checkpoint, пробная правка и выполнение в игре — pending.** Каталог
`native_index_v2.json` обновляется при интеграции. Для намеренной правки измените тело в
`C3StockVariants.pas`, сохраните ABI и размер, пересоберите по
[руководству сборки](../../recovered/README.md) и проверьте отрицание, сравнение с Null и
упаковку целых в изолированном сценарии.

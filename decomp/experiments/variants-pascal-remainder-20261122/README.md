# Delphi Variants: `_VarNeg`, `NullCompare`, `_VarFromInt`, `_VarToIntf`

Шесть тел из штатного Delphi 7 `Variants.pas` дают **1 726 байт** исходного покрытия:
1 430 байт индекса и 168 байт таблицы переходов `case` в `_VarNeg`. [Доказательства](proof.json) · [Входы](inputs-sha256.json) · [Цели](cases.json)

| VA | Тело | Байт | Профиль |
|---|---|---:|---|
| `0041FD74` | `_VarNeg(var Dest: TVarData)` | 749 (581 в индексе) | `d7-guarded-dense-case-v1` |
| `0041F454` | `NullCompare(L, R: TBaseType; OpCode: TVarOp): TVarCompareResult` | 230 | ordinary |
| `0041DFD0` | `_VarFromInt(var V: TVarData; const Value: Integer; const Range: ShortInt)` | 60 | ordinary |
| `0041DE58` | `_VarToIntf(var Intf: IInterface; const V: TVarData)` | 185 | ordinary |
| `0041F608` | `StringCompare(const L, R: TVarData): TVarCompareResult` | 105 (91 в индексе) | `d7-frames-bounds-v1` (finally через edx), ordinary link |
| `0041C178` | `_VarToSingle(const V: TVarData): Single` | 397 (283 в индексе) | `d7-except-multiframe-stack-v2` |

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
- `_VarToLStr`, `_VarToWStr`, `VarCompareRare`, `VarCompareAny`, `_VarToSingle`, `_VarTo{Byte,ShortInt,SmallInt,Word,LongWord}`,
  `VarTo{L,W}StrCustom`, `_VarToInteger`: `case` вместе с finally-кадром строк; ни профиль dense-case,
  ни `d7-guarded-dense-case-finally-v1` не принимают их форму регистрации.
- `VarCompareSimple` (dense-case) → `_VarToInteger`.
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

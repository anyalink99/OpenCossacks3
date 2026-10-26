# Расширенный GLScene math-пакет, 25 октября 2026

По текущему поручению продолжен разбор GLScene более крупным связанным пакетом.
**40 новых полных Pascal-тел / 2 923 уникальных индексированных байта** включены
в `recovered/project.json`. Вместе с предыдущими тремя это 43 тела / 4 629 байт
за два последовательных шага, без повторного зачёта.

Общий результат этой ветки: **1 049 тел / 53 746 индексированных байт /
1,793172293%** фиксированного индекса 2 997 258 байт. В основной сборке —
967 тел / 48 898 индексированных байт. 694 байта вне индекса и знаменатель
не изменены. Полнота GLScene и всей игры не заявляется.

## От выбора к полным доказательствам

Использован сохранённый survey-каталог исторических GLScene. Исключены remote
accepted intervals и три ранее принятых локальных тела. Детальные MAP line tables
связывают symbol/overload ordinal с полным source routine; отброшены inline ASM,
assembler alternatives и forward declarations. Два неоднозначных кандидата
уточнены связями direct-call graph без выбора ближайшего адреса или имени.
`selection.json` сохраняет roots, source prototypes/lines и исходные candidates.

Два historical carrier units и их VectorTypes/includes находятся в production
`pascal-glscene-math`. Только установленный whitelist даёт source credit.
Неустановленные routines, ASM, helper implementations и CPU initialization
не попадают в EXE. Зафиксированные source/ABI/владение:
[руководство модуля](../../recovered/pascal-glscene-math/README.md).

Исходные MAP/DLL/findings находятся в `reference/`. Native index независимо
ограничивает каждое тело. Fresh MAP contributions + полный reachable CFG задают
границы compiler output. Неизменённый prove_body проверяет каждый байт и
адресную связь; external callees связаны по именам/перегрузкам, globals — по
именам, ширинам/типам и полному initial content. Повторные typed spans учитываются
один раз. Отсутствующая или конфликтующая identity вызывает отказ.

`pass03` retains the final full proof reports.
Carrier assertion metadata содержали абсолютные пути и сдвигали CODE между
каталогами. Единственная адаптация `{$C-}` записана в `carrier-adapters.json`:
selected routines не содержат Assert, их алгоритмы/line numbers не изменены,
неустановленные helper assertions не переносятся в игру. Checker не изменён.

У перегруженных символов имя MAP не уникально. Source lines и tuple
`(segment, qualified symbol, overload ordinal)` независимо определяют entry;
install row фиксирует его compiled VA/hash и полную link proof. Нельзя выбирать
любой одноимённый символ. Fresh recompilation повторно проверяет tuple, source
ownership, полный CFG, все patches и byte equality.

## Численные проверки и ограничения

Owned CPU-программы выполнили **23 891 проверку**: 21 603 для carrier 2003 и
2 288 для 2006. Это интерполяция/экстраполяция массивов, XYZ/W, matrix coefficients,
inverse rotations, plane normals, triangle area, degree/radian units, quaternion
angle-axis, angular normalization, sign/max/clamp, reflected vectors/matrices,
visible sphere radius, clipping cases, rotation orthogonality и FastArcTan2 accuracy.
Angular-vector fixture покрывает equal-input path, не произвольные Euler transitions.
Upstream helpers исполняются только как owned numerical fixtures, а не native
engine dependencies. Нулевые/перекрывающиеся массивы, вырожденные геометрические
входы, NaN/Inf, специальное включение 3DNow и engine rendering не проверены.
Игра не запускалась. Полная baseline сборка должна быть byte-exact.

После setup/sync и собственного claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/glscene-math-batch-20261025/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py ledger --check
```

Fresh verifier is registered in the accepted ledger and invoked by guarded
validation. `reference/*/catalog.json` retains only the survey symbol tuples and
operand positions needed for attribution, with original probe/MAP hashes.
`source-origins.json` reconstructs upstream input bytes using explicit inverse
edits and verifies both original and adapted SHA256 values. No stored executable
is trusted as a substitute for a fresh full proof.

## Source-only repository layout

Editable Pascal and required Delphi dependencies live in `decomp/recovered/`.
This directory retains scripts, fixture sources, upstream provenance, native
evidence, installation bindings and the final complete proof reports. Repeated
source copies, probe DLLs, DCUs, MAPs, compiler logs and intermediate build archives
are not repository inputs. Fresh verification compiles probes and detailed MAPs
in ignored `.local` scratch directories and repeats the complete native byte,
CFG, source-line, relocation and ABI checks. The final proof reports are unchanged.
Full EXE byte matching and source coverage are unchanged; no game launch is needed.

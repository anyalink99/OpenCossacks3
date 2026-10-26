# Три математических тела из исторических GLScene

25 октября 2026, продолжение разрешённого пользователем поиска и byte-matching
восстановления. **3 новых полных Pascal-тела / 1 706 индексированных байт**
включены в основную сборку `recovered/project.json`.
Общий итог: **1 009 тел / 50 823 байта / 1,695649824%** фиксированного индекса
2 997 258 байт. Основная сборка: 927 тел / 45 975 индексированных байт.
Прежние 694 внеиндексированных байта и знаменатель не изменены.

| Функция | Native VA | Полное тело |
| --- | --- | ---: |
| MatrixDecompose | 004A5218 | 1 079 |
| QuaternionSlerp | 004A6FA4 | 334 |
| ExtractFrustumFromModelViewProjection | 004A7D00 | 293 |

Исходник для разработки и [контракт API/владения/ограничений](../../recovered/pascal-math-transform/README.md)
находятся в `recovered/pascal-math-transform`. Оригинальные MPL notices сохранены
в `UPSTREAM-NOTICES.txt`; происхождение архивов и прототипы helper-границ —
`source-provenance.json`. Полные исходные ZIP сохранены локальным исследованием
GLScene, их SHA закреплены там; unrelated upstream units не вендорятся.

## Доказательство

Индекс независимо задаёт полные native chunks. MAP contributions и reachable CFG
ограничивают compiler bodies. Неизменённый `address_link.prove_body` проверяет
каждый байт и каждую адресную связь. 17 named native ABI boundaries, runtime
COS/SIN и mutable EPSILON2 не получают source credit. Их compiler-only anchors
не устанавливаются в EXE. Для SIN/COS дополнительно доказаны полные runtime-тела.
EPSILON2 связывается по named DATA symbol, 4-байтному типу и одинаковой инициализации.

`pass03/report.json` сохраняет полные успешные CFG/instruction boundaries
и address proofs. DLL и подробный MAP пересобираются свежим verifier.

Recovery-profile bounds получил только точное кодирование `F3 A5` (`REP MOVSD`),
которое настоящий Delphi использует для копирования матриц. Обычный graph/edit
профиль не изменён, остальные REP/SSE/segment/address/operand overrides не
разрешены. Тесты подтверждают отказ иных кодирований, обычного graph-профиля и
неравного счётчика копирования. Побайтовое сравнение и linker не ослаблены.

## Численные проверки

Fresh verifier заново компилирует и доказывает три тела, затем выполняет
**11 309 проверок** в отдельной owned Delphi CPU-программе. Её реализации
native helpers перечислены в `fixture_support.py` и не выдаются за доказанные
исходники native helpers. Проверены диагональные affine-матрицы с переносом,
исторические squared-scale outputs, ранние отказы без изменения выхода,
все шесть плоскостей, интерполяция/экстраполяция кватернионов, равные и
антиподальные ориентации, размеры типов, границы выходов и неизменность входов.

Историческое чтение неинициализированной `tinvpmat` в perspective branch
сохранено для byte matching, но не исполняется. Поведение на вырожденных
плоскостях, нулевых кватернионах и произвольных NaN/Inf не заявляется.
Игра не запускалась. Полнота GLScene и проверка новых правок в движке не заявляются.

После setup/sync и собственного maintenance claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/math-transform-recovery-20261025/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py ledger --check
```

Guarded validation дополнительно запускает fresh verifier этого этапа и все
проверки accepted ledger. Итоговая сборка должна совпасть с оригиналом целиком,
SHA-256 `1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.

## Source-only repository layout

Editable Pascal and required Delphi dependencies live in `decomp/recovered/`.
This directory retains scripts, fixture sources, upstream provenance, native
evidence, installation bindings and the final complete proof reports. Repeated
source copies, probe DLLs, DCUs, MAPs, compiler logs and intermediate build archives
are not repository inputs. Fresh verification compiles probes and detailed MAPs
in ignored `.local` scratch directories and repeats the complete native byte,
CFG, source-line, relocation and ABI checks. The final proof reports are unchanged.
Full EXE byte matching and source coverage are unchanged; no game launch is needed.

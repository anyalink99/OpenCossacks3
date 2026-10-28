# Исторические GLScene: расширенный поиск, 25 октября 2026
Portable export prepared for local main integration. Original survey commit: `e6e69a00d9d7b359a8f0be5bdca4ec6c393ea158`.
`summary-portable.json` and `artifact-receipt-portable.json` retain the historical
results and original-file hashes. Compiler diagnostic text is omitted and
workspace prefixes are relative. The original frozen reports and local archive
are unchanged. No new recovery coverage or new historical archive verification
is claimed by this export. Raw scanner output belongs only in ignored ARTIFACTS.


Поручение: поиск старых версий модифицированной игровой GLScene и проверка
возможности массового совпадения исходников с закреплённым EXE. Игра не
запускалась, production-исходники и accepted ledger не изменялись.
**Принятое новое покрытие: 0 байт; общий показатель остаётся 1,638731134%.**

## Входы и метод

Скачаны десять вариантов: официальные 0.8.2 (2001), 0.9b (2002), 0.9.1 (2003),
1.0.0.0714 (2006), Lazarus 0.9.1.2/0.9.1.6 (2005/2006), а также датированные
снимки CVS/SVN на конец 2002, конец 2003, июнь 2004 и июнь 2005.
История получена через зеркало `svn2github/glscene`; это происхождение архива,
а не установление точной версии игрового форка. Полные URL/commit/SHA находятся
в `archives.json` и `history-archives.json` локального архива.

Источники поиска:
- https://sourceforge.net/projects/glscene/files/GLScene/
- https://sourceforge.net/projects/lazarus-ccr/files/GLScene/
- https://sourceforge.net/projects/lazarus-ccr/files/OldFiles/
- https://github.com/svn2github/glscene

Закреплённый Delphi 7 компилирует геометрию, GeometryBB, PersistentClasses,
VectorLists, XCollection, GLScene и GLObjects. Typed anchors удерживают публичные
геометрические процедуры, class anchors удерживают VMT и достижимые зависимости.
Последний способ не гарантирует удержания всех невиртуальных методов библиотеки.
Ни одна полученная DLL не исполняется. Размеры и замкнутость полных тел определяет
существующий `geometry_catalog.probe_spans`, независимо от размеров игрового кода.

Сравнение сохраняет инструкции, регистры, константы, смещения полей и внутренние
переходы. Для структурных кандидатов существующий `structural_body` выделяет
только прямые вызовы и адресные операнды с relocation evidence. Все их ссылки
сохранены явно и остаются недоказанными. Checker не изменён.

Для снимков 2003/2004 созданы отдельные производные деревья `*-winpaths`:
заменены только разделители include-путей. В снимке 2003 рядом с GLCrossPlatform
добавлен байт-идентичный GLScene.inc для полного написания `$include ../...`.
Оригинальные деревья сохранены. `winpaths-adapter.json` фиксирует изменения.
Это совместимость файлового ввода DCC32, не правка алгоритмов.

Три недостающих настоящих ресурса VCL (`Buttons.res`, `ExtDlgs.res`, `Controls.res`)
прочитаны точными HTTP ranges с исходного носителя Delphi 7. `vcl-resources.json`
содержит offsets/size/SHA; хеш всего ISO не проверялся. В основной toolchain
ничего не установлено. Первоначальные отказы находятся в scan-отчётах.
Lazarus-архивы не собраны D7 из-за FPC-директив/структуры includes; это **не ноль
совпадений**, а отсутствие результата компиляции. 0.8.2 GLScene также не собрана
из-за несовместимого GLScreen; её геометрия/списки проверены отдельно.

## Результат после удаления повторов

Каждый адрес и пересекающийся интервал учитывается один раз. Исключены любые
пересечения с текущим accepted ledger. Разные версии/имена одного тела не
суммируются. «Однозначный» ниже означает единственный адрес внутри проверенного
индекса, а не доказанное имя, происхождение или отсутствие такого кода вне индекса.

| Уровень новых кандидатов | Адресов | Байтов | Доля фиксированного индекса |
| --- | ---: | ---: | ---: |
| Все, включая неоднозначные | 1 294 | 38 094 | 1,27096% |
| С единственным адресом | 272 | 17 952 | 0,59895% |
| Из них буквальные, без адресных ссылок | 74 | 2 065 | 0,06890% |
| Буквальные, длиной не менее 16 байт | 52 | 1 818 | 0,06066% |

Все строки — кандидаты, а не принятые Pascal-исходники. Среди них встречаются
upstream inline ASM, общие getters/RTL-алгоритмы и одинаковые реализации разных
методов; библиотечное владение требует проверки. Совпадения вне индекса не ищутся.
Даже 17 952 байта нельзя автоматически прибавлять к покрытию.

После проверки полных GLScene/GLObjects больше однозначных новых байтов дал
1.0.0.0714 (14 118); версия 0.9.1 дала 12 154, снимок конца 2003 — 12 265,
снимок июня 2004 — 12 717. Наборы пересекаются. В отдельной геометрической пробе
0.9.1 сильнее 2006. **Одной полностью совпавшей версии не обнаружено.**

Перспективные крупные Pascal-кандидаты: `MatrixDecompose` (`004A5218`, 1079 байт),
`QuaternionSlerp` (`004A6FA4`, 334), `ExtractFrustumFromModelViewProjection`
(`004A7D00`, 293). Их адресные зависимости пока не доказаны. Есть буквальные
кандидаты `TGLBitmap32.SetAlphaFromIntensity` (`004C275C`, 71) и
`TPersistentObjectList.IndexOf` (`0089DF38`, 71). Следующий содержательный этап —
проверить ABI/владение и замкнуть зависимости связанных групп этих кандидатов,
затем строго prove_body, включение в основной EXE и byte-exact сборка.

## Артефакты и повторение

Локальный полный архив этой машины:
`.local/glscene-survey-20261025`.
Он содержит исходные ZIP, оригинальные и адаптированные исходники, DPR/DLL/MAP,
compiler logs, явные ссылки кандидатов, отказы, `summary.json`,
`candidate-catalog.json` и SHA-manifest. Старые frozen отчёты не переписаны.

После обычных setup/sync и своего узкого maintenance claim, с тем же набором
проверенных входов в ARTIFACTS:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/glscene-revision-survey-20261025/scan.py --artifacts ARTIFACTS --mode both --label=-fresh --only 091 1000714
python decomp/experiments/glscene-revision-survey-20261025/summarize.py --artifacts ARTIFACTS
python decomp/experiments/glscene-revision-survey-20261025/freeze_artifacts.py --artifacts FROZEN_ARTIFACTS
```

Для нового прогона используйте копию входов в отдельном каталоге: frozen архив
не перезаписывается. Manifest проверяет сохранность артефактов; он не является
доказательством восстановления исходников. Скрипты компиляции и суммирования
сохранены в этой ветке задачи, публикации в main не было.

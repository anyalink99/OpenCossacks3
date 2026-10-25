# Новое покрытие Pascal, 25 октября 2026

По отдельному поручению пользователя три агента GPT‑6.1 Sol (reasoning high)
восстановили **70 новых полных тел / 4 135 уникальных индексированных байт**.
Все семь слоёв включены в `recovered/project.json`; перенос прежнего кода,
native helper declarations, DCU и отклонённые кандидаты не дают прироста.

| Метрика | До | После |
| --- | ---: | ---: |
| Уникальные доказанные Pascal-тела | 936 | 1 006 |
| Байты внутри фиксированного индекса | 44 982 | 49 117 |
| Покрытие индексированных байтов | 1,500771705% | 1,638731134% |
| Pascal-тела в основной сборке | 854 | 924 |
| Индексированные байты основной сборки | 40 134 | 44 269 |
| Доказанные байты вне индекса, отдельно | 694 | 694 |

Знаменатель неизменен: 2 997 258 байт / 22 368 входов **неполного** индекса.
82 прежних экспериментальных тела / 4 848 байт остаются вне production и
учитываются один раз. Новые источники не меняют прежние frozen reports.
[Новый расчёт с VA/интервалами](coverage-final.json),
[общий accepted ledger](../../../recovery/accepted.json).

| Принятый объём | Тел | Новых байт | Delphi fixture checks |
| --- | ---: | ---: | ---: |
| [Векторы и матрицы](../coverage-math-20261025/README.md) | 13 | 1 232 | 663 |
| [Полигон и преобразования](../coverage-math-20261025/batch02/README.md) | 6 | 563 | 607 |
| [Вращение вокруг оси](../coverage-math-20261025/batch03/README.md) | 2 | 326 | 2 527 |
| [Контейнер объектов](../coverage-data-20261025/README.md) | 24 | 1 027 | 54 789 |
| [UTF-16 поиск и копирование](../../recovered/pascal-coverage-data/text/README.md) | 2 | 130 | 33 850 |
| [Координаты сцены](../coverage-scene-20261025/README.md) | 19 | 559 | 18 |
| [Объекты сцены](../coverage-scene-20261025/objects/README.md) | 4 | 298 | 9 |
| **Всего** | **70** | **4 135** | **92 463** |

Архивы содержат полный Pascal, compiler DLL/MAP/log, независимые native chunks,
CFG и строгие proofs. Каждый fresh verifier компилирует заново и проверяет
сохранённые хеши. Общий publish требует свежую полную смешанную сборку,
проверку accepted ledger и все семь verifiers на одном committed HEAD.
Ожидаемый SHA-256 полного baseline EXE:
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.

## Что теперь можно редактировать и что не доказано

Рабочие источники находятся в `recovered/pascal-coverage-math`,
`recovered/pascal-coverage-data` и `recovered/pascal-coverage-scene`.
Связанные руководства описывают API, borrowed views, владение памятью,
граничные условия и оставшиеся native helpers. В частности, обновление dirty
флагов сцены обязано обходить детей даже при уже отмеченном родителе.

Это восстановленные и интегрированные части модулей с CPU-фикстурами.
Новые полезные правки полного EXE в движке в этом проходе не проверялись.
Фикстуры с подставленными математическими helpers не доказывают их native
реализацию; placeholders не устанавливаются. Игра и installed assets не
запускались и не изменялись. Полнота камеры и всей игры не заявляется.

## Квота и остановка

[Начальный снимок](usage-before.json): использовано 8%, осталось 92%.
[Снимок перед общей проверкой](usage-handoff.json): 12% / 88%.
На 12% новые кандидаты остановлены; запас оставлен для validate/publish.
Пользовательский предел — не менее 85% остатка. Это целочисленный счётчик
всего аккаунта, включая координатора; он не измеряет отдельно расход Sol.
Сброс той же недельной квоты: около Unix `1793383168` (наблюдалось ±1 с).
Результат одного небольшого прохода нельзя линейно переносить на весь EXE.

## Повторная проверка

После setup, sync и регистрации собственного maintenance claim:

```powershell
python tools/recovery.py validate --claim CLAIM_UUID `
  --proof-script decomp/experiments/coverage-math-20261025/verify.py `
  --proof-script decomp/experiments/coverage-math-20261025/batch02/verify.py `
  --proof-script decomp/experiments/coverage-math-20261025/batch03/verify.py `
  --proof-script decomp/experiments/coverage-data-20261025/verify.py `
  --proof-script decomp/experiments/coverage-data-20261025/verify_text.py `
  --proof-script decomp/experiments/coverage-scene-20261025/verify.py `
  --proof-script decomp/experiments/coverage-scene-20261025/objects/verify.py
```

Validation receipt локален и привязан к точному HEAD/base. Guarded publish
публикует только этот проверенный HEAD. Общая регистрация защищает участников
в пределах протокола; принятые VA/интервалы нельзя восстанавливать повторно.

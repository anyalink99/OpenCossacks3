# Реальный пример увеличения Pascal-функции

`sub_00553934` выросла с 7 до 15 байт после второго присваивания тому же полю.
Это пример размещения изменённого тела, не доказательство восстановления всей
игры или эквивалентности исходному коду: дополнительная инструкция меняет ECX.

Windows `SEC_IMAGE` загрузила изменённый PE без запуска игры/инициализаторов.
Вызов через реальный входной JMP в `.c3text` совпал со свежим Pascal-телом
в 64 случаях по регистрам, флагам и памяти. Это отдельная проверка размещения,
не полноценный игровой runtime-тест; неизвестные косвенные входы остаются риском.

Воспроизведение из корня репозитория:

```powershell
python decomp/decomp.py batch init --source recovered --project .local/edited-copy
Copy-Item decomp/experiments/grown-leaf/C3NativePrimitives.pas decomp/.local/edited-copy/pascal-primitives-fields/C3NativePrimitives.pas
cmd /c decomp\toolchain\c3\build_pe_leaf_worker.bat
python decomp/decomp.py out-of-line --project .local/edited-copy --function sub_00553934 --output .local/edited-copy/build/cossacks.edited.exe --allow-source-edits
```

Каталог новой копии должен быть пустым; существующие edits не перезаписываются.
`cossacks.grown-demo.exe` и `placement-report.json` — проверенные артефакты
этого эксперимента. Рабочий byte-exact baseline в `recovered/` не изменён.

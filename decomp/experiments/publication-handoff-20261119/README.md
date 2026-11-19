# Перенос checkpoint и пакетное закрытие claims

Если разрешение на публикацию уже есть, выполните `validate` и `publish` под одним активным `main-publication-window`. Если окно локального checkpoint уже освобождено, возьмите новое и перенесите подтверждение на него.

```powershell
python tools/recovery.py claim --actor ACTOR --task "Publish verified HEAD" --resource main-publication-window
python decomp/experiments/publication-handoff-20261119/publication.py adopt-checkpoint --claim NEW_WINDOW --from-claim RELEASED_WINDOW
python tools/recovery.py publish --claim NEW_WINDOW
```

Перенос поддерживает сохранённые checkpoints `iteration126` из того же клона. Нужны чистое рабочее дерево, тот же `HEAD`, тот же `origin/main`, доступ к обоим claims и сохранённый detached checkout с EXE и журналами. Команда повторяет аудит закреплённых входов, сверяет завершённые доказательства и проверяет размер и SHA‑256 полного EXE. Исходная квитанция сохраняется, а новая содержит ссылку и хеши использованных записей. Публикацию выполняет штатный guard. Если входы изменились или архив неполон, выполните `validate --claim NEW_WINDOW`.

После появления диапазонов в удалённом ledger закройте полностью принятые claims одним обновлением ветки `recovery-coordination`.

```powershell
python decomp/experiments/publication-handoff-20261119/publication.py finish-many --claim FIRST_VA_CLAIM --claim SECOND_VA_CLAIM --reason "Accepted in main"
```

Перечислите только claims своего клона, полностью покрытые `origin/main`. У каждого проверяются полномочия, состояние и покрытие всех интервалов. Если хотя бы один claim не проходит проверку, весь запрос отклоняется. Повтор команды после обрыва сохраняет причины и время уже завершённых claims. При гонке используется штатный повтор транзакции с чтением актуального состояния.

Локальные регрессии с изолированным Git remote запускаются командой `python decomp/experiments/publication-handoff-20261119/test_publication.py`.

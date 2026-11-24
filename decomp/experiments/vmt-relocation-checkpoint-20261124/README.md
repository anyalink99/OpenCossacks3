# Общий checkpoint новых записей релокации

Маршрут наследует checkpoint-speed-2. При изменении NASM-производителей проверяет прежний список по зафиксированному digest, ровно одну новую запись по proof.json и все оставшиеся поля manifest прежним checker. Отдельный fresh verifier проверяет VMT, 20 788 записей, инверсию 41 576 байт и сборку проверяемой секции через штатную команду mixed build. Составной тест сохраняет историческую проверку 2 879 байт и проверяет разность физических масок до и после нового производителя.

Команды интегратора внутри его клона, после добавления результатов других исполнителей:

    python tools/checkpoint_prepare.py --runner decomp/experiments/vmt-relocation-checkpoint-20261124/runner.py --refresh-inventory --gates-only
    python tools/checkpoint_prepare.py --runner decomp/experiments/vmt-relocation-checkpoint-20261124/runner.py --fast-build
    python decomp/experiments/vmt-relocation-checkpoint-20261124/runner.py validate --claim WINDOW_UUID --cache .local/cache310 --workers 4
    python tools/recovery.py publish --claim WINDOW_UUID

При первом вызове prepare может обновить reviewed-inputs.json. Проверить и зафиксировать эти изменения перед полным checkpoint. Прогрев и validator вызывают один checkpoint_transition_test.py. Вызов с другим runner сохраняет его прежний выбор теста, если рядом с runner отсутствует собственный checkpoint_transition_test.py.

После появления проверенного пакета в remote main исполнитель из своего клона завершает data claim:

    python decomp/experiments/vmt-relocation-checkpoint-20261124/finish_data.py --claim DATA_UUID

Команда повторно получает remote и проверяет полномочия владельца в протоколе shared claims, Git blobs источников, физический proof, installed chunk и точное равенство интервалов заявки и принятых данных. Координация хранит accepted_main и ссылку на data_proof. Ledger функций остаётся отдельным источником учёта.

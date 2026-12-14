# Работа в этом репозитории

Следуйте текущим указаниям пользователя и его разрешённому объёму. Этот файл не
даёт полномочий на действия вне порученной задачи, отправку сообщений или изменение
установленной игры сам по себе.

## Базовые ориентиры
- Прочитайте README, PROGRESS.md, DEVELOPMENT_DIRECTION.md и CONTRIBUTING.md.
  Активный проект: `decomp/recovered`; `decompiled` — справочный псевдокод.
- Извлечённые исходники Delphi 7 доступны в [decomp/reference/delphi7](decomp/reference/delphi7/README.md).
  Сначала ищите RTL/VCL и другие units там; снимок не редактируйте, нужные файлы
  копируйте в эксперимент. Само наличие справочных исходников не даёт source credit.
- Используйте [repo-owned recovery skill](.agents/skills/cossacks-recovery/SKILL.md).
  Для настройки/проверки: `python tools/recovery.py setup|doctor`.
  Для быстрого просмотра активных клеймов (без дампа 27 МБ `claims.json`):
  `python tools/recovery.py status --compact` (или `decomp/toolchain/c3/fast_recovery_ops.py status`).

## Строгие инварианты (не ослаблять)
- Сохраняйте честное доказательство из реальных исходников (`DCC32.EXE` / `NASM`,
  полный CFG/ABI/relocation/poisoned-opaque replay) и побайтовое совпадение полного
  образа `5 768 048` байт (`1a88936e...`).
- Заглушки, identities, DCU, машинный NASM-перевод и контейнеры байтов не считаются
  восстановленными исходниками (BASM в Pascal-юнитах засчитывается с 28 ноября 2026,
  см. PROGRESS.md).
- Запрещены двойной зачёт и пересечение интервалов: каждый байт имеет ровно одного
  владельца. Не начинайте уже принятые или занятые VA/диапазоны; используйте shared
  claims на `recovery-coordination`. Не меняйте dirty tree через `reset`/`stash`/`pull`.
- Конечная цель — воспроизводимая сборка и работа без фрагментов оригинального EXE
  (код, таблицы, метаданные и инициализация из поддерживаемых исходников/описаний).
  Основная метрика — официальный DRM-free релиз `decomp/game-g/cossacks.exe`
  (`5 621 248` байт); полный Steam-образ (`5 768 048` байт) сохраняется как историческая.

## Быстрый индуктивный конвейер по умолчанию (O(Delta), ноль новых дисковых кэшей)
- **Не пересчитывайте неизменную историю с нуля на каждую партию.**
  Репозиторий использует компактный криптографический якорь `recovery/anchor.json`
  (~48.6 КБ, `zlib`-вектор всех 5 768 048 байт + Git Merkle OID) и классификатор
  `decomp/toolchain/c3/git_merkle_anchor.py`.
- **Новые данные восстанавливайте через merge-free декларативные слои
  `decomp/toolchain/c3/data_layers.py`** (`decomp/recovered/project-manifest/data-layers/<name>.json`)
  вместо переписывания общих 64 КБ `.asm`-чанков и `base.json`. Это исключает
  конфликты слияния между параллельными участниками и многочасовые ребейзы.
- **Не плодите новые копипастные папки `run-YYYYMMDD-publication-NN/` и новые полные
  копии `class-metadata-witness-*`.** Используйте единые инструменты:
  - публикация и валидация: `python tools/publish_checkpoint.py ship|validate|publish`
    (или `python tools/recovery.py validate --claim <ID>` → `publish --claim <ID>`);
    по умолчанию используется изолированный sparse worktree (~1.5 с вместо 150 с) и
    индуктивная проверка (`fast_ledger_check` + `source-inventory-v13` + `delta_exe_build`
    с poisoned-opaque `b ^ 0xFF` replay → **~3–10 с**);
  - проверка `cmw`: `decomp/experiments/fast-publication-template-20261214/run_cmw_fast.py`
    (с `--base-declarations` для delta-проверки за ~1.2 с);
  - широкий поиск по готовым Delphi DLL/MAP: `tools/recovery.py scan --workers <N>`
    (до 16 воркеров; принимайте пачками через `accept-batches`).
- **Не материализуйте 437 МБ `project.json` без необходимости:** `ledger --check`
  и `fast_ledger_check.py` работают напрямую по Git OID / шардам `project-manifest/layers/*.json`.
- **Автоматический полный пересчёт по конкретной причине:** если изменились нативный EXE,
  `native_ranges.json`, компилятор/линкер, исторические исходники/слои/адаптеры или
  базовый чекер — `git_merkle_anchor` автоматически отклоняет delta-режим и требует
  полный прогон (`--full`: `source-inventory-v12` + `checkpoint-speed-4/build_speed_v4.py`).
  Не переписывайте старые frozen-отчёты.

## Ветки, интеграция и публикация
- Локальные рабочие ветки разрешены; для Niotid используйте `work/niotid/<task>`.
  На GitHub разрешены только `main` и служебная `recovery-coordination`:
  локальные рабочие ветки не пушьте и не создавайте для них PR. Не force-push.
- Для параллельных участников используйте отдельные клоны и shared claims, не один
  общий checkout. При наличии поручения до публикации в `main` самостоятельно выполняйте
  интеграцию, разрешение конфликтов, `validate` и guarded `publish` под ресурсным
  claim `main-publication-window`. После принятия завершайте VA claims через `finish`.
- Прямой `git push origin main` обходит локальный guard и не является частью протокола.

## Качество подсистем, документация и тесты
- Приоритет — пригодная для разработки подсистема (понятные API, типы, владение,
  воспроизводимый путь «правка исходника → EXE → проверка поведения»).
  Покрытие и побайтовый baseline сами по себе не означают завершения подсистемы;
  непроведённые source-edit/runtime стадии отмечайте как pending.
- Для камерных правок используйте fresh `decomp/toolchain/c3/camera_contract.py`
  (borrowed views не дают права владения; preset views движения/менеджера — 117/120 байт).
- При выборе семейства сверяйтесь с [банком наблюдений](decomp/experiments/recovery-knowledge/README.md)
  и `python tools/recovery.py catalog` (`decomp/reference/native_index_v2.json`).
- README — короткая входная страница; две оси прогресса ведите в PROGRESS.md,
  этапы — в `docs/RECOVERY_HISTORY.md`.
- Native tests — только owned PID / полный owned asset snapshot и оконный поток.
  Не меняйте installed mods/profile и не делайте бесконечные retries modal-ошибок.
- Общая регистрация не гарантирует защиту от действий вне протокола. Не выдавайте
  наличие подписки за готовое окружение, доступность модели или право записи Git.

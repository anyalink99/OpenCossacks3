# Калибровка GPT-6.1 Sol / high, 16 октября 2026

Реальный ограниченный первый проход на **24 новых функциях / 2655 owned bytes**. Принято строгим checker **12 / 24**, **348 байт**: 2 literal exact, 10 address-resolved exact. Подготовлено 14 Pascal кандидатов; 10 функций диагностированы без компиляции, 2 остались rejected. Это не полное восстановление EXE и не поведенческий тест. Зависимости привязаны к прямым вызовам; их тела и прототипы не объявляются восстановленными.

Модель: GPT-6.1 Sol, reasoning high. Speed/service tier: unknown. Начальный UTC: 2026-10-15T23:09:37+00:00. Промежуточный срок завершения артефактов: 2026-10-15T23:17:33.721495+00:00; затрачено 476.7 s. Финальные usage snapshots и окончательная длительность добавляются отдельно после упаковки. Usage integer проценты не позволяют трактовать неизменность как бесплатную работу.

Выборка заморожена до чтения target source/decompile: seed 20261016, random.Random, четыре VA из каждого VA-sorted stratum. Precedence: boundary/nonclosed CFG/size>500; hard data/indirect/FPU/SEH; direct calls; loops; branches; simple. Excluded baseline 890 (796 Pascal + 94 stock DCU), union prior selections 80. Все шесть найденных selection файлов (experiments + .local) pinned. Под cap <=1200 осталось 21 120 функций; tail >1200 исключён: 278 / 735 814 байт. Не было замены кандидатов после неудач. Pool counts/bytes и полный tail в selection.json.

Native chunks hashed отдельно; sub_00559B8C не изображён contiguous. Harness compilation-subset.json содержит только 14 фактически предложенных contiguous функций, а полная frozen selection остаётся 24. Дизассемблирование и byte matches есть для всех 24, decompile для 23; пустая RET отсутствует в Ghidra function catalog. CFG запрошен только для loops/boundaries. Checker и reference pins совпали после работы. Production/source/recovered/reference не изменялись, target не запускался, коммитов/пуша нет.

Транспорт evidence RPC: 13.767 s, connection RPC: 19.911 s. Успешная batch compile + verify: 0.677 s. Время модели отдельно не измерено; остаток wall-clock нельзя выдавать за чистое вычисление модели.

| VA | Group | Bytes | Source passes | Proof |
|---|---|---:|---:|---|
| 0x0046B978 | simple | 1 | 1 | literal_exact |
| 0x007D95A0 | simple | 17 | 0 | blocked |
| 0x0078E450 | simple | 7 | 1 | literal_exact |
| 0x005E9480 | simple | 15 | 2 | rejected_after_two_source_passes |
| 0x00704738 | branches | 31 | 1 | address_resolved_exact |
| 0x0053C32C | branches | 20 | 1 | address_resolved_exact |
| 0x005EE31C | branches | 30 | 2 | address_resolved_exact |
| 0x004CC3C0 | branches | 9 | 1 | address_resolved_exact |
| 0x0040EA3A | loops | 47 | 0 | blocked |
| 0x00768BD4 | loops | 51 | 1 | address_resolved_exact |
| 0x00546B54 | loops | 46 | 1 | address_resolved_exact |
| 0x008BB030 | loops | 80 | 2 | rejected_after_two_source_passes |
| 0x006844BC | directcalls | 26 | 1 | address_resolved_exact |
| 0x005655A0 | directcalls | 71 | 1 | address_resolved_exact |
| 0x0068526C | directcalls | 43 | 1 | address_resolved_exact |
| 0x005B4170 | directcalls | 13 | 1 | address_resolved_exact |
| 0x0045A8A4 | hard | 38 | 0 | blocked |
| 0x0051641C | hard | 366 | 0 | blocked |
| 0x0046DD54 | hard | 37 | 0 | blocked |
| 0x00403F98 | hard | 31 | 0 | blocked |
| 0x007AD5D8 | boundary_or_large | 518 | 0 | blocked |
| 0x00615FB0 | boundary_or_large | 255 | 0 | blocked |
| 0x00559B8C | boundary_or_large | 164 | 0 | blocked |
| 0x00739D3C | boundary_or_large | 739 | 0 | blocked |

В report.json для каждой функции: семантическое чтение, причины blocker/mismatch, оба source passes, точные accepted proof и bindings, evidence, тайминги. Static semantic understanding не равно проверке поведения. Hard cases включают CDQ/IDIV, x87, indirect events/VMT, REP и FS SEH; checker не расширялся.

Воспроизводимость: run.py делает select/collect/prepare/evaluate; candidates.py генерирует написанные вручную Pascal proposals, pass2.py — второй ограниченный проход. Существующую frozen selection не перезаписывать; для повторного эксперимента нужны новые output/scratch directories. compile/ содержит фактические PAS/DPR/MAP/DLL/log/report и неуспешные compile logs. Scratch: decomp/.local/sol-calibration-20261016. Usage-before/after/settled sanitized: accountId не сохраняется.

Окончательный замер: weekly 4% → 4% → 4%, UTC 2026-10-15T23:09:37Z → 2026-10-15 23:20:00 UTC. Полный интервал 623.0 s, settling 11.0 s. Показанный integer delta = 0 п.п.; это НЕ доказательство нулевого реального расхода и не даёт точной цены полного восстановления. Предварительная пара со временем 47 s сохранена отдельно и заменена финальной парой с ограниченной задержкой. Финальный аудит: все 24 решения, bytes match и immutable pins подтверждены. Короткая заметка о различии function coverage Ghidra сохранена также в TEMP (ghidra-rpc-issues-sol-calibration-20261016.md).

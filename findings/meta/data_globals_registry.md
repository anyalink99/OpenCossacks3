# DAT_xxxxxxxx — registry + roadmap

Reverse-engineering глобалов в `cossacks.exe`. В отличие от функций (где
mass-naming через `NameKnownAnonymous.py` работает), глобалы — это
per-symbol работа: смотришь как используется → понимаешь смысл →
именуешь.

## Источник истины

`derived/data_globals.json` (~280 KB, генерируется `ExportGlobalRefs.py`
из Ghidra). Структура:

```json
{
  "total_data_symbols": 7397,
  "top_500": [
    {
      "addr": "0090512c",
      "name": "DAT_0090512c",
      "n_refs": 484,
      "sample_xrefs": [
        {"from": "00703c77", "in": "FUN_00703c74"},
        ...
      ],
      "block": "BSS"
    },
    ...
  ]
}
```

Отсортирован по `n_refs`. Сэмплирует первые 5 xref'ов для контекста.

## Уже опознанные глобалы

Документированы в [`global_state.md`](global_state.md) §4:

| Адрес | Имя | Что |
|---|---|---|
| `DAT_00905134` | DMScriptRoot singleton | Корень всех цепочек, lazy-init |
| `DAT_008f2008` | System.RandSeed (Delphi RTL) | 32-bit LCG seed |
| `DAT_009048d4` | RandomKey64 low half | DWS-controlled seed |
| `DAT_009048d8` | RandomKey64 high half | sign-extended on SetRandomKey |
| `DAT_008fd04d` | IsMultiThread flag | Delphi RTL, set by BeginThread |
| `DAT_00902e70` | Behaviour class registry | Used by BehaviourClassByName |
| `DAT_00902ef8` | Cadencer-related list | Used in TCadencer.Progress |

## Кандидаты на следующее именование (top-30 by refs)

| Refs | Address | Block | Hint (по sample-xref'ам) |
|---:|---|---|---|
| 484 | `DAT_0090512c` | BSS | Близко к DMScriptRoot singleton (`0x00905134`); может быть другой singleton, или вспомогательная runtime-переменная того же модуля |
| 435 | `DAT_008fd668` | BSS | RTL-зона: refs из RTL-функций (`0x00407dxx`, `0x00424xxx`); likely current-exception / current-thread-context |
| 300 | `DAT_008f4a98` | DATA | Refs из player/army-кода; likely const table или class-vtable |
| 278 | `PTR_DAT_008fc308` | DATA | Pointer-to-class или vtable |
| 246 | `DAT_008fa508` | DATA | Refs из стрейч/group-логики |
| 238 | `PTR_DAT_008fc414` | DATA | Class-ptr |
| 234 | `DAT_008f632c` | DATA | const table |
| 209 | `DAT_00900034` | BSS | runtime state |
| 179 | `DAT_00900038` | BSS | runtime state (рядом с предыдущим — пара полей одной структуры) |
| 168-165 | `DAT_008f4a74`, `DAT_008f4b04` | DATA | const tables, area player/army |
| 158-130 | `PTR_DAT_008fbd00/c6bc/ca5c/c87c/c834` | DATA | class refs / vtables |
| … | ещё ~470 entries в `derived/data_globals.json` | | |

**Workflow per-symbol:**

1. Открыть `data_globals.json`, выбрать кандидата.
2. Декомпилировать 2-3 функции из `sample_xrefs` через `run_decompile.bat`.
3. Посмотреть как DAT используется:
   - **Read-only multiple places** → const table (типа localization map).
   - **Write at init + read later** → runtime singleton or cache.
   - **Read as function ptr и call** → callback / class vtable ref.
   - **Compared to specific values** → state flag.
4. Назвать в `NameKnownAnonymous.py` (тот же скрипт работает с DAT_xxx — `setName` универсален).
5. `apply_all.bat` → `data_globals.json` обновится.

## Когда это важно делать

Не «чтобы был порядок», а **когда конкретная тема упирается в DAT-globals**.
Например:
- Раскопка системы исключений — `DAT_008fd668` (если это и правда
  exception-context) станет ключевой.
- Раскопка save-load — нужно понять глобалы где хранится current-game
  state.

Для текущего gameplay-анализа эти 7 опознанных + cascade'ом через
`DMScriptRoot` пакет уже достаточно. Дальнейшее именование globals — по
необходимости.

# AV 0x53D33E + 0x53D37A — text-layout helper, два read-site через nil/wild param_1

> ⚠ **WORKAROUND REVERTED 2026-05-20.** Suppression была патчила EAX→g_zero_buf,
> но реальный nil-reg оказался **EBX** (или EDI — обе нулевые в крах-дампе),
> а не EAX. После patch'а EAX engine re-deref'ит nil EBX → AV снова → infinite
> loop → 800k+ suppressions / сессию → CPU starvation → crashes.
> 0x53D33E/0x53D37A удалены из `g_known_avs[]`. Пока правильный reg не
> подтверждён через Ghidra asm-просмотр, suppression не работает.
> Раздражает modal-dialog при попадании AV, зато не валит игру.

**Module**: cossacks.exe
**Instruction** (предположительно): чтение `[reg + offset]` где reg = wild value
**Effective address**: 0x44C10000 (наблюдалось)
**Triggered by**: GUI text rendering на ранних тиках mode 0→2
**Frequency**: occasional

## Контекст

0x53D33E лежит внутри **FUN_0053D314** (helper для FUN_0053D3B8 —
большой text-layout процедуры, body=1267). По декомпилу:

```c
void FUN_0053d314(int param_1, undefined4 param_2,
                  undefined4 param_3, int param_4) {
    // 1. Считает '\r' в строке *(param_4 + -4)
    int line_count = 1;
    int len = _System_LStrLen(*(int *)(param_4 + -4));
    for (i = 0; i < len; i++)
        if (str[i] == '\r') line_count++;

    // 2. Если поле +0x2c структуры не 0 и не 2:
    if (*(char *)(param_4 + 0x2c) && *(char *)(param_4 + 0x2c) != 2) {
        // — Читает param_1+0x48 и param_1+0x38 ←─ ВЕРОЯТНО ТУТ AV
        long long ll = (long long)(*(int *)(param_1 + 0x48)
                                  + *(int *)(param_1 + 0x38))
                       * (long long)line_count;
        _System_RoundFloatToInt(...);
    }
}
```

`param_1` (EAX в Delphi register-call) — структура контекста text-layout
(шрифт + line-height). Видимо при ранней инициализации передаётся
uninit/stale value (наблюдалось 0x44C0FFB8 → +0x48 = 0x44C10000).

## Diagnosis

Тот же init-race класс что AV 0x53C340 (font char-width на nil-font).
Здесь param_1 — context-struct который ещё не привязан к допустимой
памяти на первом frame отрисовки текста. После 1-2 кадров engine
заполняет context корректно и AV исчезает.

## Workaround в c3patch

`g_known_avs[]` entries:
- `{0x0053D33E, REG_EAX, ...}` — первый read site param_1+0x48 (или +0x38)
- `{0x0053D37A, REG_EAX, ...}` — второй read site внутри той же функции

VEH подменяет EAX на `g_zero_buf`. Чтения возвращают 0,
выражение становится `0 * line_count = 0`, _System_RoundFloatToInt
получает 0. Func returns. Layout сбивается на 1 кадр, дальше норм.

NB: Два разных адреса = две разные инструкции чтения через тот же
nil/wild param_1. После suppression первой инструкции, исполнение
доходит до второй и она крашит на новой попытке (или это другой вызов
функции с новым nil-param_1). Обе должны быть в списке.

## Уверенность

Средняя. Допущения:
- Delphi register-call (param_1 = EAX): высокая вероятность для Delphi.
- AV именно на `[param_1 + 0x48]`: один из двух reads param_1; offset
  0x48 даёт effective 0x44C0FFB8 + 0x48 = 0x44C10000.

Если REG_EAX patch не помогает (AV повторяется) — попробовать REG_ECX
(param_3) или просмотр асма.

## Reproducibility

Occasional на старте матча с visual-плагинами.

# AV 0x53D33E + 0x53D37A — text-layout helper, two read sites via nil/wild `param_1`

> ⚠ **WORKAROUND REVERTED 2026-05-20.** Suppression previously patched `EAX -> g_zero_buf`, but the actual nil register turned out to be **EBX** (or `EDI` — both zero in the crash dump), not `EAX`. After patching `EAX`, the engine re-dereferences nil `EBX` -> AV again -> infinite loop -> 800k+ suppressions/session -> CPU starvation -> crashes. `0x53D33E`/`0x53D37A` were removed from `g_known_avs[]`. Until the exact register is confirmed via Ghidra disassembly, suppression is disabled. A modal dialog on AV is annoying, but it does not bring down the game.

**Module**: `cossacks.exe`
**Instruction** (suspected): reading `[reg + offset]` where `reg` holds a wild value
**Effective address**: `0x44C10000` (observed)
**Triggered by**: GUI text rendering on early ticks of `mode 0 -> 2`
**Frequency**: occasional

## Context

`0x53D33E` lies inside **`FUN_0053D314`** (helper for `FUN_0053D3B8` — large text-layout procedure, body=1267). Decompilation:

```c
void FUN_0053d314(int param_1, undefined4 param_2,
                  undefined4 param_3, int param_4) {
    // 1. Count '\r' in string *(param_4 + -4)
    int line_count = 1;
    int len = _System_LStrLen(*(int *)(param_4 + -4));
    for (i = 0; i < len; i++)
        if (str[i] == '\r') line_count++;

    // 2. If struct field +0x2c is neither 0 nor 2:
    if (*(char *)(param_4 + 0x2c) && *(char *)(param_4 + 0x2c) != 2) {
        // Reads param_1+0x48 and param_1+0x38 ← LIKELY AV HERE
        long long ll = (long long)(*(int *)(param_1 + 0x48)
                                  + *(int *)(param_1 + 0x38))
                       * (long long)line_count;
        _System_RoundFloatToInt(...);
    }
}
```

`param_1` (`EAX` in Delphi register convention) is a text-layout context structure (font + line height). Apparently during early initialization an uninitialized/stale value is passed (observed `0x44C0FFB8 -> +0x48 = 0x44C10000`).

## Diagnosis

Same init-race class as AV `0x53C340` (font char-width on nil font). Here `param_1` is a context struct not yet bound to valid memory on the first text rendering frame. After 1–2 frames the engine populates the context properly and the AV stops occurring.

## Workaround in `c3patch`

`g_known_avs[]` entries:
- `{0x0053D33E, REG_EAX, ...}` — first read site `param_1+0x48` (or `+0x38`)
- `{0x0053D37A, REG_EAX, ...}` — second read site inside the same function

VEH substitutes `EAX` with `g_zero_buf`. Reads return `0`, the expression becomes `0 * line_count = 0`, `_System_RoundFloatToInt` receives `0`, and the function returns. Layout glitches for 1 frame, then recovers.

NB: Two distinct addresses = two read instructions through the same nil/wild `param_1`. After suppressing the first instruction, execution reaches the second and crashes again (or hits on another call with nil `param_1`). Both must be listed.

## Confidence

Medium. Assumptions:
- Delphi register convention (`param_1 = EAX`): high probability for Delphi.
- AV specifically at `[param_1 + 0x48]`: one of the two reads from `param_1`; offset `0x48` yields effective address `0x44C0FFB8 + 0x48 = 0x44C10000`.

If patching `REG_EAX` does not help (AV repeats), try `REG_ECX` (`param_3`) or inspect the raw assembly.

## Reproducibility

Occasional at match start with visual plugins enabled.

# AV 0x53C340 — font char-width lookup на nil-font handle

**Module**: cossacks.exe
**Instruction**: `mov reg, [eax + 0x44]` (count) → param_1 = nil
**Bad operand**: EAX = nil → read [0x44]
**Triggered by**: GUI text rendering до того как font atlas resolved
**Frequency**: occasional (transient, рано после mode 0→2)

## Disassembly (логика из Ghidra)

```c
// FUN_0053c340(param_1, param_2)  body=18
undefined4 FUN_0053c340(int param_1, int param_2) {
    if (param_2 < *(int *)(param_1 + 0x44)) {        // ← CRASH if param_1 = 0
        return *(undefined4 *)(*(int *)(param_1 + 0x40) + param_2 * 0x24);
    }
    return 0;
}
```

`param_1` — TFont handle (struct с array-pointer at +0x40 и count at +0x44,
stride 0x24 байт на char-entry). Callers:
`FUN_0053c368`, `FUN_0053c558`, `FUN_0053c8e0`, `FUN_0053cbac`,
`FUN_0053d3b8`, `GetGUIFontCharWidth`.

## Diagnosis

`GetGUIFontCharWidth` берёт font handle и char-code, возвращает ширину
символа в font atlas. Если handle nil — глифы ещё не загружены /
font name не resolved.

Когда возникает у нас: один из наших визуал-плагинов (resource_chunks /
unit_groups / hp_bars) вызывает `DebugTextWrite(..., 'sans14', ...)`
на самом первом тике после `mode 0 → 2`, когда font 'sans14' ещё не
зарегистрирован в GUI font cache. Внутренний lookup font-by-name
возвращает nil, передаётся в FUN_0053c340 → AV.

Тот же класс что AV 4A585D (frustum-cull на nil-camera state раннего
тика) — race init vs наш poll.

## Workaround в c3patch

`g_known_avs[]` entry `{0x0053C340, REG_EAX, ...}` — VEH подменяет EAX
на `g_zero_buf` (256 байт нулей). Тогда `[EAX+0x44]` = 0 (count), условие
`param_2 < 0` → false, функция возвращает 0. Caller получает «zero-width
glyph» и продолжает работу. Внутри render-pass это даёт пустую/малую
ширину для одного символа за один frame; через ~1 кадр font догрузится
и всё нормализуется.

## Альтернативный fix (TODO)

В плагинах гейтить первый eval на готовность шрифта:
```pascal
var fnt: Integer = GetGUIFontIndexByName('sans14');
if fnt > 0 then DebugTextWrite(...);
```

Сейчас плагины не проверяют — eval идёт в безусловном цикле. VEH
покрывает race window.

## Root cause (не найден)

Какая структура font-cache, где она инициализируется, когда регистрируется
'sans14' relative to mode-transition — не разобрано. Workaround достаточен
для не-крашит-игру поведения.

## Reproducibility

Occasional: на старте матча со включёнными visual-плагинами.

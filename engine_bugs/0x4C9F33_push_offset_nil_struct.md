# AV 0x4C9F33 — `push [eax+0x1c]` где eax = nil

**Module**: cossacks.exe
**Instruction**: `push dword ptr [eax + 0x1c]`
**Bad operand**: EAX = nil (or 0), loaded from `[ebx+0x50]` ранее
**Triggered by**: render/UI subsystem, unclear which path
**Frequency**: occasional

## Disassembly

```asm
0x004c9f15  xor    edx, edx
0x004c9f17  mov    eax, ebx
0x004c9f19  mov    ebx, dword ptr [eax]
0x004c9f1b  call   dword ptr [ebx + 0x7c]    ; vtable call
0x004c9f1e  mov    eax, esi
0x004c9f20  pop    esi
0x004c9f21  pop    ebx
0x004c9f22  ret
0x004c9f23  nop
0x004c9f24  push   ebx                       ; function entry
0x004c9f25  add    esp, -0x10
0x004c9f28  mov    ebx, eax
0x004c9f2a  test   byte ptr [ebx + 0x54], 1  ; check some flag
0x004c9f2e  je     0x4c9f98                  ; skip if 0
0x004c9f30  mov    eax, dword ptr [ebx + 0x50]  ; ← load pointer that's nil
0x004c9f33  push   dword ptr [eax + 0x1c]    ; ← CRASH: read [nil+0x1c]
0x004c9f36  lea    edx, [esp + 4]
0x004c9f3a  mov    eax, ebx
```

## Diagnosis

Функция предполагает что `(this->[0x50])` указывает на валидный объект,
у которого должно быть поле по offset 0x1c. Но `(this->[0x50])` = nil,
хотя флаг `(this->[0x54] & 1)` true (что обычно подразумевает
«поле инициализировано»).

Race-condition вероятно: flag = true, но pointer ещё не присвоен.

## Workaround в c3patch

`g_known_avs[]` entry `{0x004C9F33, REG_EAX, ...}` — VEH подменяет EAX
на адрес `g_zero_buf`. Pushes 4 bytes из нашего буфера (0). Дальше
функция работает с zero-data — `lea edx, [esp+4]` и `mov eax, ebx`
продолжают нормально. Worst case: некая операция dosen't do anything
meaningful (zero input).

## Root cause (не найден)

Требует тропить какая структура у которой `[0x54]&1=true` но `[0x50]=nil`.
Без runtime debugger'а — нет.

## Reproducibility

Occasional. Не consistent при entering match.

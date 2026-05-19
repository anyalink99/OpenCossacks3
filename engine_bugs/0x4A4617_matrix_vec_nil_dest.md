# AV 0x4A4617 — matrix×vec пишет в nil destination

**Module**: cossacks.exe
**Instruction**: `fstp dword ptr [ecx]` (ecx = output Vec3 dest)
**Bad operand**: ECX = nil → AV writing to address 0
**Triggered by**: render path, matrix-vector multiplication где dest
pointer не инициализирован
**Frequency**: common, особенно при entering match / camera changes

## Disassembly

```asm
0x004a45fb  fld    dword ptr [eax]
0x004a45fd  fmul   dword ptr [edx]
0x004a45ff  fld    dword ptr [eax + 4]
0x004a4602  fmul   dword ptr [edx + 0x10]
0x004a4605  faddp  st(1)
0x004a4607  fld    dword ptr [eax + 8]
0x004a460a  fmul   dword ptr [edx + 0x20]
0x004a460d  faddp  st(1)
0x004a460f  fld    dword ptr [eax + 0xc]
0x004a4612  fmul   dword ptr [edx + 0x30]
0x004a4615  faddp  st(1)
0x004a4617  fstp   dword ptr [ecx]    ; ← CRASH: store float to [ecx]
0x004a4619  wait
0x004a461a  fld    dword ptr [eax]
0x004a461c  fmul   dword ptr [edx + 4]
```

## Diagnosis

Классический pattern «vec*matrix transform → store result»:
- `[eax + N]` — компоненты vector (nx, ny, nz, w)
- `[edx + N*0x10]` — строки матрицы 4×4
- `[ecx + N]` — destination vector

Функция вычисляет одну компоненту результата (dot product одной row
матрицы с входным vector) и сохраняет в `[ecx]`. Если ECX=nil → AV.

Это либо `Vector_TransformByMatrix` либо `Matrix_MultiplyVec`. Без
конкретного root-cause: некий caller передал nil как output buffer.

## Workaround в c3patch

`g_known_avs[]` entry `{0x004A4617, REG_ECX, ...}` — VEH подменяет ECX
на адрес `g_zero_buf` (writable). Инструкция перевыполняется, записывает
в наш буфер вместо nil. Результат куда-то записан но не используется
caller'ом (caller сразу AV'нет на чём-то другом, либо результат
проигнорирован).

## Root cause (не найден)

Caller chain нужно тропить. Скорее всего тот же render-pipeline что и
0x4A585D — связано с frustum / projection / camera transforms.

## Reproducibility

Continuous-during-rendering при visual-плагинах активных.

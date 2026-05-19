# AV 0x53DBFA — `fld [eax+0x24]` где eax = nil

**Module**: cossacks.exe
**Instruction**: `fld dword ptr [eax + 0x24]`
**Bad operand**: EAX = nil → read [0x24]
**Triggered by**: render/scene path (нужно тропить)
**Frequency**: rare-occasional

## Disassembly

```asm
0x0053dbfa  fld    dword ptr [eax + 0x24]    ; ← CRASH
0x0053dbfd  fcomp  dword ptr [0x53dc70]      ; compare with literal float
0x0053dc03  fnstsw ax
```

## Diagnosis

Загружает float из field offset 0x24 какой-то структуры, сравнивает с
константой (расположенной по абсолютному адресу 0x53dc70 — это
read-only float literal в .text/.rdata, не bug).

Структура у которой field 0x24 — float — кандидаты: bounding-sphere
(центр + radius), camera state, sound source, animation cycle.

EAX = nil → структура не инициализирована / не получена.

## Workaround в c3patch

`g_known_avs[]` entry `{0x0053DBFA, REG_EAX, ...}` — VEH подменяет EAX
на `g_zero_buf`. fld читает 0.0, fcomp сравнивает с constant, дальнейший
fnstsw устанавливает FPU status word на основе сравнения. Caller
скорее всего ветвится → берёт ветку соответствующую сравнению с 0.

## Root cause (не найден)

## Reproducibility

Rare.

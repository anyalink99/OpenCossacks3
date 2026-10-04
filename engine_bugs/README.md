# engine_bugs/ — каталог известных AV в cossacks.exe

Это отдельный исследовательский каталог ошибок движка, не сборочные исходники.
Восстановление и сборка игры: [decomp/](../decomp/README.md);
общие роли каталогов: [PROJECT_LAYOUT.md](../PROJECT_LAYOUT.md).
Псевдокод в `decompiled/` используется как справочник, не как готовый код.

Каждый known engine-bug = один .md файл здесь. Стандартизирует
knowledge что мы накопили + помогает следующим сессиям быстро
понять «это уже знакомо» при появлении нового AV.

## Стандартная структура файла

Имя файла: `0x<ADDR>_<short_description>.md`, например
`0x4A585D_frustum_cull_nil_point.md`.

Внутри:

```markdown
# AV 0x<ADDR> — <one-line description>

**Module**: cossacks.exe / nvoglv32.dll / etc
**Instruction**: `<asm>` (через capstone, на real bytes)
**Bad register/operand**: что nil → что reads/writes
**Triggered by**: какие плагины / engine paths приводят к нему
**Frequency**: rare / common / continuous-during-X

## Disassembly

```asm
0x<addr-N>  ...
0x<ADDR>    <crashing instruction>  <-- CRASH
0x<addr+N>  ...
```

## Diagnosis

Кратко: какая структура была nil, какой field читался / писался,
почему callsite получил nil pointer.

## Workaround в c3patch

См. `native_mods/host/host.cpp` `g_known_avs[]`. Подменяем регистр
на g_zero_buf (256-byte read-write scratch), retry.

## Root cause (если известен)

Глубокое объяснение почему cossacks-код передаёт nil — обычно
race condition или missing init guard. Пишется когда дойдут руки.

## Reproducibility

Стабильные шаги воспроизведения если есть.
```

## Текущий каталог

| Address | Module | Short |
|---|---|---|
| [0x4A585D](0x4A585D_frustum_cull_nil_point.md) | cossacks.exe | frustum-cull получает nil point |
| [0x4A4617](0x4A4617_matrix_vec_nil_dest.md) | cossacks.exe | matrix×vec пишет в nil dest |
| [0x4C9F33](0x4C9F33_push_offset_nil_struct.md) | cossacks.exe | push [eax+0x1c] eax=nil |
| [0x53DBFA](0x53DBFA_fld_nil_struct.md) | cossacks.exe | fld [eax+0x24] eax=nil |
| nvoglv*+ | nvoglv32.dll | wildcard — driver AVs broadly suppressed by module-name match |
| EIP=0 | (any) | nil-call (vtable method on nil object) |

## Связанные документы

- `findings/systems/frustum_cull_math.md` — деталь чейна 0x4A585D
- `findings/meta/modding_lessons.md` §6.7 — VEH-pattern для подавления
- `native_mods/host/host.cpp` `g_known_avs[]` — runtime implementation

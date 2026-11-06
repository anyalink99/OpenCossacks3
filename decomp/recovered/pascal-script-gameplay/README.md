# Script gameplay API59

This shipped increment contains **2,079 real handler bodies /75,905 indexed
bytes** and **five registration bodies /18,363 indexed +15 outside-index bytes**.
All2,084 entries are installed through the main `recovered/project.json`.
It extends the native-backed script API; the VM/compiler and underlying engine
algorithms remain separate native boundaries. It does not complete scripting.

Public entry names and readable parameter names come from the original script
declarations. Units group objects, groups/GUI, players/calendar, map/network,
world/files, state/behaviours, queries/parsers, audio and editor services.
The exact signature/alias/VA inventory is in
[handlers.json](../../experiments/script-gameplay-59/handlers.json).

The five registrars preserve873 function declarations,36 native variable
bindings,three static type declarations and53 constructed constants. The editor
registrar preserves its original False return. Recovered callbacks refer to
their actual Pascal entries; other callbacks and variable/factory ownership
retain explicit original bindings. Source-only identity cells are sealed,
never copied to the EXE and never counted as recovery.

## ABI and ownership

Entry callbacks use the observed32-bit stdcall stack footprint, including the
hidden AnsiString result pointer. An independent declaration parser checks all
2,079 interfaces and25 by-reference arguments, including grouped `var` names.
The registration receiver uses EAX, declaration EDX, callback/binding ECX and
slots30/34/48. Source dispatch classes have only a4-byte borrowed prefix.
Original full owning object sizes and complete helper prototypes are unknown.

`ScriptViews` and private `PBorrowed...` records expose only proved offsets and
widths. Never allocate, copy, initialize, finalize or free them as owning native
records. Managed fields belong to the original object; caller `var` outputs
belong to the caller. The aborting `NativeABI` carrier bodies, factory shims and
all source VMTs are uninstalled compile-time declarations, not engine models or
recovered implementations. Main-image links retain the original native code.

Native getters that leave Result undefined when an owner is absent preserve
that precondition; the module does not invent default values for them.

## Reproduce and edit

From the repository root, under an active owned claim:

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/script-gameplay-59/verify.py
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/script-gameplay-59/edit_demo.py --cache LOCAL_CACHE
python tools/recovery_fast.py build --cache LOCAL_CACHE
```

The baseline complete EXE must match the pinned reference. The supported edit
witness changes `GetGameObjectPickedByHandle`'s missing-object fallback from
False to True. Exactly two opcode bytes change in the complete EXE; revised
CPU expectations pass. Keep the entry ABI, borrowed layout and native bindings.
Body growth, changing declarations/variable types or taking ownership needs a
new layout/link/behavior proof; this witness establishes the bounded fallback edit.

The owned CPU fixture makes16,306 assertions: scalar/managed fields, virtual
dispatch, caller-owned references,1,173 layout assertions and every registrar
event against an independently decoded original trace. First/last registrar
exceptions exercise cleanup, including the network function's106 temporary
strings. Native helpers and factories are explicit test models. This is fixture
evidence; no original VM, engine frame, network endpoint, renderer or game runs.
All production bodies separately pass complete Pascal/MAP/CFG/relocation proof;
11,036 corrupt inputs are rejected. Native models and helpers earn no credit.

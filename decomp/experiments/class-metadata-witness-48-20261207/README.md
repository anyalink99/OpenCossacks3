# Class metadata from compiled class witnesses, forty-eighth route (META16: carried LIT15 routes 46/47, filler kind, TXProgressBarCollection)

Versioned follow-up of [class-metadata-witness-43-20261207](../class-metadata-witness-43-20261207/README.md), the
latest witness route of this chain installed in main. The route carries LIT15's never-installed routes 46 / 47
(taken over by META16, wave 14), adds the filler kind and one batch, and is installed as one batch. META15W's
routes 44 / 45 are queued separately by PERF15 (route 45) and are not carried here. Chunk prefix
`class_metadata_witness_48a/`, measurement variables `CW48_*`. Generators (`.local/wave13/META16/tools/mk48.sh`):
`mkw48.py` (copy, renames, filler kind, `tests47.py.txt`), `p47m/*.diff` (LIT15's route-47 code changes against route 43, docstring hunks dropped), `mkmsg48.py`,
`mkdecl48a.py`; pins `pins48.py`.

## Carried from the never-installed forty-sixth / forty-seventh routes (LIT15)

* Role `ti.self`: the relocated TypeInfo self cell (TypeInfo - 4) of a witnessed class, bound to its own TypeInfo
  (`witness.typeinfo_self`; native and witness side; the value is bound, never copied).
* Message-slot placeholders (extension of V2) and role `dmt.index@<VA>`: WinMain.TMainForm declares
  `procedure dep_008F0758(var Message: TWMKey); message CN_BASE + WM_SYSKEYUP;` for native DMT entry 7
  (index $BD05); Delphi 7's Controls has no CN_SYSKEYUP, the choice is evidenced by the DMT entry, its sibling entries
  and the handler shape (declarations.json `message_slots`). 15 tests.

## Field evidence kind `filler` (OWNER DECISION 2026-12-07 (a))

Inserted verbatim from CORE14's thirty-sixth route (`.local/wave13/CORE14/tools/rule36_filler*.py.txt`, here
`rule48_filler*.py.txt`): a never-accessed span may be declared as `FUnknown<OFFSET>` Integer / Word / Byte (greedy
simplest choice), comment `no access in any build; type not evidenced; owner decision 2026-12-07`, outside the
InitTable, with no instruction of the class's own methods, unit routines or accessor bodies touching it. Tests
(prefix `48:`) retargeted to TX64_Commands.FCommands (an accessed field of this chain).

## Batch a (META16)

* **XProgressBarCollection.TXProgressBarCollection** (TCollection $18 -> $1C): +$18 is set only by the constructor
  (0x5DCAAC clears it); Destroy and Assign do not touch it. Declared `FTag: Integer` (owner decision 2026-12-07 (b),
  Q-META15W-1). Amendment: TXResource.FProgressBarCollection takes the declared class (was B2).

## Naturalness-audit list (owner decisions 2026-12-07 (a)/(b))

* (b) FTag: TXProgressBarCollection.FTag (+$18).
* (a) fillers: none in this route.
* Carried: TMainForm dep_008F0758 message constant (CN_BASE + WM_SYSKEYUP, evidenced by the DMT entry).

## Selection (guarded inventory v7 C:/Temp/w14-ANON14-inv/inv-main-ctt78): 6 rows, 22 B

| class (declared by) | role | VA | bytes |
| --- | --- | --- | --- |
| XProgressBarCollection.TXProgressBarCollection (this route) | instance_size | 0x5DC8E0 | 4 |
| XVideoPlayer.TXBaseVideoPlayer (ninth route) | ti.self | 0x8D1860 | 4 |
| XVideoPlayer.TXVideoPlayer (ninth route) | ti.self | 0x8D1A7C | 4 |
| XVideoPlayer.TXVideoPlayList (ninth route) | ti.self | 0x8D1BA4 | 4 |
| WinMain.TMainForm (sixth route) | dmt.index@008F0758 | 0x8EE341 | 2 |
| WinMain.TMainForm (sixth route) | ti.self | 0x8EE37C | 4 |

Shared claims: 8e67a243 (0x5DC8E0, META16) and eb6bbdba (the five LIT15 rows; LIT15 retired). Tests 181/181.

## Not taken (META16 survey, `.local/wave13/META16/claims.md`)

The remaining non-CORE14 classes have accessed fields whose type or role is not evidenced by their own methods
(constructor-argument stores, several constructor-only fields per class, fields read only through other registers in
unit routines). The filler gate counts any `[reg+disp]` in the class's unit routines, so fillers rarely apply in large
units. TXEditManager and the TXBrush*/TXEvent* tkRecord tails (114 B, LIT15's survey) need the full $2F0 layout.

## Commands

    C3_CLASS_WITNESS_STORAGE=C:\Temp\short python decomp/experiments/class-metadata-witness-48-20261207/discover.py --inventory INVENTORY_DIR [--check]
    python decomp/experiments/class-metadata-witness-48-20261207/tests.py
    python tools/recovery.py run --claim CLAIM --batch decomp/experiments/class-metadata-witness-48-20261207/recovery-targets.json -- python decomp/experiments/class-metadata-witness-48-20261207/verify.py --install

Full EXE checkpoint, source-edit and runtime stages are pending.

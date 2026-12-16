# SynEdit LoadNewStyle on Delphi 7.1 with Deterministic Compiler Memory

This package installs `TSynHighlighterAttributes.LoadFromBorlandRegistry.LoadNewStyle` (0x8A1C88..0x8A20A2,
1,050 bytes across the full exception graph: three fixed-index fragments 924 + 22 + 53 = 999 bytes, two
gaps of 7 and 27 bytes between them, and 17 bytes past the index — the outer `finally` stub at 0x8A2091 and epilogue)
from unmodified `SynEditHighlighter.pas` of SynEdit 2.0.3. Only this body is credited.

## Why a Separate Harness and Profile

DCC32 chooses the `try..except` exit form on `Exit` based on an uninitialized byte in the string-function call
node (`.local/wave11/SYNVAR/rules.md`). In the original `SynLocaleProbe.dpr` harness, that byte is random: on
modern Windows, compiler arena addresses depend on randomized memory layout. Owner decision
Q-SYNORD4-1 = A (December 4, 2026):

- profile `delphi71-xpvm` ([compiler](../../recovered/tools/Delphi71-xpvm/README.md)): official DCC32 7.1
  (the game's RTL version) with a shim that places DCC32 memory deterministically; compiler logic is unchanged;
- separate harness [SynLoadNewStyleProbe.dpr](../../recovered/pascal-synedit79/SynLoadNewStyleProbe.dpr): the same
  exports as `SynLocaleProbe.dpr`, with `uses` listing four units from the same closure first (`SynEditStrConst`,
  `SyncObjs`, `ToolWin`, `SynTextDrawer`) and `SynEditHighlighter` before `SysUtils`. No new code is linked.

The existing Delphi 7.0 SynEdit layer and its harness are unchanged. The `uses` order was found by wave 13 search
(SYNORD4) and explained by measurement: the native form is emitted when the low byte of the top of the second
temporary block equals 0x88/0xC4/0xC8/0xFC; unit ordering sets this byte via the pools of units compiled before
`SynEditHighlighter`.

## Proof

`verify.py` rebuilds the compiler (`tools/delphi71_xpvm.py`) and checks it against the pinned tree, then
runs a fresh compilation of the harness, parses the MAP, checks source-line ownership, the full exception graph,
address bindings against frozen `delphi-early-finally-unwind-20261121` evidence (evidence core plus
`@TryFinallyExit` ABI), the `Pal16` table (`pal16.py`), and exact replay into the fixed slot. The independent
owner is the installed direct call from `LoadFromBorlandRegistry` (0x8A21A4).

The graph profile is the new versioned `d7-except-pop-leave-v1`
([d7_except_pop_leave.py](../../toolchain/c3/d7_except_pop_leave.py), tests `test_d7_except_pop_leave`).
All seven `Exit` statements in `LoadNewStyle` call `@TryFinallyExit` twice and tear down the `try..except` frame; six do
this using `xor eax,eax; pop edx; pop ecx; pop ecx; mov fs:[eax],edx`, while `Exit` #7 (0x8A1F22) uses
`pop dword ptr fs:[0]; add esp,8`. Early `finally` branches are handled only by the accepted
`d7-except-compiler-tail-v4`, and no prior profile accepted the second form (`unrecognized_segment_access`).
The new profile pins the v4 traversal and binding texts by SHA and adds exactly one additional frame-teardown
form: exact 10 bytes and a direct forward `jmp`, matching the `xor` form; everything else is unmodified v4 code.
Profile replay is registered in the installer head (`d7_case_record_copy_install._RULES_WAVE`) and in
`tools/d7_lifter/installed_profiles.py`. Rule decision: QUESTIONS (Q-SYNPROF-1).

`check_installation.py decomp/game/cossacks.exe` runs the canonical installer head
(`d7_case_record_copy_install`) on this layer alone: the slot is poisoned with `int3`, the installer compiles the layer
with `delphi71-xpvm` in an isolated directory, and restores the original bytes.

```powershell
python decomp/experiments/synedit-load-new-style-xpvm-20261204/verify.py
python decomp/experiments/synedit-load-new-style-xpvm-20261204/check_installation.py decomp/game/cossacks.exe
```

## Editing and Limitations

Editing `LoadNewStyle` is possible in `upstream/SynEditHighlighter.pas`; doing so requires a new paired proof, and the
exit form may change if any unit compiled before `SynEditHighlighter` is modified. Source-edit and runtime behavior
checks were not performed (pending). Alignment padding and string literals after the body (0x8A20A2..0x8A21A4)
and `LoadFromBorlandRegistry` itself are not included in this package.

## Clean Checkout Verification (Publication Route 17)

The frozen `inputs-sha256.json` was recorded in a Windows working tree where three map files
`fast-script-98ad/98af/98ag/native-idr-evidence.map` had CRLF line endings; in Git they are stored with LF and without a
`.gitattributes` entry, so `verify.py` fails on a fresh checkout (validator detached worktree) solely due to
line endings. The fresh verifier in the ledger is `verify_checkpoint.py` (modeled on `zlib-104/verify_checkpoint.py`):
it requires each map to match either the exact committed LF bytes (SHA-256 pinned) or their CRLF form and the
frozen pin to equal the SHA-256 of that CRLF form, runs unmodified `verify.py` in-process on the CRLF form, and
then restores the original bytes identically. No check in `verify.py` is altered.

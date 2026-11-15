# Official Delphi7 SysUtils source increment106

26 complete Pascal bodies /1,243 indexed bytes from the unmodified official
SysUtils.pas. The original Borland copyright header and file bytes are preserved.
Provenance and selected original source lines are in the experiment directory.

The installed API covers allocation/string helpers, identifier/integer/date
parsing, calendar arithmetic, OS wrappers, exception classification and selected
thread-counter/synchronizer methods. Original names and signatures remain in
SysUtils.pas; only functions listed in project.json are installed. The retained
library probe keeps the source reachable through original class references.

Native System allocation, strings, exception/runtime helpers, class metadata,
Windows imports, existing handles and owning instances remain explicit native
boundaries. Recompiling this unit does not install a new unit initializer or VMT.
Zero-credit dependency proofs do not replace their original implementations.
Do not infer standalone ownership or thread-safety tests from exact code proof.

Build/recheck from repository root under the active claim:
`python tools/recovery.py run --claim CLAIM -- python decomp/experiments/fast-sysutils-106/verify.py`.
The main mixed builder compiles this Pascal layer and replays fixed-address
links. Same-layout edits can use that path; no source-edit/full-image behavior
fixture was run for this increment. Broader edits need a fresh strict body/link
proof before installation. Native lifetime, locale, exception and synchronization
runtime scenarios remain untested. Full-image comparison is owned by aggregation.

ASM bodies and ambiguous overloads were deliberately excluded from source credit.
Next scope: additional original RTL routines with independently resolved globals
and complete exception-tail ownership; current unresolved functions remain native.

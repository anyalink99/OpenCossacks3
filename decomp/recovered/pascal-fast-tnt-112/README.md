# Tnt Unicode 2.3.0 source increment112

93 complete original Pascal bodies /4034 indexed bytes plus81
canonical finally bytes. Original .pas/.inc files and notices are preserved from
the pinned public mirror commit in upstream.json; UPSTREAM-License.rtf and
UPSTREAM-Readme.txt retain the distribution terms. This is a third-party mirror,
not a newly authenticated original vendor archive.

The original units expose wide-string collection/search/sort helpers, Unicode
control adapters and keyboard/menu helpers. Delphi interfaces describe parameters
and ownership; native component instances, handles, VMTs and reference-counted
strings retain their existing ownership. Compiled class views are borrowed; no
new native object allocator, global storage or initializer is installed here.

Accepted bodies are installed by the mixed-build layer. Native RTL/Win32 calls,
metadata, resource strings and remaining Tnt methods remain explicit boundaries.
ASM ReturnAddr, ambiguous bodies and unresolved globals do not earn credit.
This is an unfinished UI/string subsystem, not an independent Unicode library.

Reproduce under a current claim:
`python tools/recovery.py run --claim CLAIM -- python decomp/experiments/fast-tnt-112/verify.py`.
The ordinary recovered mixed build recompiles this source layer and replays the
pinned exact links into the full EXE. Fresh proof verifies complete Pascal/MAP,
CFG bounds, named ABI, address replay and native ownership. No GUI/runtime or
source-edit scenario was exercised; full EXE comparison is aggregated by the
parent. Broader behavior edits need newly proved links and owned UI fixtures.
Next work should bind the remaining initialization/global interfaces before
lifting larger text conversion, rendering and component methods.

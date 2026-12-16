# Script API Declaration Strings

The main build now installs 4,837 strings passed by twenty registrars to `RegisterFunction`. Text is drawn from real calls in already-accepted Pascal modules. For each declaration, the proof binds the source method and call index, MAP symbol, callback, string pointer, Delphi header, and physical interval. The table is in `proof.json`. Registrar and callback code receive no duplicate credit.

Verification runs via `verify.py` in a configured checkout. It recompiles three DLLs, compares all 20 full registrar bodies, binds all 4,837 operands to source strings, and assembles all 16 affected blocks with standard NASM. In the control copy, every old declaration is overwritten beforehand; all blocks match their native EXE intervals. A trial rename of a declaration alters exactly one byte in its slot; exceeding slot size is rejected.

To edit, modify the string in the cited Pascal registrar, run `storage.py --write`, and repack the manifest. When changing APIs, update affected contracts and proofs before acceptance. This workflow supports same-size edits in the original encoding. The next behavioral check is executing an edited declaration through the script engine. Game launch and full checkpoint for this HEAD remain pending.

The physical gain of 388,260 bytes comprises 344,727 bytes of declarations and 43,533 bytes of headers and terminators. Alignment padding and native handler implementations remain outside this gain.

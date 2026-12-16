# Resource, Parameter, and OpenGL Names from Pascal

Across 11 previously accepted modules, 1,288 strings were placed in the EXE via saved fragments. Now 23 standard NASM blocks assemble these objects from Delphi-compiled literals. Physical gain: 31,053 bytes. The `plan.json` table selects addresses, operands, and sizes; text comes from real Pascal. `proof.json` records the source file, MAP symbol, and operand address for each object through its owner.

`verify.py` recompiles all eleven DLLs, compares full function bodies, verifies the address in each operand, and checks length, text, and terminator. Then all old string regions are replaced with `A5` in a test copy and all 23 blocks are built in full. Every byte and SHA-256 hash is compared for each block. The function ledger preserves its previous result; the global physical inventory counts the new intervals exactly once.

Configuration edits are made in the Pascal modules listed in the report. Changing a literal requires updating affected source pins, owner proof, and derived ASM. Growing a string requires different placement. Application-level literal modification, OpenGL driver behavior, and the full EXE for this revision remain unverified.

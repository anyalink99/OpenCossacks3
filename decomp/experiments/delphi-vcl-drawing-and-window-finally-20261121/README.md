# VCL Drawing, Window Messages, and Delphi finally Completion

Ten bodies cover bitmap drawing, control sizing, splitter logic, toolbar buttons, repainting and VCL window messages, `SynEdit` IME handling, and Indy thread state. Inside Delphi `finally` blocks, transfers of the saved handler and return address after normal cleanup are verified, including cases where the return jumps over several instructions. The proof requires a full CFG and uses unchanged relocations and replay. IME handler ownership is confirmed by complete paired dynamic-message tables.

`python decomp/experiments/delphi-vcl-drawing-and-window-finally-20261121/verify.py` reproduces 2,856 bytes from editable sources across three harnesses. Edit verification through the full EXE and in-game execution remain open stages.

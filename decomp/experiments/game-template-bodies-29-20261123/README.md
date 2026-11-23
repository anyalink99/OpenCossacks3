# Destructor calls, round 29

23 game and OSW routines (1,457 bytes, all indexed). `mov dl, 1; mov eax, X; mov ecx, [eax];
call dword ptr [ecx - 4]` is `X.Destroy`: the destructor sits in the VMT slot just below the first
virtual method, and the outermost flag is 1. The lifters (branch-aware `gen_br.py` and the
try/finally `generator.py`) now recognize it; `TObject` declares `Destroy`, so every class view
can call it. The other changes since [round 28](../game-template-bodies-28-20261123/README.md)
are typing fixes in `gen_meth.py`.

Every body is compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-29-20261123/verify.py

Source edits and runtime behavior are pending.

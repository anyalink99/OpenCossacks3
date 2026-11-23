# Register temporaries, try/finally slots and typed results, round 20

26 game and OSW routines (1,588 bytes, all indexed):

- 9 routines with forward branches where one loaded value is used several times from a scratch
  register (`eax`, `ecx`, `edx`). Delphi 7 does not reuse memory loads by itself, so the source
  had a local variable: `T := F4; if (T <> nil) and (T.F4 <> nil) then ...`. The lifter
  (`temps_impl.py`, spliced into `gen_br.py`) introduces it at the load, or in place of the
  call statement for a reused call result.
- 6 routines with string locals finalized by an implicit try/finally (`generator.py`, the
  round 18 lifter). New: locals written by the body (`mov [ebp-N], reg`), byte-sized locals,
  string slots zeroed by `xor ecx, ecx; push ecx ...` or by the `mov ecx, K; push 0 ...;
  dec ecx; jne` loop, `Self` kept in a stack slot, results returned from a stack slot, and a
  value saved with `push reg ... pop reg2` across a nested call.
- 11 branch routines that compile after typing fixes in the emitter: a local takes the class
  view of the value it holds, a call whose result is used as an object returns that class,
  arithmetic arguments are `Integer`, and stub functions returning a class return `nil`.

Every body is compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-20-20261123/verify.py

Source edits and runtime behavior are pending.

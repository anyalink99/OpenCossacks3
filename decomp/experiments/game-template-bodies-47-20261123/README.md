# Template round 47: with statements

66 bodies (7,131 bytes), found on 2026-11-24 and compiled fresh and proved by this round's
`build.py`, round 46's unchanged apart from names.

Where the native code saves one register more than the compiled lift and copies an object into it
before reading its members (`mov edi, esi ; mov eax, [edi + 1Ch]`), the source read those members
through a `with` statement on a typecast: `if Source is TX then with TX(Source) do begin ... end`.
The typecast is an expression, which the compiler evaluates into a register of its own; `with A do`
on the variable itself uses the variable's register and does not reproduce the code.
`tools/d7_lifter/permute.py --mode with` wraps runs of statements reading one variable's members in
`with <its type>(V) do begin ... end`, with Self's own fields written `Self.F..` inside the block.
Six further bodies come from the current lifter (typing of locals passed as arguments, Boolean
results stored into Boolean fields).

    python decomp/experiments/game-template-bodies-47-20261123/verify.py

Source edits and runtime behavior are pending.

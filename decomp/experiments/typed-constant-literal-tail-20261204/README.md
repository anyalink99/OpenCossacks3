# Zero tail after a unit's typed-constant literal block (owner question Q-EXECD-4)

Companion of [typed-constant-literal-fill-20261204](../typed-constant-literal-fill-20261204/README.md) (Q-EXECD-2,
code fill before the block). Delphi 7 emits the AnsiString literals of a unit's typed constants (owned by
[editor-typed-ansistrings-20261128](../editor-typed-ansistrings-20261128/README.md) as `Table_<cell>[k].*`) as one
block in CODE before the unit's procedures. After the block's last literal object the bytes up to the next procedure
are ZERO, not the code fill that `alignment_fill_install.py` prescribes before a procedure; literal-pool-zero-fill
does not apply because no preceding body reads these literals.

[witness.py](witness.py) compiles the Q-EXECD-2 16-unit fixture with the pinned DCC32 (unchanged fixture, extra
check): in every unit the block's second literal is followed by zero bytes up to `Get<k>` (MAP public) on the next
four-byte boundary; tails of 0, 1, 2 and 3 bytes all occur (code-fill and inside-block results of Q-EXECD-2 are
re-checked).

[rule.py](rule.py) (no native byte read) checks each declared gap from the manifest (1-3 bytes, four-byte aligned
end, an installed procedure starts at the end, no installed routine covers the gap) and emits zero bytes through the
SHA-pinned editor-type-declarations emitter (chunk prefix `typed_constant_literal_tail_31/`). [kinds.py](kinds.py):
preceding = `Table_<cell>[k].terminator` of editor-typed-ansistrings closing a native AnsiString object at the gap
start; following = the installed procedure. `verify.py --inventory` checks both against a physical inventory.
[tests.py](tests.py): 14 tests.

Base: main 082211925 (guarded inventory v6 5,605,743). `discover.py INV`: `{"gaps": 21, "bytes": 46,
"native_mismatch": 0}` (one more gap, 0x8CE1C1, waits for its unowned successor). Disjoint from LPZF-6 (preceding
literal read by the body before) and from typed-constant-literal-fill (block start). Install after
typed-constant-literal-fill. Full-EXE checkpoint, source-edit and runtime stages are pending (a fill carries no
behaviour).

# Compiled WideString literals and init tables, second batch: the two WordDelimiters variables

Numbered copy of [compiled-wide-literal-pools-20261203](../compiled-wide-literal-pools-20261203/README.md) (owner
decision Q-EXECB-4: DATA7 Q2 extended to WideString typed constants and initialized variables; chunk prefix
`compiled_wide_literal_pools_2_31/`). discover.py, physical.py and verify.py are that batch's with the prefix and
texts changed; [derive.py](derive.py) reads the new declaring layer.

Declaring layer: the source revision
[game-template-bodies-WideDelimiters-20261205](../game-template-bodies-WideDelimiters-20261205/README.md) (install
it first), units OSWSpaceText and GB00847E88 (IDR `_Unit354`), each declaring
`WordDelimiters: WideString = ' .,'#9':;<>?/\|+-*~`''"{}[]()!@#$%^&'` (0x8F613C, 0x8FA7EC). derive.py runs the
revision's builder (fresh compile and full proof of its seven rows) and takes from that compile:

| Piece | Native | Bytes | Derivation |
| --- | --- | ---: | --- |
| OSWSpaceText literal | 0x53F394 | 72 | length dword, 32 UTF-16 characters, NUL word, fill; the compiled record lies at the native distance (72) before the installed TOSWSpaceText.sub_0053F3DC |
| OSWSpaceText table | 0x5413B0 | 12 | count 1, variable, literal; compiled and native table end at the installed finalization; the variable is the finalization's pinned @WStrClr operand, the literal the native record's address |
| GB00847E88 literal | 0x847E40 | 72 | as above, before the installed sub_00847E88 |
| GB00847E88 fill + table | 0x848566 | 14 | the compiled code fill `8B C0` after the installed finalization, then the table; the initialization follows directly in both images |

The table operand of each installed initialization is bound by d7-initwidestrings-v1 (count, variable binding and
literal bytes compared). Values come from the compile only; native bytes are compared (discover.py, verify.py).
Emission through the SHA-pinned editor-type-declarations emitter as compiled-literal-pools-4.

Left for later batches: the code fill `8B C0` 0x5413AE (2 B, after round 80's 0x541310, which this compile does not
contain), the zero fill 0x847E3E (2 B, after round 107's literal pool) and the DATA cell 0x8FA7EC (4 B, nil at load,
an initialized-globals route over the same revision). Pending: source-edit and runtime stages; full-EXE checkpoint
(integrator).

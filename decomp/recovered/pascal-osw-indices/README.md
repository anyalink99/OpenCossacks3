# OSW tokenization and bracket/comma index extraction

This increment installs three complete Pascal bodies in recovered/project.json:
TokenCount 0089AFC0 (248 bytes), TokenAt 0089B0B8 (297) and SplitIndex 0089B208
(738). The total is 1,283 full bytes: 1,234 indexed and 49 independently owned
finally cleanup bytes. Full original/compiler code, MAP/CFG/relocation evidence,
native cleanup ownership and dynamic-array metadata are archived in the
[experiment](../../experiments/object-graph-07/README.md).

## API and string ownership

TokenCount(Text,Delimiter,Quote) counts byte-oriented tokens; TokenAt returns a
managed AnsiString for a zero-based index, or empty for a missing/negative index.
Both borrow Text, stop at its first NUL and skip leading bytes 01..20 hexadecimal.
Unquoted words stop at whitespace or Delimiter. Whitespace separates tokens even
when it differs from Delimiter. Consecutive delimiters produce empty tokens.
A delimiter immediately before NUL adds a final empty token; a delimiter followed
by spaces before NUL does not. These are preserved native rules, not CSV parsing.

SplitIndex(Text,Base,Extra) returns the first signed Integer index and overwrites
the two managed outputs. Pass distinct output variables which do not alias Text.
It uses '[' as the first delimiter and '"' as the quote byte. It removes every
']' from the extracted pieces, trims them, flattens comma-separated integers and
uses StrToIntDef(...,0). Invalid or overflowing numbers therefore become zero.
Its temporary dynamic array owns signed 32-bit Integer elements and is finalized
before returning and by the compiler cleanup path. No output rollback is added
if allocation or a retained helper raises.

| Input | Return | Base | Extra |
| --- | ---: | --- | --- |
| foo | 0 | foo | foo |
| foo[2] | 2 | foo | foo |
| foo[2][3] | 2 | foo | foo[3] |
| foo[2,3,4] | 2 | foo | foo[3,4] |
| foo[2,3][4,5] | 2 | foo | foo[3,4,5] |
| foo[bad,2] | 0 | foo | foo[2] |
| foo [ 2, 03 ] | 2 | foo | foo[0,3,0] |

Without a recognized index sequence, Base and Extra receive the original Text.
With one index, Extra is just Base. With multiple indices it is Base followed by
the canonical remaining list in one pair of brackets. Internal spaces are token
separators, which explains the last row. This does not implement a general nested
expression language or add validation for arbitrary malformed/hostile input.

## Native boundaries and verified scope

ReadQuotedToken at 0040C38C remains native. Its complete original 274-byte body
and closed CFG are archived. The pinned Delphi 7 AnsiExtractQuotedStr has a
different 253-byte body and is explicitly NOT an identity of that function.
QuotedHook exists only for owned compiler fixtures, where it invokes the D7
model. No callback, model, VMT, initialization or new RTTI is installed in the
full EXE or counted as recovered source. The fixtures' quoted examples do not
prove native locale/DBCS/escaped/malformed quote semantics.

The other 15 used RTL callees have complete named MAP-span ABI comparisons.
The native dynamic-array descriptor and compiler descriptor are independently
checked for dynamic-array kind, name/unit, four-byte element size, unmanaged
element marker, variant type and signed Integer ordinal kind/range. The original
descriptor is retained; compiler metadata is not installed. NextChar reuses the
already accepted native 0089AF7C body and receives no second source credit.

IndicesChecks executes 166 owned checks: delimiter/whitespace/NUL cases, quoted
model examples, comma/multiple-bracket extraction, canonical remaining strings,
Integer bounds/defaults and integration with the preceding source extended node
lookup. That lookup's IndexHook is wired to the actual new SplitIndex source;
there is no simplified bracket-parser callback. List storage still uses the
preceding compiler fixture model. Thirty negative cases reject damaged bodies,
bindings, finally ownership and dynamic-array metadata. No game process runs.

IsIndexedName 008953E8, outer parser lookup 00899F88 and outer binary writer
00899E8C still differ from compiler attempts and remain native/uncredited.
The writer's return value is not established. OSW/save/load is not complete.

## Reproduce and edit

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-07/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-07/edit_demo.py --project .local/e7-new
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-03/validate_short.py --claim CLAIM_UUID --storage C:/cossacks-deep/w
```

Use a fresh short owned project name. The unedited entire EXE is byte-identical
to the pinned baseline. The edit demo changes only TokenCount's whitespace
cutoff from 32 to 33 in an owned source copy, so '!' becomes a separator for
that operation. It rebuilds the full EXE, checks exactly four operand bytes
change in that body and executes 166 checks with the revised count expectation.
This is a fixed-layout/body-extent source-edit demonstration, not a proposed
change to game behavior. Native quote semantics and engine save/load are not
validated by it. Logs, binaries, attempts and the timing journal stay ignored.

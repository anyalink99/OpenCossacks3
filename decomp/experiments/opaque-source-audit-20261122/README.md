# Which Build Bytes Still Depend on opaque.bin

November 22, 2026. In the baseline mixed build, 2,012,565 bytes depended on the template. After installing 3,436 intervals, 1,968,240 bytes remained. The physical inventory confirmed a gain of 44,325 data bytes. The overall metric stands at 2,112,356 of 5,768,048 EXE bytes (36.621678599%). There are no new function bodies in this batch.

| Source | Physical entries | Bytes | How the address is verified |
| --- | ---: | ---: | --- |
| Class, unit, and published property names | 2,361 | 25,507 | VMT and RTTI back-reference, type record, declaring unit, TPropInfo sequence, and Pascal declaration |
| External function and DLL names | 660 | 9,443 | `external` declaration with DLL and export name, import descriptor, and PE name pointer |
| Pascal string constants | 412 | 8,071 | Fresh Delphi 7 build, consumer MAP, full body hash, operand offset, and value match with header and terminator |
| CRC32 and two UTF-8 decoding tables | 3 | 1,304 | Pascal types and values, width and scale of indexed reads. For CRC, two consumers and 256 polynomial values are also verified |

Imports account for 637 physical function names and 23 DLL names. Some entries repeat the same import. Delphi 7 independently built 593 distinct named imports and reproduced 714 distinct short strings. The CRC32 table's standard contents and usage by two game functions are verified. Whether either function originated from Indy is not established.

## How to Reproduce Verification

From the repository root, in a prepared environment under your shared claim:

```powershell
python tools/recovery_opaque_audit.py --challenge --workers 2 --output .local/opaque-audit
python decomp/experiments/opaque-source-audit-20261122/verify.py
python decomp/experiments/native-index-audit-20261116/physical/inventory.py --output .local/opaque-physical
```

The audit verifies the SHA of the reference binary and template and maps NASM directive file ranges according to producer priority in the mixed build. With `--challenge`, it inverts every template byte, builds all blocks, and checks the observed effect byte-for-byte. It accounts for Pascal installation and the standard SetDown path. EPSILON2 has a separate build path. The scanner writes a list of half-open file ranges, source-path matches, operand-bound candidates, and a JSON summary.

The search covers 2,992 tracked source, descriptor, and resource files. It searches for literals, recognizable typed Pascal arrays, whole resource files, Windows RES entries matching type, name, and language, named imports, and Delphi RTTI. Arbitrary computed values, compound string expressions, and all serialization formats are not covered by these rules. The template-dependency map covers the entire file regardless of content recognition.

In the verification build, all 44,325 installed bytes are simultaneously inverted in a separate copy of the template; the remaining positions come from the reference binary. Standard `decomp.py mixed build` rebuilt the 45 affected blocks and reproduced the full EXE. Changing a single character while preserving length broke the checksum. In the regular build, string fields are drawn from typed descriptions in the manifest, while imports and numeric tables are emitted by NASM. `verify.py` re-derives this set from Pascal and checks the installed representations. Editing the source declarations requires updating the corresponding generation and proof. A full canonical checkpoint of all layers and an in-game launch were not run for this local batch.

## Uncovered Remainder

After installation, matches remained on 101,255 unique bytes. These include 3,023 complete AnsiString records (52,743 bytes), 518 array matches (4,112 bytes after deduplicating overlaps within the class), and 28 entries from compiled `.res` files (8,374 bytes). Categories overlap—for example, C-string text may lie inside an AnsiString record. Under partial coverage, a match ceases to be a whole record, so the reduction in the candidate union may differ from the source gain.

In `RegExpr.pas`, strings with complete records of length 178 and 97 bytes were found; their consumer and pointer remain to be established. For `cColorDepthToColorBits`, multiple addresses and array variants of differing lengths were found. Contents of `SynEdit.res` and `BUTTONS.RES` require an editable resource source. For another 1,866,985 bytes, current rules found no matches.

[Before installation](before.json) · [After installation](after.json) · [Summary and examples with file offsets](result.json) · [Bindings for all installed intervals](proof.json)

`compare.py BEFORE AFTER` compares two snapshot directories, checking the exact set of disappeared physical bytes against the accepted intervals. Both snapshots must pass inversion verification.

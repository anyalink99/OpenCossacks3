# Inventory of Static AnsiStrings in CODE

The "Data · string candidates" category on the semantic map corresponds to
records inside the PE `CODE` section. A Delphi 7 string points to the first byte
of its payload, preceded by reference count `-1` and byte length, and followed
by a null terminator. Header size follows from
[`System.StrRec`](../../reference/delphi7/Source/Rtl/Sys/System.pas).

`audit_ansi_strings.py` validates headers, lengths, and terminators within the
file-backed part of `CODE`. It splits adjacent records merged in a single CSV
row and searches for references to their payloads. A reference counts when
decoding from the start of a known code interval yields `mov` or `push` with a
32-bit immediate operand whose exact slot carries a `HIGHLOW` relocation. The
script also checks targets of such operands in unknown `CODE` regions with no
assigned owner yet; a new record must fit wholly within one map row.

| Result at `ec95ea6aeca6` | Records | Bytes | Referenced operands |
| --- | ---: | ---: | ---: |
| Map candidates with instruction reference | 8,956 | 286,500 | 9,379 |
| Map candidates with verified structure | 1,334 | 28,163 | 0 |
| New records in unknown `CODE` regions | 44 | 440 | 52 |

## Reproduction

From the checkout root with materialized `project.json` and pinned EXE.
Use Python with Capstone 5.0.7 and `pefile` from the recovery environment:

```powershell
$map = 'decomp/experiments/semantic-coverage-map'
$out = '.local/ansi-string-inventory'
python "$map/build.py" "$out/base"
& ./.local/recovery-venv/Scripts/python.exe "$map/audit_ansi_strings.py" "$out/base/ranges.csv" "$out/inventory.json"
```

The JSON records image and input-map SHA-256, half-open record boundaries,
file offsets, and confirmed operand addresses; string contents are omitted.
Pass a new output filename when rerunning.

This inventory covers only the selected map categories and reference form.
Engine API declaration strings, RTTI records, `WideString`, and `PChar` fall
outside this pass. Decoding from known boundaries confirms operand form, while
runtime reachability and string purpose require analyzing the consumer. Mixed-build
storage remains binary, so source coverage gain is zero. Installing data from
Pascal requires a proven owner per record and post-compile verification of
addresses, lengths, and references.

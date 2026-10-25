# UTF-16 pointer utilities

Two complete source bodies / 130 unique indexed bytes are installed from
`WideText.pas`: FindWideSubstring (`0053E360`, 87 bytes) and CopyWideLimited
(`0053E3B8`, 43). The independent IDR map locates them in WSDLIntf; the exported
names describe proven behavior, not a claim about original source identifiers.

FindWideSubstring takes the needle first and the text second. Nil or empty
inputs return nil; a match returns a borrowed pointer inside the text buffer.
The caller retains that buffer's lifetime. Matching is case-sensitive in UTF-16
code units, with no normalization or surrogate-pair interpretation.

CopyWideLimited takes source, destination and an unsigned maximum count of
UTF-16 code units. It returns the original destination and always appends a zero
unit. The destination must have maximum-count + 1 writable units. A zero count
does not read source, but still writes the destination terminator. Source must
otherwise be readable; destination must be valid. No allocation, ownership
transfer, general overlap guarantee or new argument checks are introduced.

Fresh MAP/CFG/native proofs and 33,850 actual Delphi fixture checks cover 1,000
deterministic random cases, independent search reference, prefix copy, sentinel
protection, nil/empty search and UTF-16 surrogate code units. No dependencies are
mocked, and no native game process is started.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/coverage-data-20261025/verify_text.py
```

# DownMessage Table in the Mixed Build

Standard `decomp.py mixed build` installs the eight bytes of
`ComCtrls.DownMessage` from the same DLL used to verify
`TToolButton.SetDown`. The MAP locates the table in the `DATA` section, and the
instruction at native VA `0x0045A629` confirms access to it. Installing the
table requires no separate Delphi invocation. The canonical build producer uses
the same installer and includes its files in the image cache key.

| Control | Result |
| --- | --- |
| Original bytes, eight zeros, then `DE AD BE EF 76 54 32 10` at offset 5,188,592 | All three test images matched byte-for-byte with `03 04 00 00 02 04 00 00` in the table. Each substituted input file preserved its written bytes. |
| Swapping `TB_PRESSBUTTON` and `TB_CHECKBUTTON` in Pascal | Build with allowed changes altered only bytes 5,188,592 and 5,188,596. Across all variants, all 94 bytes of the setter matched the frozen proof. |
| Mutating an adjacent template byte, overlapping the slot with ASM, editing Pascal without permission | Each case failed before writing the output image. |
| Compiler via authenticated cache | First run compiled the DLL, rerun hit cache. Corrupting the saved MAP forced recompilation. All three outputs matched the test image. |

Overlap checking spans all ASM intervals and Pascal layers of the active
manifest. The build experiment uses only the accepted `SetDown` layer and zero
ASM jobs. The test-image reference is assembled from the original template and
pinned setter body; its SHA-256 differs from the game EXE. Full checkpoint and
in-game behavior with a modified table remain to be tested. Additional source
byte credit is zero. [Per-case results](results.json)
· [False/True value checks](../setdown-annotations-20261120/README.md).

## Reproducing Verification

From the root of a configured checkout under an active service claim:

```powershell
$core = (Get-Content .local/recovery-config.json -Raw | ConvertFrom-Json).core_python
& ./.local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim CLAIM_UUID -- $core decomp/experiments/setdown-mixed-data-20261120/verify.py
```

The script creates a temporary project and isolated cache in `.local`, verifies
every byte of every output, and writes `results.json`. Cache verification uses
the same Python interpreter as the canonical build.

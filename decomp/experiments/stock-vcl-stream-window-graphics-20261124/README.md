# Stream reads, graphics registration and window exception handling

The [cases](cases.json) install four procedures from the original Delphi 7 Classes, Graphics and Controls units. The [verifier](verify.py) builds the fast-rtl-123 and official-vcl-130 carriers, checks MAP source ownership and proves the entire native graph for each method.

| Procedure | Native VA | Bytes | Contract |
| --- | --- | ---: | --- |
| TStreamAdapter.Read | 0042EF4C | 103 | Implements the COM read ABI, reports a byte count and maps stream errors to HRESULT |
| TFileFormatsList.Add | 0043472C | 147 | Allocates a file-format record and transfers it to the registration list |
| TBitmap.SaveToClipboardFormat | 00438BFC | 157 | Supplies clipboard handles with exception cleanup using the named GDI import |
| TWinControl.MainWndProc | 0048FAE0 | 119 | Dispatches a window message, releases cached contexts and routes exceptions to the application |

TFileFormat has a 16-byte record descriptor with two managed AnsiString fields at offsets 4 and 8. The verifier identifies its unique self-referencing descriptor by its name and parses both field types. DeleteObject resolves through a unique GDI32 import in each image. Forms.Application resolves through the named MAP variable, its unique indirect cell and the [accepted allocation and initializer proof](../action-routing-20261118/proof.json). These dependencies retain their existing owners.

The four intervals cover 526 unique bytes, including 105 outside the historical code index. To exercise an edit, change the corresponding method in the installed unit and use the [project build guide](../../recovered/README.md). Suitable cases include short COM reads, registering a bitmap format, clipboard handle cleanup and exceptions during window dispatch. Source-edit and in-game validation are pending.

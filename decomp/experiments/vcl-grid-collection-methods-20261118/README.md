# Delphi grid editing and sparse collections

Twelve editable Grids methods contribute 751 unique source bytes,
including 556 outside the historical index. The layer covers refreshing
the in-place editor, cell selection and drawing, row deletion and string
and object access through the sparse list.

The [contract](contract.json) records the VMT slots and dependent symbols.
The [proof](proof.json) checks the class widths, temporary string
lifetime, complete control flow, relocation and exact replay. The grid
keeps ownership of its cell containers. Object pointers follow the
existing VCL collection contract. The framework still supplies windowing,
storage allocation and surrounding editor state.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-grid-collection-methods-20261118/verify.py
```

The [VCL carrier](../../recovered/pascal-vcl-142/VCLProbe142.dpr) builds the
pinned Grids source. The verifier archives source, DLL, MAP, compiler log
and proof in `.local/vcl-grid-collection-methods`. For an intentional edit,
isolate the source and layer, refresh its proof and build the full EXE
through [CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned fixture can
exercise empty sparse cells, editing and row removal. Source-edit, fixture
and engine runtime checks are pending.

# OSW3DS mesh import

The recovered EXE installs three complete Pascal bodies from `C3Import3DS`:

| Body | Native VA | Full bytes | Indexed bytes |
| --- | --- | ---: | ---: |
| `TOSW3DSVectorFile.Capabilities` | `0054EFD8` | 6 | 6 |
| Captured `DuplicateVertex` | `0054F230` | 228 | 228 |
| `TOSW3DSVectorFile.LoadFromStream` | `0054F314` | 1,810 | 1,764 |

The stream importer consumes the reader's mesh packets, skips hidden meshes or
packets with fewer than three vertices, copies positions and optional UVs,
duplicates vertices for flat/different smoothing groups, normalizes accumulated
normals and emits default or material-specific face groups. Only the lowest set
bit of a nonzero smoothing mask selects its stored vertex mapping. Face indices
are remapped in the input packet. The original small-set capability is read only.

`C3ImportNative` declares the actual 20-byte data-file view, the 96-byte mesh and
36-byte face-group factory views, a 40-byte normalizer view, and a borrowed
200-byte owner prefix. The reader
inherits the managed resource-name field at offset8. Capabilities and stream load
retain native virtual slots0x10/0x20; the owner getter uses0xBC and normalization
uses0x4C. The native VMTs, descriptors and factories remain installed. These
declarations confer no right to allocate, copy or free native owners from the
borrowed prefix. Use the engine's existing creation/lifetime path. Source
constructors and owner implementations are explicit fixture models, not new
engine factories.

The captured helper shares the importer's real EBP frame: Self-4, smoothing
indices-8, marker-12, mesh-16, vertex count-20 and stream-24. Its callers push the
parent frame; the importer also has a managed temporary at-140 and two nested
ordinary finally frames. Complete native and compiler bodies prove this ABI.
Moving the helper or changing the captured layout needs fresh evidence.

Material helper `0054EFE4` remains native because its typed-except envelope is not
accepted by the existing checker. `GetOrAllocateMaterial` in the carrier is an
explicit captured callback model and is never installed or credited. Four
historical ASM bit/index services likewise remain native; their Pascal fixture
models earn no credit. Other retained boundaries include3DS packet extraction,
memory services, mesh/group construction and vector/list services. Their original
native spans and data slots are pinned by the proof.

From a configured, synced task checkout with a claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/3ds-import-49/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/3ds-import-49/edit_demo.py
```

The supported edit demonstration changes the actual comparison against
`mnoDefault` to `mnoInvert`, rebuilds the complete EXE and verifies reversed normals
with133,945 revised CPU assertions. This same-shape edit preserves all call,
frame and address contracts. Structural/size changes need separate linking proof.

The fixtures execute the real importer and its captured helper with modeled
native services: flat faces, every smoothing bit, mixed/no groups, UV duplication,
material face subsets, normal orientation, skipped objects, short headers and
callback exceptions. Their six-byte owned3DS stream supplies a real reader header;
the mesh packet is an explicit extraction model. This is not natural asset or
texture-loading validation, nor a complete decoder-to-renderer integration test.
Allocation failure, malformed arrays/indices, degenerate geometry, 16-bit overflow
and native object lifetime remain unverified. The original importer is
nontransactional: errors can leave partial output and some failure paths can leave
temporary buffers allocated. No cleanup or input policy is changed here.

Further work: the typed-except material/texture helper, actual packet extraction
and an owned natural-asset import/rendering test. This increment does not complete
all3DS import. [Full evidence and scope](../../experiments/3ds-import-49/README.md).

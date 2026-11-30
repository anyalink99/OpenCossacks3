# DATA initial values from a fresh compile of the installed reader layers (owner decision 2026-11-30)

Installed Pascal layers already declare many typed constants and initialized variables of the stock VCL/RTL
and game units (`AlignStyles`, `OpTypeMap`, `clrGray20`, `Vertices` ...). Their initial values
still come from the native image, because the layers only own the code that reads them. This family takes those
values from **a fresh DCC32 compile of the installed layer that reads the object**, never from the native image.

* **Pairing** ([plan.py](plan.py)): an installed body's pinned link_proof patch binds a compiled DATA address
  to a native one. The compiled address must be the start of a public symbol of the initialized `.data` segment
  in the layer's detailed MAP. Every layer is compiled with its own settings and profile by the accepted carrier
  compiler (`tools/recovery_carriers.py`), as in compiled-typeinfo-tails-20261130, whose plan/describe modules
  this family reuses (pinned).
* **Extent** ([data.py](data.py)): from the symbol to the next public DATA symbol or module boundary of the MAP.
  The extent therefore includes the compiler's alignment fill after the object.
* **Values**: every byte is the compiled byte. A relocated dword of the compiled object is a pointer. It
  becomes the native address that a pinned patch of the same layer binds to the same compiled address, or the
  native object plus the compiled distance when it points into the object itself. Other pointers are refused.
* **Selection** ([discover.py](discover.py)): an object keeps the layer whose compile reproduces most of its
  unowned bytes. A plain byte run is cut to its unowned sub-runs, and a pointer cell is taken whole. Every field
  must equal the native bytes. Fields lie in the file-backed DATA section, outside every manifest chunk row and
  Pascal body, outside the DATA bytes the mixed build produces through its own routes (`physical.route_producers`:
  EPSILON2 from `source-data.json` and `ComCtrls.DownMessage` from the vcl-setdown layer through
  `fixed-map-bindings-127/setdown_data.py`), and outside the excluded reservations.

The fields are installed as new fixed-address NASM chunk rows `compiled_data_values_30/<va>.asm`, one per run
of adjacent fields ([physical.py](physical.py) generates them from selection.json and placements.json alone).

## What this batch owns (scratch base 948c63512, inventory `C:/Temp/d6/inv1`)

| Field | Count | Bytes |
| --- | ---: | ---: |
| plain byte runs | 58 | 1,273 |
| pointer cells | 3 | 12 |
| **total** | **61** | **1,285** |

60 objects from 27 installed layers.

Examples: Variants `OpTypeMap`/`CmpTypeMap`, Graphics `DefPenData`/`DefBrushData`, Controls/ComCtrls alignment
and style tables (`AlignStyles`, `TickStyles`, `ButtonStates`, `CursorMap`), JPEG defaults,
GLScene colors (`clrBlack`, `clrGray20/80`), a template's `Vertices`/`Polygons` tables (game-template-bodies-277)
and RegExpr `META`. Twelve bytes are pointers: `TextConversionFormat` points to `RTFConversionFormat` through a
patch, and two cells point to installed bodies through `entry` bindings.

## Revision 2026-12-01: DownMessage left to the SetDown route

The first install (commit ae26ae6f2, 1,386 B, 72 fields) also selected `ComCtrls.DownMessage` (8 B at 008F39F0).
The whole-EXE build of publication route 13 refused it: the build already writes those bytes from the vcl-setdown
layer, and `setdown_data.load_template` refuses any chunk row over them ("DownMessage overlaps a generated
interval"). The physical inventory listed the 8 bytes as unowned, so discovery took them. Discovery, verify.py and
the inventory adapter now exclude every build-route producer (the same rule as initialized-globals-20261130's
`census.route_producers`). The row `008f39bc.asm` shrinks from 60 to 52 bytes in place. The batch now owns
**1,378 B in 71 fields**: 1,366 B of plain byte runs and 12 B of pointer cells, from 70 objects in 30 layers.
discover.py was not rerun for this revision because no inventory of the pre-install view exists on the current
base. The selection is the first one minus this field. verify.py proves it with a fresh compile of all 30 layers.

## Checks (verify.py)

1. Pins: this family's inputs, compiled-typeinfo-tails-20261130's plan.py and describe.py, the carrier compilers,
   DCC32, every library DCU and NASM.
2. Fresh compile witness. Every layer of layers.json must be installed with identical settings. Each is compiled
   afresh, with its MAP, and the objects are paired and modelled again. Every pairing and placement must be
   reproduced. Each selected field must be part of the fresh model of the same layer: the same pointer model,
   or the same bytes inside a plain byte run.
3. Ownership: every row lies in file-backed DATA, outside every chunk row and every installed Pascal body.
4. Native values; NASM assembles each generated chunk, and the image with every selected byte inverted and the
   assembled chunks written back equals the native image.
5. `--install` writes the chunks, appends the manifest rows, packs the manifest and writes proof.json. The
   adapter's owners must then account for every field.

## Not covered

* **5,420 B of the 6,705 unowned DATA bytes.** Most have no installed reader layer that declares them, or
  are read only through `dep_<VA>` views: a template layer's `var dep_X` is BSS in the compiled image, so it has
  no initial value. The rest are pointer cells whose target has no binding in the reader's layer: code
  addresses without an installed body, or class/VMT and string addresses. Five objects
  (`ThreadStrs`, `jpeg_std_error`, `RTFConversionFormat`, `TextConversionFormat`, a cell at 008F4C5C) keep
  such cells.
* **Extent includes the compiler fill** after an object, up to the next MAP symbol. Several rows are only that
  fill (`8bc0`, `8d4000`, `90`) behind an object that another family already owns. The fill bytes come from the
  same compile.
* **Edit path pending.** A changed declaration changes the compiled value; verify.py then refuses until
  discover.py regenerates the selection. No source edit or runtime test was run.

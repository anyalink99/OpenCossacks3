# Asset resource proof 88

Complete Pascal bodies compiled by the pinned D7 profile38. `build.py` reuses
unchanged script-object-api65/base58 address-link and bitset/finally checkers.
`api.json` is an explicit native address inventory; MAP bounds compiled bodies,
independent indexed chunks and canonical finally ownership bound native bodies.
Every byte, instruction boundary, branch, stack/register choice, SEH edge and
address dependency must reproduce. There is no comparison normalization.

`verify.py` proves complete bodies and negative controls, source ABI/layouts,
foreign owner exclusion, immutable enum-string payloads, native import-cell
relocations/targets, class-name/extent/prefix and retained-data widths. The16-byte mapping vector
initializer and its imported cell are verified as complete typed data; no
code-checker rule is changed. Native
tables/VMTs are retained, not installed from source or counted as code. Corrupt
opcodes, truncated bodies, moved fields/callees, MAP cutoffs, enum names/addresses,
import cells, class names/extents/prefixes and table payloads must be rejected.
No previous checker or frozen report is edited.

`edit_demo.py` freshly builds complete baseline and edited EXEs, then runs
`fixture.py`, `geometry_fixture.py` and `pfx_fixture.py`. DXT checks all65,536
RGB565 inputs plus1,536 decoder cases per image. Geometry uses actual native
triangle/box/ray code. Particle fixtures execute native lookup/enum methods on
an owned graph. Model counts are zero; temporary particle **data** bindings are
explicit and restored. No entry point, installed game, rendering or native
allocation/factory behavior is claimed. Full scope and ownership caveats are
in the [module guide](../../recovered/pascal-assets-88/README.md).

Reproduce from the repository root:

```powershell
python decomp/experiments/asset-resources-88/verify.py
python decomp/experiments/asset-resources-88/edit_demo.py
```

`proof.json`, `inputs-sha256.json` and `edit-demo.json` are frozen evidence;
verification reproduces them. Build products, DLL/MAP/DCU, compiler logs, probes,
timing journals and rejected drafts stay outside Git. The ordinary guarded
validation route uses checkpoint87 and still executes both new verifiers,
the current full EXE and current ledger. Do not recertify historical work for
this appended source layer.

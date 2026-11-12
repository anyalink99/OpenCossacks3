# GUI scrollbar scalar position recovery

Two complete bodies: normalized getter `005A8C14` (90 bytes) and clamping setter
`005A8C70` (166 bytes), 256 indexed/full bytes and no outside-index code. Native
index ownership and independent complete MAP/CFG bounds feed the unchanged strict
body checker and replay linker. No calls, indirect dispatch, models or stubs are
installed. The setter's two four-byte literal reads retain the read-only Single
zero at `005A8D18`; its value/access widths and compiled dependency are checked.

`verify.py` recompiles the real module, checks ownership, source layouts, complete
instructions and address operands, negative mutations and 864 independently
generated scalar cases. Python generates bit-exact expected results; Delphi runs
the real source. `edit_demo.py` rebuilds baseline/edited full EXEs and executes
their unpatched entries on owned buffers. The demonstration swaps the dimension
selected by the orientation flag in both methods. The canonical source preserves
the original orientation policy. No GUI events, native lifetime or rendering is
claimed. See the recovered module guide for API, editing and native boundaries.

Under the current owned shared claim:

```powershell
python decomp/experiments/gui-scroll-position/verify.py
python decomp/experiments/gui-scroll-position/edit_demo.py --cache .local/sc
```

Compiler products, MAPs, intermediate probes and logs remain in ignored owned
storage. The frozen JSON records contain full bodies, CFGs, patches and hashes;
the verifier recompiles the probes from a clean checkout.

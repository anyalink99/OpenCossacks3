# Archive stream-loading wrapper increment

Nineteen complete Pascal methods implement one template: check file existence,
open a stream, call the retained owner-specific loader, commit the managed filename,
and release the stream in `finally`. The accepted source analogue is
`C3FileArchive.TLensArchive.SetFileName` at `0059EA68`; it earns no duplicate credit.
The new methods own 2,007 bytes, of which 1,874 belong to the fixed index and 133
are complete finally epilogues outside it. This small family is the entire proved
transfer group, not a claim that one template covers the remaining large candidates.

The address-qualified borrowed views intentionally leave native class names
unresolved. Exact filename offsets and direct loader targets are in `api.json`.
The views do not authorize native object allocation, destruction, managed copying
or source VMT replacement. Only the listed full `SetFileName` methods are installed;
compilation facades and VMTs have zero source credit and are never installed.
See the [source API](../../recovered/pascal-archive-loaders-70/README.md).

`build.py` freshly compiles source, resolves real MAP symbols and view extents,
bounds complete reachable CFG/SEH bodies and calls the unchanged strict linker.
`verify.py` checks ownership against the index, manifest and accepted ledger,
replays all relocation proofs, rejects changed fields/calls/opcodes/MAP bounds/
SEH registration/handlers and optimized Python, and executes all source methods.
Source fixtures cover missing files, successful loading, open/load exceptions,
long managed filenames, cleanup, commit order and borrowed-buffer guards.

`edit_demo.py` changes the first wrapper's Pascal open mode `$20` to `$21`, builds
complete baseline and edited EXEs and invokes all nineteen complete mapped bodies
from both owned images. Existence, opening, class-specific loading, assignment and
freeing use 23 explicit boundary entry models. The mapped test checks absent and
success paths, cleanup, commit order, unchanged installed bodies, stack/FS and four
nonvolatile registers. It does not execute native exception unwinding, filesystem,
decoders, native owning object lifetime, PE entry or the game. Source exception
fixtures are a separate claim. Only the frozen successful report records results.

Run the commands below through `tools/recovery.py run --claim <current-claim> --`:

```text
python decomp/experiments/archive-loaders-70/verify.py
python decomp/experiments/archive-loaders-70/edit_demo.py --cache <owned-certified-cache>
```

Environment profiles, cache receipts, logs, launchers and generated binaries stay
in ignored local storage. Historical checkers and frozen evidence remain unchanged.

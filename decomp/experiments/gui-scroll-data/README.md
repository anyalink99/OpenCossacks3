# Scrollbar source-data follow-up

This maintenance experiment removes one four-byte original-data dependency from
the accepted scalar scrollbar methods. It adds zero functions and zero indexed
bytes. Historical code, checkers, proofs, verifier assignments and installed
project metadata are preserved.

Under a current shared claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/gui-scroll-data/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/gui-scroll-data/runtime_preflight.py --assets OWN_GAME_ASSET_DIRECTORY
```

`verify.py` freshly checks all inventoried inputs, compiles the actual typed
`Single` constant, discards three poison patterns in both old scalar slots,
rejects six invalid inputs and rebuilds two complete EXEs. The baseline must be
byte exact. Inverting the two accepted orientation tests must change only the
existing two branch bytes. The unchanged independent scalar fixture executes
864 cases /2,592 calls in each unpatched mapped image, checking output bits,
borrowed-buffer preservation, stack/FS, nonvolatile registers and image integrity.
No callback model or replacement code is used. The game entry is not executed.

`proof.json` freezes the deterministic result. Full staged projects, source,
compiler products, EXEs and runtime reports remain in ignored owned storage.
`C3_SCROLL_DATA_STORAGE` can select a short parent for the verifier's new stages.
The immutable input inventory deliberately excludes the frozen result itself.

`runtime_preflight.py` compiles a separate x86 context probe with pinned tools.
It creates and destroys its own hidden window and OpenGL context, records the
vendor/version and selected extension availability, and never launches or alters
the supplied installed game. Hardware-dependent observations remain in `.local`.
It is not a scrollbar interaction test. The current host's generic OpenGL 1.1
implementation blocks the requested real input/rendering scenario; that scenario
remains open for a graphics-capable owned runtime.

See the [module guide](../../recovered/pascal-gui-scroll-data/README.md) for the
supported build command, source API and remaining native dependencies. Final
validation uses `tools/recovery_validate.py validate --maintenance`: preserve
accepted inputs, freshly build the full baseline, check the ledger and execute
this new verifier in isolation. It does not reexecute historical tests and needs
no cold checkpoint certification.

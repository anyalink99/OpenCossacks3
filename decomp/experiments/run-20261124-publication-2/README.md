# Second publication of 2026-11-24

Template rounds 60–69 (169 bodies, 15,859 bytes) on top of `origin/main` 976b1c2e; contents in
[the first publication's README](../run-20261124-publication/README.md#second-publication-of-the-day).

The route is the [delphi-wave2 checkpoint](../delphi-wave2-checkpoint-20261124/README.md) runner,
unchanged, with this batch's reviewed inventory: the template rounds change no data producer, and
the wave-2 data transition and its test stay as published. The build needs the pinned Borland C++
5.0 at `.local/tools/bc50` or `COSSACKS_BC50_ROOT`.

    python tools/checkpoint_prepare.py --runner decomp/experiments/run-20261124-publication-2/runner.py --refresh-inventory --gates-only
    python tools/checkpoint_prepare.py --runner decomp/experiments/run-20261124-publication-2/runner.py --fast-build
    python decomp/experiments/run-20261124-publication-2/runner.py validate --claim UUID --cache .local/cache310 --workers 4

Source edits and runtime behavior of the template bodies are pending.

# OSW material name and path helpers

The Delphi package restores MakeUniqueName and the AddCurrent routine nested in SetTexturePaths. It verifies the exact ANSI Trim and 32-bit IntToStr overloads and the parent frame at both native path-parser call sites.

    python decomp/experiments/glscene-osw-material-helpers-20261121/verify.py

The recovery manifest installs these bodies. Applied changes to the helpers need a fresh proof or placement. Runtime checks and a source-edit build are pending.

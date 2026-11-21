# Delphi early finally exits

Three scoped Delphi 7 probes produce 2,566 exact installed bytes in
`Graphics.CopyBitmap`, `TStreamAdapter.CopyTo`, and
`TntCombo_ComboWndProc`. The package includes 761 bytes outside the historical
index.

The pinned System helper removes the top frame, invokes its validated
handler at offset +5, and returns with 12 bytes of frame cleanup. Each
original and compiled call site has the same live finally frame, cleanup
entry, and continuation. Ordinary catches and alternate unlinks retain the
previous frame-stack checks. The helper itself carries no source credit.

Run `verify.py` for fresh Pascal, MAP, CFG, ABI, ownership, relocation, and
replay evidence. `check_installation.py decomp/game/cossacks.exe` exercises
the early-finally profile alongside the previous frame-stack profile without
building the full image. The source-edit and runtime stages remain pending.

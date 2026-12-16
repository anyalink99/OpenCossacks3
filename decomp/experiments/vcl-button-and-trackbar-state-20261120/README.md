# VCL Button State and TrackBar Orientation

Four bodies totaling 276 bytes from `Buttons.pas` and `ComCtrls.pas`. [Bounds](forecast.json) · [Proofs](proof.json)

Installed button glyph and shared glyph cache release,
button reference-count decrement, transparency toggle, and trackbar orientation change.
The proof binds the cache to the `TGlyphCache` constructor and the counter
to the increment in `TSpeedButton.Create`. Bit sets for `csOpaque`,
`csLoading`, and `csUpdating` match Delphi declarations.

After editing, build the [full EXE](../../recovered/README.md) and test
in an isolated windowed run: button transparency, freeing the last
button with an image, and changing trackbar orientation during and after loading.
Source-edit and runtime verification remain pending.

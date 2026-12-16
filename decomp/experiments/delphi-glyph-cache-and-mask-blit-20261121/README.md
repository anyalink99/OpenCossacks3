# VCL Button Glyphs and Transparent Blit

Recovered `TButtonGlyph.CreateButtonGlyph` from [Buttons.pas](../../recovered/pascal-vcl-142/Buttons.pas) and `TransparentStretchBlt` from [Graphics.pas](../../recovered/pascal-vcl-142/Graphics.pas). Verified both Delphi `finally` paths, two bindings to the `Classes.Rect` overload, VMT types, glyph cache assignment and release, Windows platform initialization, and ownership of the system 16-color palette.

`python decomp/experiments/delphi-glyph-cache-and-mask-blit-20261121/verify.py` recompiles the harness and checks 2,153 bytes. Source-edit testing via full EXE and in-game behavior remain open stages.

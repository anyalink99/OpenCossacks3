# GLScene Material TextureEx Property

Fresh Delphi 7 compilation and MAP confirmed 64 unique Pascal bytes: `GetTextureEx` is installed at `[004EF398,004EF3B7)` (31 indexed bytes), and `SetTextureEx` at `[004EF3B8,004EF3D9)` (33 bytes outside the frozen index).

The bodies come from `GLTexture.pas`, with `Self` cast to the collection owner type in the getter. The borrowed `TMaterialTextureView` accesses only offset 52 of the live native material. RTTI confirms the receiver and both accessors, the VMT confirms the `Assign` call, and fresh full replay checks the already installed collection constructor without double-counting credit.

To repeat verification, run `python decomp/experiments/glscene-material-textureex-20261122/verify.py`. Full checkpoint, source-edit check, and behavioral verification remain open; behavioral testing requires lazy collection creation, assigning an existing collection, and calling the setter with `nil`.

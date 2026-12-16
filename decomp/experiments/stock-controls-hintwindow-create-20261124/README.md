# Controls.THintWindow.Create

Wired the 105-byte Delphi 7 constructor at `0x4936b4` into the main build. The source declaration in `decomp/recovered/pascal-vcl-142/Controls.pas` matches the reference copy.

Fresh Delphi compilation confirms MAP, full CFG, constructor ABI, SEH frame teardown, and strict relocation/replay. Verification compiles the entire pinned VCL instance. For native value `$80FFFF`, position, absence of relocation, and the `TColor` literal in source are checked. Cell `Forms.Screen` is pinned by accepted `THintWindow.Paint` and PE pointer-width verification.

Editing starts at `THintWindow.Create` in `Controls.pas`. Post-edit behavioral checks remain pending.

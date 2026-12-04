# Template round 356: wave13 render (delphi70)

Routine proved by a wave 13 worker (2026-12-04): hand-written Pascal for an OSW (GLScene-derived) GUI method; the
global is a dep_<VA> read through its import cell, the OpenGL entry points are dep_<VA> stdcall thunks.

0086CC80 `TOSWImageGuiControl.InternalRender` (unit GB0086CC80_RND, 659 B, VMT slot 48 of TOSWImageGuiControl and of
its thirteen descendants): draws the control's image as one textured quad in window coordinates (y flipped against the
viewport height of the render context). The colour is the control colour (FUseColor) or the front diffuse colour of
the material's current library material, else of the material itself; a fading control (FFading, fade mode other than
2) multiplies its alpha by the fade factor every frame, and the alpha is applied when fading or below the threshold
dep_008F4BD4 (DATA 0x8F4BD4, import cell 0x8FC430). The quad is emitted with glColor4fv/glTexCoord2f/glVertex2f
(dep_004AFCA4, dep_004AFDFC, dep_004AFE7C).

Allocation note (wave 8 BOOL, wave 13 RENDER): the native body evaluates the fade test into ECX, copies it to EDX
(`mov edx,ecx`), tests DL twice and keeps the render-context pointer in its frame slot. Dcc32 produces exactly this
only with two Boolean locals (Fading, Fade := Fading) when Fading stays allocated past the alpha test without being
read. The source keeps that reference as an empty `case Fading of True: ; end;` (owner rule A1, empty if-branch or
empty case with a comment); an empty `if` emits a `test cl,cl`, an Assert ($C-) or a dead store does not keep the
variable allocated, and one Boolean (wave 8: 36 structural forms, ByteBool/WordBool/Byte variants) never evicts the
pointer. Owner 2026-12-04 06:00 (Q-RENDER-1): accepted under A1; the branch is reconstructed from the native
allocation and its original contents were probably compiled out. Measurements: .local/wave13/RENDER/status.md.

The literal pool after the body (0x86CF13: 1 zero byte, 0x86CF14: the Single 1.0 constant) and the two-byte alignment
fill before it (0x86CC7E, `mov eax,eax`) are not part of the row; literal-pool and alignment fill batches can claim them
now that both neighbours are owned.

`build.py` is round 246's. The body is compiled fresh and proved by the strict checkers and exact replay (ordinary
walk, no rules profile). Source edits and runtime behavior are pending.

# Real unit OSWWin32Context for three template bodies (source revision, no byte credit)

`OSWWin32Context.pas` declares the first class of the native unit OSWWin32Context (IDR segment `_Unit227`; the unit
name is the DynUnitName of its anonymous TypeInfo `.2`..`.4`), TOSWWin32Context (VMT 0x577AD4, size 0x68), with its
complete field layout, and implements three accepted bodies: ClearIAttribs (0x578038), ClearFAttribs (0x578154) and
ClearPAttribs (0x578178), each `SetLength(F, 1); F[0] := 0` on one attribute array, as GLScene's
TGLWin32Context.ClearIAttribs/ClearFAttribs. `OSWContext.pas` declares the parent TOSWContext (VMT 0x4BF1EC, size
0x44): the fork's GLScene TGLContext (owner decision B3) with the field layout of the native constructor 0x4BFA64,
the installed C3 declaration of the fork class (`pascal-opengl/C3GLContext.pas`, 0x04..0x30) and the accepted views of
TOSWWin32Context's methods (rounds 146 and 235: 0x34..0x40). Its FManager holds a TOSWContextManager (parent TObject,
not declared here) and is typed as the nearest declarable ancestor TObject (owner decision B2).

Field evidence of TOSWWin32Context: FRC 0x48, FDC 0x4C, FShareContext 0x50 and FHPBuffer 0x54 from DoCreateContext
(0x578704), DoCreateMemoryContext (0x578C78) and SetPBufferTarget (0x578C44); the three dynamic arrays from the
InitTable and these routines; the Boolean at 0x64 tested by DoCreateContext. The dword at 0x44 is read or written by
no native routine (the unit and both class-reference sites 0x5791C9/0x579533 scanned): it is declared as a
layout-only Integer `F44` (owner decision V5, 2026-12-02, second round).

Anonymous TypeInfo: Delphi 7 numbers a unit's anonymous types in declaration order and every class declaration takes
one number before its fields (`.local/wave10/ANONU/tools/oracle.py`), so the class is `.1` and the arrays are `.2`
(Integer), `.3` (Single) and `.4` (Integer), the native records 0x577A10, 0x577A38 and 0x577A60.

Eliminated dependency: the borrowed views `GB00578038.TX`, `GB00578154.TX` and `GB00578178A.TX` for these three
bodies. Remaining: the class's other methods (rounds 7, 13, 36, 88, 91, 94, 96, 146, 228, 235, 260) keep their views;
the unit's other declarations and TOSWContext's methods are not declared here. Behavior and source-edit tests: pending.

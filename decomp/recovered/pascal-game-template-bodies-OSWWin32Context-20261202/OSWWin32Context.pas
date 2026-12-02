unit OSWWin32Context;
{$A4}
{ Source revision of GB00578038, GB00578154 and GB00578178A (game-template-bodies-162-20261123): the real unit
  OSWWin32Context (IDR unit segment _Unit227; the unit name is the DynUnitName of its anonymous TypeInfo `.2`..`.4`)
  with its first class TOSWWin32Context (VMT 0x577AD4, size 0x68, parent TOSWContext) and its complete field layout,
  and the class's three attribute clear routines (GLScene's TGLWin32Context.ClearIAttribs/ClearFAttribs and the
  fork's pbuffer variant).
    44  F44        never read or written by native code: a layout-only field (owner decision V5, 2026-12-02)
    48  FRC, 4C FDC, 50 FShareContext, 54 FHPBuffer   (DoCreateContext 0x578704, DoCreateMemoryContext 0x578C78,
                                                       SetPBufferTarget 0x578C44)
    58  FiAttribs, 5C FfAttribs, 60 FPAttribs          (InitTable; the routines below)
    64  F64        Boolean tested by DoCreateContext (0x578722, 0x57880F)
  Delphi 7 numbers a unit's anonymous types in declaration order and every class declaration takes one number before
  its fields, so the class is `.1` and the three dynamic arrays are `.2` (Integer), `.3` (Single) and `.4` (Integer),
  the native records 0x577A10, 0x577A38 and 0x577A60. }

interface

uses
  Windows, OSWContext;

type
  TOSWWin32Context = class(TOSWContext)
  public
    F44: Integer;                                        { 44 layout-only (V5) }
    FRC: HGLRC;                                          { 48 }
    FDC: HDC;                                            { 4C }
    FShareContext: TOSWWin32Context;                     { 50 }
    FHPBuffer: Integer;                                  { 54 }
    FiAttribs: array of Integer;                         { 58 }
    FfAttribs: array of Single;                          { 5C }
    FPAttribs: array of Integer;                         { 60 }
    F64: Boolean;                                        { 64 }
    procedure ClearIAttribs;
    procedure ClearFAttribs;
    procedure ClearPAttribs;
  end;

implementation

procedure TOSWWin32Context.ClearIAttribs;
begin
  SetLength(FiAttribs, 1);
  FiAttribs[0] := 0;
end;

procedure TOSWWin32Context.ClearFAttribs;
begin
  SetLength(FfAttribs, 1);
  FfAttribs[0] := 0;
end;

procedure TOSWWin32Context.ClearPAttribs;
begin
  SetLength(FPAttribs, 1);
  FPAttribs[0] := 0;
end;

end.

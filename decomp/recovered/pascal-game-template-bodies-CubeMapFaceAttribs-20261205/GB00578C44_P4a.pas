//sym TOSWWin32Context.SetPBufferTarget
//extra GC00578C44_P4.pas
unit GB00578C44_P4a;
interface
uses GC00578C44_P4;
type
  TOSWPBufferTarget = (ptCubeMapPositiveX, ptCubeMapNegativeX, ptCubeMapPositiveY, ptCubeMapNegativeY,
    ptCubeMapPositiveZ, ptCubeMapNegativeZ, ptFrontLeft, ptFrontRight, ptBackLeft, ptAux0, ptAux1);
  TOSWContext = class(TObject)
  public
    F4: array[$4..$43] of Byte;
    procedure V0; virtual; abstract;
    procedure V4; virtual; abstract;
    procedure SetPBufferTarget(Target: TOSWPBufferTarget); virtual; abstract;
    procedure VC; virtual; abstract;
    procedure V10; virtual; abstract;
    procedure V14; virtual; abstract;
    procedure V18; virtual; abstract;
    procedure V1C; virtual; abstract;
    procedure V20; virtual; abstract;
    constructor dep_004BFA64; virtual;
    procedure V28; virtual; abstract;
    procedure V2C; virtual; abstract;
    procedure V30; virtual; abstract;
  end;
  TOSWWin32Context = class(TOSWContext)
  public
    F44: array[$44..$53] of Byte;
    FHPBuffer: Integer;
    F58: array of Integer;
    F5C: array of Integer;
    F60: array of Single;
    F64: Integer;
    procedure SetPBufferTarget(Target: TOSWPBufferTarget); override;
  end;
const
  GL_TEXTURE_CUBE_MAP_POSITIVE_X = $8515;
  WGL_TEXTURE_CUBE_MAP_POSITIVE_X_ARB = $207D;
  WGL_CUBE_MAP_FACE_ARB = $207C;
var
  dep_008F6FA0: array[TOSWPBufferTarget] of Integer;
  { identifier not evidenced; value, type and placement proved by the compile (owner decision Q-DATA9-1).
    The zero-terminated wglSetPbufferAttribARB list: the cube-map face attribute, its value set below. }
  CubeMapFaceAttribs: array[0..2] of Integer = (WGL_CUBE_MAP_FACE_ARB, 0, 0);
implementation
constructor TOSWContext.dep_004BFA64; begin end;
procedure TOSWWin32Context.SetPBufferTarget(Target: TOSWPBufferTarget);
begin
  if FHPBuffer <> 0 then
  begin
    CubeMapFaceAttribs[1] := dep_008F6FA0[Target] - GL_TEXTURE_CUBE_MAP_POSITIVE_X + WGL_TEXTURE_CUBE_MAP_POSITIVE_X_ARB;
    dep_00902148(FHPBuffer, @CubeMapFaceAttribs);
  end;
end;
end.

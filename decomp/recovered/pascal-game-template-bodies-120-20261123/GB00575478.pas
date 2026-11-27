unit GB00575478;
interface
{$G+}
uses GC00575478;
type
TVec3 = record X, Y, Z: Single; end;
TVec3Arr = array[0..100000] of TVec3;
PVec3Arr = ^TVec3Arr;
TIntArr = array[0..100000] of Integer;
PIntArr = ^TIntArr;
TMatrix = array[0..3] of TVec4;
TA = class(TObject)
  Pad0: array[4..$23] of Byte;
  F24: PVec3Arr;
end;
TE = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[$C..$23] of Byte;
  F24: PIntArr;
end;
TC = class(TObject)
  Pad0: array[4..$1B] of Byte;
  F1C: TE;
  Pad1: array[$20..$23] of Byte;
  F24: TA;
end;
TB = class(TObject)
  function dep_00509074(I: Integer): TC;
end;
TMesh = class(TObject)
  Pad0: array[4..$B] of Byte;
  FC, F10: TA;
  Pad1: array[$14..$3F] of Byte;
  F40: TB;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V21; virtual; abstract;
  procedure V22; virtual; abstract;
  procedure V23; virtual; abstract;
  procedure V24; virtual; abstract;
  function V25: Integer; virtual; abstract;
end;
TO50 = class(TObject)
  Pad0: array[4..$1B] of Byte;
  F1C: TVec4;
end;
TE0 = class(TObject)
  Pad0: array[4..$B] of Byte;
  FC, F10: Integer;
end;
TX = class(TObject)
  Pad0: array[4..$4F] of Byte;
  F50: TO50;
  Pad1: array[$54..$DF] of Byte;
  FE0: TE0;
  Pad2: array[$E4..$EB] of Byte;
  FEC: Integer;
  Pad3: array[$F0..$F3] of Byte;
  FF4: Single;
  FF8: Boolean;
  Pad4: array[$F9..$FF] of Byte;
  F100, F104, F108, F10C, F110, F114, F118, F11C: Single;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V21; virtual; abstract;
  procedure V22; virtual; abstract;
  procedure V23; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V25; virtual; abstract;
  procedure V26; virtual; abstract;
  procedure V27; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V29; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V31; virtual; abstract;
  procedure V32; virtual; abstract;
  procedure V33; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V35; virtual; abstract;
  procedure V36; virtual; abstract;
  procedure V37; virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V39; virtual; abstract;
  procedure V40; virtual; abstract;
  procedure V41; virtual; abstract;
  procedure V42; virtual; abstract;
  procedure V43; virtual; abstract;
  procedure V44; virtual; abstract;
  procedure V45; virtual; abstract;
  procedure V46; virtual; abstract;
  function V47: TObject; virtual; abstract;
  procedure sub_00575478(const P1: TVec3; const P2: TVec4; const A3: TVec4; S8: Single);
end;
function dep_004A6410(X, Y: Single): Single;
function dep_004A2B6C(A, B, T: Single): Single;
function dep_004A2A94(const A, B: TVec4): TVec4;
procedure dep_004A36F8(const V: TVec4; var R: TVec4; S: Single);
procedure dep_004A229C(var R: TVec4; const P: TVec3);
function dep_004FB2F0(O: TObject; I: Integer): TMesh;
procedure dep_004A4A04(var R: TVec3; const V: TVec3; const M: TMatrix);
procedure dep_004A4964(var R: TVec3; const V: TVec3; const M: TMatrix);
procedure dep_004AFD94(P: Pointer); stdcall;
procedure dep_004AFE9C(P: Pointer); stdcall;
implementation
function TB.dep_00509074(I: Integer): TC; begin Result := nil; end;
function dep_004A6410(X, Y: Single): Single; begin Result := 0; end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function dep_004A2A94(const A, B: TVec4): TVec4; begin end;
procedure dep_004A36F8(const V: TVec4; var R: TVec4; S: Single); begin end;
procedure dep_004A229C(var R: TVec4; const P: TVec3); begin end;
function dep_004FB2F0(O: TObject; I: Integer): TMesh; begin Result := nil; end;
procedure dep_004A4A04(var R: TVec3; const V: TVec3; const M: TMatrix); begin end;
procedure dep_004A4964(var R: TVec3; const V: TVec3; const M: TMatrix); begin end;
procedure dep_004AFD94(P: Pointer); stdcall; begin end;
procedure dep_004AFE9C(P: Pointer); stdcall; begin end;
procedure TX.sub_00575478(const P1: TVec3; const P2: TVec4; const A3: TVec4; S8: Single);
var Mesh: TMesh; LC, L10, L14: PVec3Arr; L18: PIntArr; T: Single; L2C, L38: TVec3; M, M2: TMatrix; V: TVec4;
  I, K: Integer; C: TC;
begin
  V := F50.F1C;
  if FF8 then
  begin
    if S8 > FF4 then S8 := FF4;
    if S8 < F100 then S8 := F100;
    T := dep_004A6410((S8 - F100) / (FF4 - F100), F104);
    V.X := dep_004A2B6C(F108, F10C, T) * V.X;
    V.Y := dep_004A2B6C(F110, F114, T) * V.Y;
    V.Z := dep_004A2B6C(F118, F11C, T) * V.Z;
  end;
  dep_004A36F8(dep_004A2A94(A3, P2), M[0], V.X);
  dep_004A36F8(A3, M[1], V.Y);
  dep_004A36F8(P2, M[2], V.Z);
  dep_004A229C(M[3], P1);
  M2 := M;
  M2[3] := dep_008F4AD4;
  Mesh := dep_004FB2F0(V47, FEC);
  LC := Mesh.FC.F24;
  L10 := Mesh.F10.F24;
  C := Mesh.F40.dep_00509074(0);
  L14 := C.F24.F24;
  L18 := C.F1C.F24;
  for I := 0 to C.F1C.F8 - 1 do
  begin
    dep_00902E0C(@L14[I]);
    K := L18[I];
    dep_004A4A04(L2C, L10[K], M2);
    dep_004A4964(L38, LC[K], M);
    dep_004AFD94(@L2C);
    dep_004AFE9C(@L38);
  end;
  with FE0 do
  begin
    Inc(FC);
    Inc(F10, Mesh.V25);
  end;
end;
end.

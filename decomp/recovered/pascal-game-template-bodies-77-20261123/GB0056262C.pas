unit GB0056262C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TTri = record
  F0: Integer;
  V: array[0..2] of TVec3;
end;
PTri = ^TTri;
TB = class(TObject)
  Pad0: array[0..$A8-$4-1] of Byte;
  FA8: Byte;
  function dep_004CA4D8(I: Integer): TVec4;
  function dep_004CA518(const V: TVec4): TVec4;
  function dep_004CA538(const V: TVec3): TVec3;
end;
TOc = class(TObject)
  function dep_004F49C4(const A, B: TVec4; P1: PVec4; P2: PVec4; P3: PTri): Boolean;
end;
TV0056262C = class(TObject)
  F4: TB;
  Pad0: array[0..$14-$8-1] of Byte;
  F14: TOc;
  function sub_0056262C(A, B: Integer; P1: PVec4; P2: PVec4; P3: PTri): Boolean;
end;
procedure dep_008CE250(B: Boolean; const S: AnsiString);
procedure dep_004A229C(var R: TVec4; const V: TVec4);
procedure dep_004A35B4(var V: TVec4);
procedure dep_004A21B4(var R: TVec3; const V: TVec3);
implementation
procedure dep_008CE250(B: Boolean; const S: AnsiString); begin end;
procedure dep_004A229C(var R: TVec4; const V: TVec4); begin end;
procedure dep_004A35B4(var V: TVec4); begin end;
procedure dep_004A21B4(var R: TVec3; const V: TVec3); begin end;
function TB.dep_004CA4D8(I: Integer): TVec4; begin end;
function TB.dep_004CA518(const V: TVec4): TVec4; begin end;
function TB.dep_004CA538(const V: TVec3): TVec3; begin end;
function TOc.dep_004F49C4(const A, B: TVec4; P1: PVec4; P2: PVec4; P3: PTri): Boolean; begin Result := False; end;
function TV0056262C.sub_0056262C(A, B: Integer; P1: PVec4; P2: PVec4; P3: PTri): Boolean;
var V1, V2: TVec4;
  I: Integer;
begin
  dep_008CE250(F14 <> nil, 'Octree must have been prepared and setup before use.');
  dep_004A229C(V1, F4.dep_004CA4D8(A));
  dep_004A229C(V2, F4.dep_004CA4D8(B));
  Result := F14.dep_004F49C4(V1, V2, P1, P2, P3);
  if Result then
  begin
    if P1 <> nil then
      dep_004A229C(P1^, F4.dep_004CA518(P1^));
    if P2 <> nil then
    begin
      dep_004A229C(P2^, F4.dep_004CA518(P2^));
      if F4.FA8 = 1 then
        dep_004A35B4(P2^);
    end;
    if P3 <> nil then
      for I := 0 to 2 do
        dep_004A21B4(P3^.V[I], F4.dep_004CA538(P3^.V[I]));
  end;
end;
end.

unit GB0056276C;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TK = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Byte;
  function dep_004CA4D8(const P: TVec4): TVec4;
  function dep_004CA518(const P: TVec4): TVec4;
end;
TOc = class(TObject)
  function dep_004F49C4(const A, B: TVec4; P, Q: PVec4; Z: Integer): Boolean;
end;
TV = class(TObject)
  F4: TK;
  Pad0: array[0..$14-9] of Byte;
  F14: TOc;
  function sub_0056276C(const P1, P2: TVec4; V1, V2: PVec4): Boolean;
end;
procedure dep_008CE250(B: Boolean; const S: AnsiString);
procedure dep_004A229C(var D: TVec4; const S: TVec4);
procedure dep_004A35B4(var D: TVec4);
implementation
function TK.dep_004CA4D8(const P: TVec4): TVec4; begin end;
function TK.dep_004CA518(const P: TVec4): TVec4; begin end;
function TOc.dep_004F49C4(const A, B: TVec4; P, Q: PVec4; Z: Integer): Boolean; begin Result := False; end;
procedure dep_008CE250(B: Boolean; const S: AnsiString); begin end;
procedure dep_004A229C(var D: TVec4; const S: TVec4); begin end;
procedure dep_004A35B4(var D: TVec4); begin end;
function TV.sub_0056276C(const P1, P2: TVec4; V1, V2: PVec4): Boolean;
var A, B: TVec4;
begin
  dep_008CE250(F14 <> nil, 'Octree must have been prepared and setup before use.');
  dep_004A229C(A, F4.dep_004CA4D8(P1));
  dep_004A229C(B, F4.dep_004CA4D8(P2));
  Result := F14.dep_004F49C4(A, B, V1, V2, 0);
  if Result then begin
    if V1 <> nil then dep_004A229C(V1^, F4.dep_004CA518(V1^));
    if V2 <> nil then begin
      dep_004A229C(PVec4(Pointer(V2))^, F4.dep_004CA518(V2^));
      if F4.FA8 = 1 then dep_004A35B4(PVec4(Pointer(V2))^);
    end;
  end;
end;
end.

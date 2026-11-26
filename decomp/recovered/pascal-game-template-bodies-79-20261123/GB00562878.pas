unit GB00562878;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
T4 = class(TObject)
  Pad0: array[0..$A8-$4-1] of Byte;
  FA8: Byte;
  function dep_004CA4D8(P: Integer): TVec4;
  function dep_004CA518(const V: TVec4): TVec4;
end;
T14 = class(TObject)
  function dep_004F4B74(const A, B: TVec4; S1, S2: Single; S3, S4: PVec4): Boolean;
end;
TX = class(TObject)
  F4: T4;
  Pad0: array[0..$14-$8-1] of Byte;
  F14: T14;
  function sub_00562878(P1, P2: Integer; S1, S2: Single; S3, S4: PVec4): Boolean;
end;
procedure dep_008CE250(B: Boolean; const S: AnsiString);
procedure dep_004A229C(var D: TVec4; const S: TVec4);
procedure dep_004A35B4(var V: TVec4);
implementation
procedure dep_008CE250(B: Boolean; const S: AnsiString); begin end;
procedure dep_004A229C(var D: TVec4; const S: TVec4); begin end;
procedure dep_004A35B4(var V: TVec4); begin end;
function T4.dep_004CA4D8(P: Integer): TVec4; begin end;
function T4.dep_004CA518(const V: TVec4): TVec4; begin end;
function T14.dep_004F4B74(const A, B: TVec4; S1, S2: Single; S3, S4: PVec4): Boolean; begin Result := False; end;
function TX.sub_00562878(P1, P2: Integer; S1, S2: Single; S3, S4: PVec4): Boolean;
var A, B: TVec4;
begin
  dep_008CE250(F14 <> nil, 'Octree must have been prepared and setup before use.');
  dep_004A229C(A, F4.dep_004CA4D8(P1));
  dep_004A229C(B, F4.dep_004CA4D8(P2));
  Result := F14.dep_004F4B74(A, B, S1, S2, S3, S4);
  if Result then
  begin
    if S3 <> nil then dep_004A229C(S3^, F4.dep_004CA518(S3^));
    if S4 <> nil then
    begin
      dep_004A229C(S4^, F4.dep_004CA518(S4^));
      if F4.FA8 = 1 then dep_004A35B4(S4^);
    end;
  end;
end;
end.

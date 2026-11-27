unit GB0082A7B4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
PVec3 = ^TVec3;
var dep_008FC308: PVec3;
procedure dep_004A21B4(D: PVec3; S: PVec3);
procedure dep_004A227C(var D: TVec4; const V: TVec3; W: Single);
procedure dep_004A21A0(var D: TVec3; const S);
procedure dep_0082A748(const A: TVec3; var R: TVec3);
procedure dep_004A257C(const A, B: TVec4; var C: TVec4; const D: TVec4; var E: TVec4);
function dep_004A74DC(A: TVec4; const B: TVec4; C: TVec4): Boolean;
function dep_004A58DC(const A, B, C: TVec4): Boolean;
function sub_0082A7B4(const P0, P1, P2: TVec3; R: PVec3): Boolean;
implementation
procedure dep_004A21B4(D: PVec3; S: PVec3); begin end;
procedure dep_004A227C(var D: TVec4; const V: TVec3; W: Single); begin end;
procedure dep_004A21A0(var D: TVec3; const S); begin end;
procedure dep_0082A748(const A: TVec3; var R: TVec3); begin end;
procedure dep_004A257C(const A, B: TVec4; var C: TVec4; const D: TVec4; var E: TVec4); begin end;
function dep_004A74DC(A: TVec4; const B: TVec4; C: TVec4): Boolean; begin Result := False; end;
function dep_004A58DC(const A, B, C: TVec4): Boolean; begin Result := False; end;
function sub_0082A7B4(const P0, P1, P2: TVec3; R: PVec3): Boolean;
var V10, V1C: TVec3; Q2C, Q3C, Q4C, Q5C, Q6C: TVec4; V78: TVec3; Q88: TVec4;
begin
  dep_004A21B4(R, dep_008FC308);
  dep_004A227C(Q5C, P0, 0);
  dep_004A227C(Q6C, P1, 0);
  dep_004A21A0(V1C, P2);
  dep_0082A748(P2, V78);
  dep_004A21B4(@V10, @V78);
  dep_004A227C(Q3C, V1C, 0);
  dep_004A227C(Q2C, V10, 0);
  Result := False;
  dep_004A257C(Q6C, Q5C, Q88, Q3C, Q4C);
  if dep_004A74DC(Q5C, Q88, Q2C) then begin
    Result := dep_004A58DC(Q5C, Q2C, Q3C) <> dep_004A58DC(Q6C, Q2C, Q3C);
    if Result then dep_004A21A0(R^, Q4C);
  end;
end;
end.

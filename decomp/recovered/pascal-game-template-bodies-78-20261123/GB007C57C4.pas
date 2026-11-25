unit GB007C57C4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TMat3 = array[0..2] of TVec3;
TP = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Boolean;
  Pad1: array[0..2] of Byte;
  F10: Single;
  F14: Single;
end;
TN = class(TObject)
  function dep_00890D28: TVec3;
  procedure dep_00890C7C(const V: TVec3);
end;
TC8 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: Integer;
  function dep_00846754(I: Integer): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: TN;
  F4C: TN;
  Pad1: array[0..79] of Byte;
  FA0: Boolean;
  Pad2: array[0..38] of Byte;
  FC8: TC8;
  procedure sub_007C57C4(P: TP);
end;
function dep_004A6A5C(V: Single): Integer;
function dep_004A64E4(V: Single): Single;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single);
procedure dep_004A21B4(var R: TVec3; const S: TVec3);
function dep_004A2A60(const A, B: TVec3): TVec3;
function dep_004A4A50(const V: TVec3; const M: TMat3): TVec3;
implementation
function TN.dep_00890D28: TVec3; begin end;
procedure TN.dep_00890C7C(const V: TVec3); begin end;
function TC8.dep_00846754(I: Integer): Boolean; begin Result := False; end;
function dep_004A6A5C(V: Single): Integer; begin Result := 0; end;
function dep_004A64E4(V: Single): Single; begin Result := 0; end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single); begin end;
procedure dep_004A21B4(var R: TVec3; const S: TVec3); begin end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
function dep_004A4A50(const V: TVec3; const M: TMat3): TVec3; begin end;
procedure TX.sub_007C57C4(P: TP);
var A, S, R: Single; V: TVec3; M: TMat3;
begin
  if P = nil then Exit;
  if not FC8.dep_00846754(FC8.F48) then Exit;
  if not FA0 then Exit;
  if P.F14 <= 0 then Exit;
  if P.FC then
    R := Random(dep_004A6A5C(P.F14))
  else
    R := P.F10;
  S := Sin(dep_004A64E4(R));
  A := Random * (2 * Pi);
  dep_004A2188(V, Sin(A) * S, Cos(A) * S, -Cos(dep_004A64E4(R)));
  dep_004A21B4(M[0], F4C.dep_00890D28);
  dep_004A21B4(M[1], F48.dep_00890D28);
  dep_004A21B4(M[2], dep_004A2A60(F4C.dep_00890D28, F48.dep_00890D28));
  V := dep_004A4A50(V, M);
  F4C.dep_00890C7C(V);
end;
end.

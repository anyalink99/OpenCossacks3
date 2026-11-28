unit GB007AC3A4;
interface
type
TVec3 = array[0..2] of Single;
TCam = class(TObject)
  function dep_00890D28: TVec3;
end;
TX = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TCam;
  function sub_007AC3A4: Single;
end;
function dep_004A3564(const V: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
function dep_004A2A60(const A, B: TVec3): TVec3;
function dep_004A31FC(const V: TVec3): Single;
function dep_004A6AF8(V: Single): Integer;
function dep_004A29D0(const A, B: TVec3): Single;
function dep_0050DBF0(Y, X: Single): Single;
function dep_004A6520(V: Single): Single;
implementation
function TCam.dep_00890D28: TVec3; begin end;
function dep_004A3564(const V: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
function dep_004A31FC(const V: TVec3): Single; begin Result := 0; end;
function dep_004A6AF8(V: Single): Integer; begin Result := 0; end;
function dep_004A29D0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_0050DBF0(Y, X: Single): Single; begin Result := 0; end;
function dep_004A6520(V: Single): Single; begin Result := 0; end;
function TX.sub_007AC3A4: Single;
var S, C, A: Single; D, H: TVec3;
begin
  D := dep_004A3564(F44.dep_00890D28);
  H := D;
  H[1] := 0;
  dep_004A328C(D);
  dep_004A328C(H);
  S := dep_004A6AF8(D[1]) * dep_004A31FC(dep_004A2A60(D, H));
  C := dep_004A29D0(D, H);
  A := dep_004A6520(dep_0050DBF0(S, C));
  Result := A;
end;
end.

unit GB00744904;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TX = class(TObject)
  Pad0: array[0..$D4-5] of Byte;
  FD4: Single;
  Pad1: array[0..$134-$D8-1] of Byte;
  F134: TVec3;
  F140: TVec3;
  function sub_00744904(P1, P2, P3, P4: Pointer): Boolean;
end;
function dep_004A27A4(A, B: Pointer; S: Single): TVec3;
function dep_004A5784(A: Pointer; const B, C: TVec3): TVec4;
function dep_004A7C6C(const A, B: TVec3; const C: TVec4; D: Pointer): Integer;
function dep_00510528(P: Pointer; const V: TVec3): TVec3;
function dep_004A29D0(const A, B: TVec3): Single;
implementation
function dep_004A27A4(A, B: Pointer; S: Single): TVec3; begin end;
function dep_004A5784(A: Pointer; const B, C: TVec3): TVec4; begin end;
function dep_004A7C6C(const A, B: TVec3; const C: TVec4; D: Pointer): Integer; begin Result := 0; end;
function dep_00510528(P: Pointer; const V: TVec3): TVec3; begin end;
function dep_004A29D0(const A, B: TVec3): Single; begin Result := 0; end;
function TX.sub_00744904(P1, P2, P3, P4: Pointer): Boolean;
var Q: TVec4; A, B: TVec3;
begin
  Result := False;
  A := dep_004A27A4(P1, P2, FD4);
  B := dep_004A27A4(P1, P3, FD4);
  Q := dep_004A5784(P1, A, B);
  if dep_004A7C6C(F134, F140, Q, P4) = 1 then
    Result := dep_004A29D0(dep_00510528(P4, A), dep_00510528(P4, B)) <= 0;
end;
end.

unit GB007CB194;
{$G+}
interface
uses GC007CB194;
type
PVec4 = ^TVec4;
TX = class(TObject)
  Pad0: array[0..$DC-5] of Byte;
  FDC: TVec4;
  function dep_007CD104: Single;
  function dep_007CD6E8(const A, B: TVec4; S: Single; var P, Q, R: TVec4): Boolean;
  function sub_007CB194(A, B: TVec4; var O1, O2: TVec4): Boolean;
end;
procedure dep_004A227C(var V: TVec4; const P: TVec4; W: Single);
function dep_004A36CC(const V: TVec4; S: Single): TVec4;
function dep_004A238C(const A, B: TVec4): TVec4;
function dep_004A396C(const A, B: TVec4): Single;
procedure dep_005104C0(const A, B: TVec4; var R: TVec4);
function dep_004A2A08(const A, B: TVec4): Single;
function dep_004A257C(const A, B: TVec4): TVec4;
function dep_004A29E8(const A, B: TVec4): Single;
function dep_004A34A0(const V: TVec4): TVec4;
implementation
function TX.dep_007CD104: Single; begin Result := 0; end;
function TX.dep_007CD6E8(const A, B: TVec4; S: Single; var P, Q, R: TVec4): Boolean; begin Result := False; end;
procedure dep_004A227C(var V: TVec4; const P: TVec4; W: Single); begin end;
function dep_004A36CC(const V: TVec4; S: Single): TVec4; begin end;
function dep_004A238C(const A, B: TVec4): TVec4; begin end;
function dep_004A396C(const A, B: TVec4): Single; begin Result := 0; end;
procedure dep_005104C0(const A, B: TVec4; var R: TVec4); begin end;
function dep_004A2A08(const A, B: TVec4): Single; begin Result := 0; end;
function dep_004A257C(const A, B: TVec4): TVec4; begin end;
function dep_004A29E8(const A, B: TVec4): Single; begin Result := 0; end;
function dep_004A34A0(const V: TVec4): TVec4; begin end;
function TX.sub_007CB194(A, B: TVec4; var O1, O2: TVec4): Boolean;
label Done;
var L, K: Single; I, D: Integer; P, Q, R, S, T: TVec4;
begin
  Result := False;
  L := dep_007CD104;
  O2 := dep_008F4AB4;
  if L < 1E-6 then begin O1 := B; Exit; end;
  dep_004A227C(T, FDC, 0);
  A := dep_004A238C(A, dep_004A36CC(T, L));
  A.W := 1;
  B := dep_004A238C(B, dep_004A36CC(T, L));
  B.W := 1;
  O1 := B;
  I := 0;
  while True do begin
    Inc(I);
    D := Integer(@O1);
    D := Integer(Self);
    D := I;

    if not dep_007CD6E8(A, B, L, P, Q, R) then Break;
    Result := True;
    if (dep_004A396C(O1, P) < 1E-6 * 1E-6) or (I >= 4) then begin
      O1 := P;
      goto Done;
    end;
    dep_005104C0(Q, P, R);
    if Abs(dep_004A2A08(R, dep_008F4A74)) < Abs(dep_004A2A08(O2, dep_008F4A74)) then
      O2 := R;
    S := dep_004A257C(P, B);
    K := dep_004A29E8(S, R);
    B := dep_004A238C(B, dep_004A36CC(R, K));
    A := P;
    A := dep_004A238C(A, dep_004A36CC(R, 1E-6));
    B := dep_004A238C(B, dep_004A36CC(R, 1E-6));
  end;
  O1 := B;
Done:
  O1 := dep_004A238C(O1, dep_004A36CC(T, -L));
  O1.W := 1;
  O2 := dep_004A34A0(O2);
end;
end.

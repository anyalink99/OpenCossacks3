unit GB0083171C;
interface
type
TH = packed record A, B: Byte; end;
PHA = ^THA;
THA = array[0..1000] of TH;
TR16 = record A, B, C, D: Integer; end;
TX = class(TObject)
  function dep_0082EB4C(P2, P3: PHA): Boolean;
  procedure sub_0083171C(P2, P3: PHA; R: Byte; Full: Boolean; A3: Integer; Rec: TR16; A5, A6: Integer);
end;
function dep_0082E02C(P: Pointer): Single;
implementation
function TX.dep_0082EB4C(P2, P3: PHA): Boolean; begin Result := False; end;
function dep_0082E02C(P: Pointer): Single; begin Result := 0; end;
procedure TX.sub_0083171C(P2, P3: PHA; R: Byte; Full: Boolean; A3: Integer; Rec: TR16; A5, A6: Integer);
var T, D: Single;
  procedure dep_00831410(A, B: Pointer); begin if Self = nil then Exit; T := 0; D := 0; Rec.A := 0; end;
var I, J: Integer; H1, H2: Single; PA, PB: Pointer;
begin
  H1 := dep_0082E02C(P2);
  H2 := dep_0082E02C(P3);
  if Full then
    T := Sqr(R * 2)
  else
    T := Sqr(R * 2) * 2;
  if dep_0082EB4C(P2, P3) then
    for I := -R to R do
      for J := -R to R do begin
        PA := Pointer(Integer(P2) + I * 2);
        PB := Pointer(Integer(P3) + J * 2);
        D := Sqr(dep_0082E02C(PA) - H1) + Sqr(dep_0082E02C(PB) - H2);
        if not Full or (D <= T) then
          dep_00831410(PA, PB);
      end;
end;
end.

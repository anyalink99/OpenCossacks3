unit GB007970D8;
interface
type
TV3 = record X, Y, Z: Single; end;
TB = class(TObject)
  Pad0: array[0..$15-5] of Byte;
  F15: Boolean;
  Pad1: array[0..1] of Byte;
  Min: TV3;
  Max: TV3;
end;
TF = class(TObject)
  function dep_0084B714(const L, V: TV3; A: Single; var R1, R2: TV3): Byte;
end;
TP = class(TObject)
  Pad0: array[0..$10C-5] of Byte;
  F10C: TF;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TB;
  function sub_007970D8(P: TP; V1, V2: TV3; A: Single; var R: TV3): Byte;
end;
function dep_004A368C(const V: TV3; S: Single): TV3;
function dep_004A2338(const A, B: TV3): TV3;
implementation
function TF.dep_0084B714(const L, V: TV3; A: Single; var R1, R2: TV3): Byte; begin Result := 0; end;
function dep_004A368C(const V: TV3; S: Single): TV3; begin end;
function dep_004A2338(const A, B: TV3): TV3; begin end;
function TX.sub_007970D8(P: TP; V1, V2: TV3; A: Single; var R: TV3): Byte;
var C: Byte; R1, R2, L: TV3;
begin
  R := V1;
  L := V1;
  Result := 0;
  repeat
    C := P.F10C.dep_0084B714(L, V2, A, R1, R2);
    if C = 1 then begin
      R := R1;
      Result := 1;
      Break;
    end else if C = 2 then begin
      Result := 2;
      L := dep_004A2338(R2, dep_004A368C(V2, 0.005));
    end else
      R := L;
  until C = 0;
  if F20.F15 then begin
    if R.X < F20.Min.X then begin R.X := F20.Min.X; Result := 1; end;
    if R.Z < F20.Min.Z then begin R.Z := F20.Min.Z; Result := 1; end;
    if R.X > F20.Max.X then begin R.X := F20.Max.X; Result := 1; end;
    if R.Z > F20.Max.Z then begin R.Z := F20.Max.Z; Result := 1; end;
  end;
end;
end.

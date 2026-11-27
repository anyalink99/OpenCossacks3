unit GB007B2C40;
interface
type
TAffineVector = array[0..2] of Single;
TW = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TW;
  Pad1: array[0..$48-$18-1] of Byte;
  F48: TAffineVector;
  F54: TAffineVector;
  Pad2: array[0..$88-$60-1] of Byte;
  F88: Single;
  F8C: Single;
  procedure sub_007B2C40(var P1, P2, P3, P4: TAffineVector);
end;
function dep_004A3C30(const V: TAffineVector; A: Single): TAffineVector;
function dep_004A3308(const V: TAffineVector): TAffineVector;
function dep_004A368C(const V: TAffineVector; S: Single): TAffineVector;
function dep_004A2338(const A, B: TAffineVector): TAffineVector;
function dep_004A2504(const A, B: TAffineVector): TAffineVector;
implementation
function dep_004A3C30(const V: TAffineVector; A: Single): TAffineVector; begin end;
function dep_004A3308(const V: TAffineVector): TAffineVector; begin end;
function dep_004A368C(const V: TAffineVector; S: Single): TAffineVector; begin end;
function dep_004A2338(const A, B: TAffineVector): TAffineVector; begin end;
function dep_004A2504(const A, B: TAffineVector): TAffineVector; begin end;
procedure TX.sub_007B2C40(var P1, P2, P3, P4: TAffineVector);
var W, H: Single; X1, Y1, Y2, X2: Integer; Dir, Pos, L, R: TAffineVector;
begin
  while False and ((@P1 = nil) or (@P2 = nil)) do ;
  Dir := F54;
  Pos := F48;
  L := dep_004A3308(dep_004A3C30(Dir, Pi / 2));
  R := dep_004A3308(dep_004A3C30(Dir, -Pi / 2));
  X1 := F14.F3C;
  Y1 := F14.F40;
  Y2 := F14.F48;
  X2 := F14.F44;
  W := (X1 + Y1) / 2;
  H := (Y2 + X2) / 2;
  P1 := dep_004A2338(dep_004A2338(Pos, dep_004A368C(Dir, (1.1 + H) * F8C)), dep_004A368C(L, W * F88));
  P2 := dep_004A2338(dep_004A2338(Pos, dep_004A368C(Dir, (1.1 + H) * F8C)), dep_004A368C(R, W * F88));
  P3 := dep_004A2338(dep_004A2504(Pos, dep_004A368C(Dir, (H + 1) * F8C)), dep_004A368C(R, W * F88));
  P4 := dep_004A2338(dep_004A2504(Pos, dep_004A368C(Dir, (H + 1) * F8C)), dep_004A368C(L, W * F88));
end;
end.

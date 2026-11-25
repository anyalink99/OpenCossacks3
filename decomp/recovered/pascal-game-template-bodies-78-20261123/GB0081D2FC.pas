unit GB0081D2FC;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TBox = array[0..3] of TVec3;
TX = class(TObject)
  procedure sub_0081D2FC(const V: TBox; var Y: Single; var X: Single);
end;
var dep_008FC428: ^Single;
function dep_004A6BEC(A, B: Single): Single;
function dep_004A6B7C(A, B: Single): Single;
function dep_004A6C14(A, B: Extended): Single;
implementation
function dep_004A6BEC(A, B: Single): Single; begin end;
function dep_004A6B7C(A, B: Single): Single; begin end;
function dep_004A6C14(A, B: Extended): Single; begin end;
procedure TX.sub_0081D2FC(const V: TBox; var Y: Single; var X: Single);
var
  MaxX, MaxZ, MinX, MinZ, SX, SZ: Single;
  Q: PVec3;
  I: Integer;
begin
  MinX := -3.4E38;
  MaxX := 3.4E38;
  MinZ := -3.4E38;
  MaxZ := 3.4E38;
  for I := 0 to 3 do
  begin
    MinX := dep_004A6BEC(MinX, V[I].X);
    MinZ := dep_004A6BEC(MinZ, V[I].Z);
    MaxX := dep_004A6B7C(MaxX, V[I].X);
    MaxZ := dep_004A6B7C(MaxZ, V[I].Z);
  end;
  MinX := dep_004A6C14(Abs(MinX), Abs(MaxX));
  MinZ := dep_004A6C14(Abs(MinZ), Abs(MaxZ));
  SX := MinX;
  SZ := MinZ;
  if SZ > dep_008FC428^ then
    X := X * SZ;
  if SX > dep_008FC428^ then
    Y := Y * SX;
end;
end.

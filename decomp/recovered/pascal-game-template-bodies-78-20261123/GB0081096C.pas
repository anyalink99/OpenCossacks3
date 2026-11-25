unit GB0081096C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TBox = array[0..3] of TVec3;
TC8 = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_0082EE7C(X, Y: Integer): Single;
  function dep_0082EEE4(X, Y: Integer): Single;
end;
TX = class(TObject)
  Pad0: array[0..$C8-$4-1] of Byte;
  FC8: TC8;
  Pad1: array[0..$D4-$CC-1] of Byte;
  FD4: Integer;
  FD8: Integer;
  procedure sub_0081096C(var MinH, MaxH: Single; const Box: TBox);
end;
function dep_004A6AA0(X: Single): Integer;
function dep_004A6A6C(X: Single): Integer;
implementation
function TC8.dep_0082EE7C(X, Y: Integer): Single; begin end;
function TC8.dep_0082EEE4(X, Y: Integer): Single; begin end;
function dep_004A6AA0(X: Single): Integer; begin end;
function dep_004A6A6C(X: Single): Integer; begin end;
procedure TX.sub_0081096C(var MinH, MaxH: Single; const Box: TBox);
var
  MaxX, MinZ, MaxZ, X, Z: Integer;
  MinX, A, B: Integer;
begin
  MinX := MinX;
  MaxX := -MaxInt;
  MaxZ := -MaxInt;
  MinX := MaxInt;
  MinZ := MaxInt;
  for X := 0 to 3 do
  begin
    if MinX > dep_004A6AA0(Box[X].X / FC8.FC) then
      MinX := dep_004A6AA0(Box[X].X / FC8.FC);
    if dep_004A6AA0(Box[X].Z / FC8.FC) < MinZ then
      MinZ := dep_004A6AA0(Box[X].Z / FC8.FC);
    if dep_004A6A6C(Box[X].X / FC8.FC) > MaxX then
      MaxX := dep_004A6A6C(Box[X].X / FC8.FC);
    if dep_004A6A6C(Box[X].Z / FC8.FC) > MaxZ then
      MaxZ := dep_004A6A6C(Box[X].Z / FC8.FC);
  end;
  MinH := 3.4E38;
  MaxH := -3.4E38;
  for X := MinX to MaxX do
    for Z := MinZ to MaxZ do
    begin
      A := FD4 div 2 div FC8.FC + X;
      B := FD8 div 2 div FC8.FC - Z;
      if FC8.dep_0082EE7C(A, B) < MinH then
        MinH := FC8.dep_0082EE7C(A, B);
      if FC8.dep_0082EEE4(A, B) > MaxH then
        MaxH := FC8.dep_0082EEE4(A, B);
    end;
end;
end.

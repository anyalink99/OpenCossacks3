unit GB0071EE14;
interface
type
TCell = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Single;
  F20: Single;
end;
TCellRow = array[0..0] of TCell;
PCellRow = ^TCellRow;
TCellGrid = array[0..0] of PCellRow;
PCellGrid = ^TCellGrid;
TSRow = array[0..0] of Single;
PSRow = ^TSRow;
TSGrid = array[0..0] of PSRow;
PSGrid = ^TSGrid;
TF4 = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: Integer;
  F5C: Integer;
  F60: Integer;
end;
TX = class(TObject)
  F4: TF4;
  Pad0: array[0..23] of Byte;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  Pad1: array[0..79] of Byte;
  F7C: array of array of Single;
  F80: array of array of Single;
  Pad2: array[0..7] of Byte;
  F8C: PCellGrid;
  procedure sub_0071EE14(W, H: Integer);
end;
function dep_00439FEC(X: Extended): Integer;
implementation
function dep_00439FEC(X: Extended): Integer; begin Result := 0; end;
procedure TX.sub_0071EE14(W, H: Integer);
var I, J, A, B: Integer; C1, C2: Single;
begin
  for I := 0 to W do
    for J := 0 to H do
      if (I <= F20 + F28) and (J <= F24 + F28) then begin
        A := dep_00439FEC(I / (W / F4.F58)) + F4.F5C;
        B := dep_00439FEC(J / (H / F4.F58)) + F4.F5C;
        if F4.F60 < A then A := F4.F60;
        if B > F4.F60 then B := F4.F60;
        C1 := F8C^[A]^[B].F1C;
        C2 := F8C^[A]^[B].F20;
        F7C[I][J] := C1 * F7C[I][J] + C2 * F80[I][J];
      end;
end;
end.

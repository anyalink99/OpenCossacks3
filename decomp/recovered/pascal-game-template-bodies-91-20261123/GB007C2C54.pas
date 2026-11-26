unit GB007C2C54;
interface
type
TCell = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV007C2C54 = class(TObject)
  F4: array of array of TCell;
  Pad0: array[0..11] of Byte;
  F14: Integer;
  F18: Integer;
  Pad1: array[0..39] of Byte;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  procedure sub_007C2C54;
end;
function dep_007C0438(A, B: Integer): Integer;
implementation
function dep_007C0438(A, B: Integer): Integer; begin Result := 0; end;
procedure TV007C2C54.sub_007C2C54;
var M, X, Y, Z: Integer;
begin
  M := F18 div 2;
  F48 := M;
  F44 := M;
  for X := F14 - 1 downto 0 do begin
    Y := M;
    repeat
      if F4[Y][X] = nil then begin
        for Z := Y - 1 downto 0 do
          if F4[Z][X] <> nil then begin
            if Z < F48 then F48 := Z;
            F4[Y][X] := F4[Z][X];
            F4[Y][X].FC := dep_007C0438(X, Y);
            F4[Z][X] := nil;
            Break;
          end;
      end else if Y < F48 then F48 := Y;
      Dec(Y);
    until Y <= 0;
    if F4[0][X] <> nil then F48 := 0;
    Y := M;
    repeat
      if F4[Y][X] = nil then begin
        for Z := Y + 1 to F18 - 1 do
          if F4[Z][X] <> nil then begin
            if Z > F44 then F44 := Z;
            F4[Y][X] := F4[Z][X];
            F4[Y][X].FC := dep_007C0438(X, Y);
            F4[Z][X] := nil;
            Break;
          end;
      end else if Y > F44 then F44 := Y;
      Inc(Y);
    until Y >= F18;
    if F4[F18 - 1][X] <> nil then F44 := F18 - 1;
  end;
  F4C := -1;
  F50 := -1;
  F54 := -1;
  F58 := -1;
end;
end.

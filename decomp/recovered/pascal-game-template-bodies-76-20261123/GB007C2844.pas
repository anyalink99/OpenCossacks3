unit GB007C2844;
interface
type
TCell = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
end;
TRow = array of TCell;
TX = class(TObject)
  F4: array of TRow;
  Pad0: array[0..$14-$8-1] of Byte;
  F14: Integer;
  F18: Integer;
  Pad1: array[0..$3C-$1C-1] of Byte;
  F3C: Integer;
  F40: Integer;
  Pad2: array[0..$4C-$44-1] of Byte;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  procedure sub_007C2844;
end;
function dep_007C0438(X, Y: Integer): Integer;
implementation
function dep_007C0438(X, Y: Integer): Integer; begin end;
procedure TX.sub_007C2844;
var Mid, Y, X, I: Integer;
begin
  Mid := F14 div 2;
  F3C := Mid;
  F40 := Mid;
  for Y := F18 - 1 downto 0 do
  begin
    X := Mid;
    repeat
      if F4[Y][X] = nil then
      begin
        for I := X - 1 downto 0 do
          if F4[Y][I] <> nil then
          begin
            if I < F3C then F3C := I;
            F4[Y][X] := F4[Y][I];
            F4[Y][X].FC := dep_007C0438(X, Y);
            F4[Y][I] := nil;
            Break;
          end;
      end
      else if X < F3C then F3C := X;
      Dec(X);
    until X <= 0;
    if F4[Y][0] <> nil then F3C := 0;
    X := Mid;
    repeat
      if F4[Y][X] = nil then
      begin
        for I := X + 1 to F14 - 1 do
          if F4[Y][I] <> nil then
          begin
            if I > F40 then F40 := I;
            F4[Y][X] := F4[Y][I];
            F4[Y][X].FC := dep_007C0438(X, Y);
            F4[Y][I] := nil;
            Break;
          end;
      end
      else if X > F40 then F40 := X;
      Inc(X);
    until X >= F14;
    if F4[Y][F14 - 1] <> nil then F40 := F14 - 1;
  end;
  F4C := -1;
  F50 := -1;
  F54 := -1;
  F58 := -1;
end;
end.

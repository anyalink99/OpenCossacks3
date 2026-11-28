unit GB00768824;
interface
type
TR = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
end;
TO1 = class(TObject)
  Pad0: array[0..$98-$4-1] of Byte;
  F98: TR;
end;
TC007C3160 = class(TObject)
end;
TIt = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TObject;
end;
TOArr = array[0..1000] of TO1;
TIArr = array[0..1000] of TIt;
TL34 = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: ^TOArr;
  FC: Integer;
end;
TL = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: ^TIArr;
  FC: Integer;
end;
function dep_00766CC0(X, Y, L, T, R, B: Integer): Boolean;
type
TM = class(TObject)
  function dep_008222C8(X, Y: Integer): TL;
end;
TX = class(TObject)
  Pad0: array[0..$14-$4-1] of Byte;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: TL34;
  function dep_00766D24: TM;
  procedure dep_007684C4(O: TObject);
  procedure dep_00767FDC;
  function dep_007684F8(O: TObject): Boolean;
  function dep_0076805C(I: Integer): Boolean;
  function dep_00767FF8(O: TObject; B: Boolean): Boolean;
  procedure dep_00768490(O: TObject);
  procedure sub_00768824(B1, B2: Boolean);
end;
implementation
function TM.dep_008222C8(X, Y: Integer): TL; begin end;
function TX.dep_00766D24: TM; begin end;
procedure TX.dep_007684C4(O: TObject); begin end;
procedure TX.dep_00767FDC; begin end;
function TX.dep_007684F8(O: TObject): Boolean; begin end;
function TX.dep_0076805C(I: Integer): Boolean; begin end;
function TX.dep_00767FF8(O: TObject; B: Boolean): Boolean; begin end;
procedure TX.dep_00768490(O: TObject); begin end;
function dep_00766CC0(X, Y, L, T, R, B: Integer): Boolean; begin Result := False; end;
procedure TX.sub_00768824(B1, B2: Boolean);
var
  Hit: Boolean;
  L: TL;
  X, Y: Integer;
  I, J: Integer;
  O: TO1;
  It: TIt;
  R: TR;
begin
  while False and (@Hit = nil) do ;
  if (dep_00766D24 <> nil) and (F14 <= F1C) and (F18 <= F20) then
  begin
    if B1 then
    begin
      if B2 then
        for I := 0 to F34.FC - 1 do
          dep_007684C4(F34.F8^[I]);
      dep_00767FDC;
    end
    else
      for I := F34.FC - 1 downto 0 do
      begin
        O := F34.F8^[I];
        O := O;
        O := O;
        R := O.F98;
        Hit := dep_00766CC0(R.F18, R.F1C, F24 * 1, F28, F2C, F30) or
               dep_00766CC0(R.F20, R.F1C, F24 * 1, F28, F2C, F30) or
               dep_00766CC0(R.F20, R.F24, F24 * 1, F28, F2C, F30) or
               dep_00766CC0(R.F18, R.F24, F24 * 1, F28, F2C, F30);
        if (not Hit or not dep_007684F8(R)) and dep_0076805C(I) and B2 then
          dep_007684C4(O);
      end;
    for Y := F28 to F30 do
      for X := F24 to F2C do
      begin
        L := dep_00766D24.dep_008222C8(X, Y);
        for J := 0 to L.FC - 1 do
        begin
          It := L.F8^[J];
          if (It.FC is TC007C3160) and dep_007684F8(It) and dep_00767FF8(It.FC, True) and B2 then
            dep_00768490(It.FC);
        end;
      end;
  end;
end;
end.

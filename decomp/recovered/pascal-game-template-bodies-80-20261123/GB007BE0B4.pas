unit GB007BE0B4;
interface
type
TItem = class(TObject)
  function dep_007C7DB8: AnsiString;
end;
TArr = array[0..1000] of TItem;
PArr = ^TArr;
T10 = class(TObject)
  F4: Integer;
  F8: PArr;
end;
TX = class(TObject)
  Pad0: array[0..$10-4-1] of Byte;
  F10: T10;
  function dep_007B1F4C: Integer;
  function sub_007BE0B4(S: AnsiString): Boolean;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TItem.dep_007C7DB8: AnsiString; begin end;
function TX.dep_007B1F4C: Integer; begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin end;
function TX.sub_007BE0B4(S: AnsiString): Boolean;
var SA: Pointer absolute S; RA: Boolean absolute Result; I: Integer;
begin
  RA := False;
  for I := 0 to dep_007B1F4C - 1 do
    if dep_0040BE30(S, F10.F8^[I].dep_007C7DB8) then
    begin
      RA := True;
      Break;
    end;
end;
end.

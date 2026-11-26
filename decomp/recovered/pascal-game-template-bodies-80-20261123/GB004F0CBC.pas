unit GB004F0CBC;
interface
type
TIt = class(TObject)
  Pad0: array[0..$10-4-1] of Byte;
  F10: AnsiString;
  F14: Integer;
  procedure dep_004F08F8(B: Boolean);
end;
TG = class(TObject)
  function dep_004F076C(const S: AnsiString): Integer;
end;
TX = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00425DE4(I: Integer): TIt;
  procedure sub_004F0CBC(const Name: AnsiString; var Index: Integer; var Item: TIt);
end;
var dep_004E8D80: TG;
implementation
procedure TIt.dep_004F08F8(B: Boolean); begin end;
function TG.dep_004F076C(const S: AnsiString): Integer; begin Result := 0; end;
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_00425DE4(I: Integer): TIt; begin Result := nil; end;
procedure TX.sub_004F0CBC(const Name: AnsiString; var Index: Integer; var Item: TIt);
var H, I: Integer; It: TIt;
begin
  H := dep_004E8D80.dep_004F076C(Name);
  for I := 0 to dep_00425DDC - 1 do
  begin
    It := dep_00425DE4(I);
    if (It.F14 = H) and (It.F10 = Name) then
    begin
      Index := I;
      Item := It;
      Item.dep_004F08F8(True);
      Exit;
    end;
  end;
  Index := -1;
  Item := nil;
end;
end.

//706C68 51 @Outer
unit GB00706C68;
interface
type
TOb = class
  Pad: array[0..$17] of Byte;
  F1C: AnsiString;
end;
TL = class
  function dep_0051FC74(const S: AnsiString): TOb;
end;
procedure Outer;
implementation
function dep_00848484(const S: AnsiString): Boolean; begin Result := False; end;
function TL.dep_0051FC74(const S: AnsiString): TOb; begin Result := nil; end;
procedure Outer;
var L: TL;
  procedure sub_00706C68(var S: AnsiString);
  var O: TOb;
  begin
    if not dep_00848484(S) then
    begin
      O := L.dep_0051FC74(S);
      if O <> nil then S := O.F1C;
    end;
  end;
var S: AnsiString;
begin
  L := nil;
  sub_00706C68(S);
end;
end.

unit GB00576144;
interface
type
TW2 = class(TObject) end;
TW0 = class(TObject)
  function dep_008959F8(const Name: AnsiString): TW0;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TW2;
end;
TY = class(TObject)
  procedure dep_00575D94(P: TW2);
end;
TX = class(TObject)
  procedure dep_00576124;
  function dep_005760F8: TY;
  procedure sub_00576144(P: TW0);
end;
implementation
function TW0.dep_008959F8(const Name: AnsiString): TW0; begin Result := nil; end;
function TW0.dep_008959B0: Integer; begin Result := 0; end;
function TW0.dep_00895D5C(I: Integer): TW2; begin Result := nil; end;
procedure TY.dep_00575D94(P: TW2); begin end;
procedure TX.dep_00576124; begin end;
function TX.dep_005760F8: TY; begin Result := nil; end;
procedure TX.sub_00576144(P: TW0);
var L: TW0; I: Integer; T: TW2;
begin
  dep_00576124;
  L := P.dep_008959F8('objects');
  if L <> nil then
    for I := 0 to L.dep_008959B0 - 1 do
    begin T := L.dep_00895D5C(I); dep_005760F8.dep_00575D94(T); end;
end;
end.

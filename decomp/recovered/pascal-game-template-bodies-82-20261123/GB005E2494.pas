unit GB005E2494;
interface
type
TE = class(TObject)
  procedure dep_005E1730;
end;
TL = class(TObject)
  function dep_005E19B0: Integer;
  function dep_005E1A18(I: Integer): TE;
end;
TX = class(TObject)
  F4: Integer;
  F8: TL;
  Pad0: array[0..$30-$C-1] of Byte;
  F30: Pointer;
  procedure dep_005E2470(P: TObject; B: Byte);
  procedure sub_005E2494;
end;
implementation
procedure TE.dep_005E1730; begin end;
function TL.dep_005E19B0: Integer; begin Result := 0; end;
function TL.dep_005E1A18(I: Integer): TE; begin Result := nil; end;
procedure TX.dep_005E2470(P: TObject; B: Byte); begin end;
procedure TX.sub_005E2494;
var I: Integer;
begin
  if F30 <> nil then dep_005E2470(TObject(F30), 2);
  for I := F8.dep_005E19B0 - 1 downto 0 do
    F8.dep_005E1A18(I).dep_005E1730;
end;
end.

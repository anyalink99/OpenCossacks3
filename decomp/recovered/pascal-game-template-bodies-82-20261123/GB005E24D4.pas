unit GB005E24D4;
interface
type
TI = class(TObject)
  procedure dep_005E1718;
end;
TL = class(TObject)
  function dep_005E19B0: Integer;
  function dep_005E1A18(I: Integer): TI;
end;
TX = class(TObject)
  F4: Integer;
  F8: TL;
  Pad0: array[0..$34-$C-1] of Byte;
  F34: Pointer;
  procedure dep_005E2470(P: TObject; B: Boolean);
  procedure sub_005E24D4;
end;
implementation
procedure TI.dep_005E1718; begin end;
function TL.dep_005E19B0: Integer; begin Result := 0; end;
function TL.dep_005E1A18(I: Integer): TI; begin Result := nil; end;
procedure TX.dep_005E2470(P: TObject; B: Boolean); begin end;
procedure TX.sub_005E24D4;
var I: Integer;
begin
  if F34 <> nil then dep_005E2470(TObject(F34), True);
  for I := F8.dep_005E19B0 - 1 downto 0 do
    F8.dep_005E1A18(I).dep_005E1718;
end;
end.

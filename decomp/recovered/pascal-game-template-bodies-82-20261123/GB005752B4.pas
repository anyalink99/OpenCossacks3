unit GB005752B4;
interface
type
TI = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
end;
TL = class(TObject)
  function dep_00574A00: Integer;
  function dep_00574A14(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$E4-5] of Byte;
  FE4: TL;
  function sub_005752B4(V: Single): Integer;
end;
implementation
function TL.dep_00574A00: Integer; begin Result := 0; end;
function TL.dep_00574A14(I: Integer): TI; begin Result := nil; end;
function TX.sub_005752B4(V: Single): Integer;
var I: Integer;
begin
  Result := FE4.dep_00574A00 - 1;
  for I := FE4.dep_00574A00 - 1 downto 0 do
    if FE4.dep_00574A14(I).FC <= V then begin
      Result := I;
      Break;
    end;
end;
end.

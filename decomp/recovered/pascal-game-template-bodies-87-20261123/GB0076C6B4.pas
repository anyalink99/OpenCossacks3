unit GB0076C6B4;
interface
type
TX = class(TObject)
  Pad0: array[0..$2A0-5] of Byte;
  F2A0: Integer;
  Pad1: array[0..$2AC-$2A4-1] of Byte;
  F2AC: Integer;
  F2B0, F2B4, F2B8, F2BC: TObject;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TObject;
  procedure M;
end;
implementation
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TObject; begin Result := nil; end;
procedure TX.M;
var I: Integer; O: TObject;
begin
  F2A0 := 0;
  F2AC := 0;
  for I := dep_004C9D90 - 1 downto 0 do begin
    O := dep_004C9D70(I);
    if (O <> F2B0) and (O <> F2B4) and (O <> F2B8) and (O <> F2BC) then O.Free;
  end;
end;
end.

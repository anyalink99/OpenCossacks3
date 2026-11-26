unit GB00864544;
interface
type
TI = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
end;
TX = class(TObject)
  function dep_00863B54: Integer;
  function dep_00863AA0(I: Integer): TI;
  function sub_00864544: Boolean;
end;
implementation
function TX.dep_00863B54: Integer; begin Result := 0; end;
function TX.dep_00863AA0(I: Integer): TI; begin Result := nil; end;
function TX.sub_00864544: Boolean;
var I: Integer;
begin
  Result := False;
  for I := dep_00863B54 - 1 downto 0 do
    if dep_00863AA0(I).F18 then begin
      Result := True;
      Break;
    end;
end;
end.

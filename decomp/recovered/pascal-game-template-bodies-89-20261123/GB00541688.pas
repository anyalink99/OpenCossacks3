unit GB00541688;
interface
type
TI = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TIArr = array[0..0] of TI;
PIArr = ^TIArr;
TL = class(TObject)
  F4: Integer;
  F8: PIArr;
  FC: Integer;
end;
TX = class(TObject)
  F4: TL;
  function sub_00541688(V: Integer): TI;
end;
implementation
function TX.sub_00541688(V: Integer): TI;
var I: Integer;
begin
  for I := F4.FC - 1 downto 0 do begin
    Result := F4.F8^[I];
    if V = Result.F8 then Exit;
  end;
  Result := nil;
end;
end.

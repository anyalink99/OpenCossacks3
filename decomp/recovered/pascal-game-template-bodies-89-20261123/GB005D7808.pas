unit GB005D7808;
interface
type
TI = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Pointer;
end;
TX = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00425DE4(I: Integer): TI;
  function sub_005D7808(P: Pointer): TI;
end;
implementation
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_00425DE4(I: Integer): TI; begin Result := nil; end;
function TX.sub_005D7808(P: Pointer): TI;
var I: Integer;
begin
  for I := dep_00425DDC - 1 downto 0 do begin
    Result := dep_00425DE4(I);
    if Result.F14 = P then Exit;
  end;
  Result := nil;
end;
end.

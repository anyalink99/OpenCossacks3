unit GB0052E9A8;
interface
type
TI = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Pointer;
end;
TX = class(TObject)
  function dep_0052E9EC: Integer;
  function dep_0052E9D8(I: Integer): TI;
  function sub_0052E9A8(P: Pointer): TI;
end;
implementation
function TX.dep_0052E9EC: Integer; begin Result := 0; end;
function TX.dep_0052E9D8(I: Integer): TI; begin Result := nil; end;
function TX.sub_0052E9A8(P: Pointer): TI;
var I: Integer;
begin
  for I := dep_0052E9EC - 1 downto 0 do begin
    Result := dep_0052E9D8(I);
    if Result.F10 = P then Exit;
  end;
  Result := nil;
end;
end.

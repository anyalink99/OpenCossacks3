unit GB005BAAB0;
interface
type
TI = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Pointer;
end;
TX = class(TObject)
  function dep_005BAAA8: Integer;
  function dep_005BAA84(I: Integer): TI;
  function sub_005BAAB0(P: Pointer): TI;
end;
implementation
function TX.dep_005BAAA8: Integer; begin Result := 0; end;
function TX.dep_005BAA84(I: Integer): TI; begin Result := nil; end;
function TX.sub_005BAAB0(P: Pointer): TI;
var I: Integer;
begin
  for I := dep_005BAAA8 - 1 downto 0 do begin
    Result := dep_005BAA84(I);
    if Result.F1C = P then Exit;
  end;
  Result := nil;
end;
end.

unit GB00893154;
interface
type
TY = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Pointer;
end;
TX = class(TObject)
  F4: Pointer;
  Pad0: array[0..$1C-9] of Byte;
  F1C: TY;
  function M: Boolean;
end;
function dep_00405A04(A, B: Pointer): Integer;
implementation
function dep_00405A04(A, B: Pointer): Integer; begin Result := 0; end;
function TX.M: Boolean;
begin
  Result := dep_00405A04(F1C.F1C, F4) = 1;
end;
end.

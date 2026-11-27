unit GB005F4B5C;
interface
type
TP = class(TObject)
  procedure M(A: Byte; B: Integer; C: Integer); virtual;
end;
TX = class(TP)
  Pad0: array[0..$294-5] of Byte;
  F294: Integer;
  function dep_005F4BB8(C: Integer): Integer;
  procedure M(A: Byte; B: Integer; C: Integer); override;
end;
implementation
procedure TP.M(A: Byte; B: Integer; C: Integer); begin end;
function TX.dep_005F4BB8(C: Integer): Integer; begin Result := 0; end;
procedure TX.M(A: Byte; B: Integer; C: Integer);
begin
  F294 := dep_005F4BB8(C);
  B := B; C := C; Self := Self;
  inherited M(A, B, C);
end;
end.

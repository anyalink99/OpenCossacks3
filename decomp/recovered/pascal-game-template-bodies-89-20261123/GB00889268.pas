unit GB00889268;
interface
type
TL = class(TObject)
  function dep_00424DAC(P: Pointer): Integer;
  function dep_00424BA4(P: Pointer): Integer;
end;
TX = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: TL;
  procedure sub_00889268(P: Pointer);
end;
implementation
function TL.dep_00424DAC(P: Pointer): Integer; begin Result := 0; end;
function TL.dep_00424BA4(P: Pointer): Integer; begin Result := 0; end;
procedure TX.sub_00889268(P: Pointer);
begin
  if F54.dep_00424DAC(P) = -1 then F54.dep_00424BA4(P);
end;
end.

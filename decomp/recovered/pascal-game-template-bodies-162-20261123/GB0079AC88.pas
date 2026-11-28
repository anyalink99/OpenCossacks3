unit GB0079AC88;
interface
type
TB = class(TObject)
  Pad4: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): Pointer;
end;
TX = class(TB)
  function M(I: Integer): Pointer;
end;
implementation
function TB.dep_0089DF30(I: Integer): Pointer; begin Result := nil; end;
function TX.M(I: Integer): Pointer;
begin
  repeat
  Self := Self;
  if (I >= 0) and (I < FC) then Result := dep_0089DF30(I) else Result := nil;
  until True;
end;
end.

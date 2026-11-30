unit GK0079AC88a;
interface
type
TItem = class(TObject) end;
TB = class(TObject)
  Pad4: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
end;
TX = class(TB)
  function M(I: Integer): TItem;
end;
implementation
function TB.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
function TX.M(I: Integer): TItem;
begin
  if (I >= 0) and (I < FC) then Result := TItem(dep_0089DF30(I)) else Result := nil;
end;
end.

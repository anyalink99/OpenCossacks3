unit GB00617E14_R2;
interface
type
TListItem = class(TObject) end;
TL = class(TObject)
  Pad: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): Pointer;
end;
TX = class(TObject)
  F4: TL;
  function sub_00617E14(I: Integer): TListItem;
end;
implementation
function TL.dep_0089DF30(I: Integer): Pointer; begin Result := nil; end;
function TX.sub_00617E14(I: Integer): TListItem;
begin
  if (I >= 0) and (I < F4.FC) then Result := TListItem(F4.dep_0089DF30(I)) else Result := nil;
end;
end.

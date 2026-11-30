unit GB0079AB64_R2;
//va=79AB64
//size=29
//sym=TX.sub_0079AB64
//keep=@TX.sub_0079AB64
interface
type
TListItem = class(TObject) end;
TL = class(TObject)
  function dep_0089DF30(I: Integer): Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: Integer;
  F44: TL;
  function sub_0079AB64(I: Integer): TListItem;
end;
implementation
function TL.dep_0089DF30(I: Integer): Pointer; begin Result := nil; end;
function TX.sub_0079AB64(I: Integer): TListItem;
begin
  if I < F40 then Result := TListItem(F44.dep_0089DF30(I)) else Result := nil;
end;
end.

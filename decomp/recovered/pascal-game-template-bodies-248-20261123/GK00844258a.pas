unit GK00844258a;
interface
type
TItem = class(TObject) end;
TL = class(TObject)
  F4, F8, FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
end;
TX = class(TObject)
  F4, F8: Integer;
  FC: TL;
  function sub_00844258(I: Integer): TItem;
end;
implementation
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
function TX.sub_00844258(I: Integer): TItem;
begin
  if (I >= 0) and (I < FC.FC) then
    Result := TItem(FC.dep_0089DF30(I))
  else
    Result := nil;
end;
end.

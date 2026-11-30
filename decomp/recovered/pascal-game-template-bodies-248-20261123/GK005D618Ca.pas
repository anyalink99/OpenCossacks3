unit GK005D618Ca;
interface
type
TItem = class(TObject) end;
TL = class(TObject)
  F4, F8, FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
end;
TX = class(TObject)
  F4: TL;
  function sub_005D618C(I: Integer): TItem;
end;
implementation
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
function TX.sub_005D618C(I: Integer): TItem;
begin
  if (I >= 0) and (I < F4.FC) then
    Result := TItem(F4.dep_0089DF30(I))
  else
    Result := nil;
end;
end.

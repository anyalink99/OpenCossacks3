unit GK0085A834a;
interface
type
TItem = class(TObject) end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
end;
TV0085A834 = class(TObject)
  F4: TL;
  function GetItem(I: Integer): TItem;
end;
implementation
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
function TV0085A834.GetItem(I: Integer): TItem;
begin
  if (I >= 0) and (I < F4.FC) then
    Result := TItem(F4.dep_0089DF30(I))
  else
    Result := nil;
end;
end.

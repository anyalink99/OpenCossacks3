unit GK005BAAE0a;
interface
type
TItem = class(TObject) end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
end;
TV005BAAE0 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TL;
  function GetItem(I: Integer): TItem;
end;
implementation
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
function TV005BAAE0.GetItem(I: Integer): TItem;
begin
  if (I >= 0) and (I < F18.FC) then
    Result := TItem(F18.dep_0089DF30(I))
  else
    Result := nil;
end;
end.

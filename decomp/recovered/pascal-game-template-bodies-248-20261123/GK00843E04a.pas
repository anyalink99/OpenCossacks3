unit GK00843E04a;
interface
type
TItem = class(TObject) end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
end;
TV00843E04 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  function GetItem(I: Integer): TItem;
end;
implementation
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
function TV00843E04.GetItem(I: Integer): TItem;
begin
  if (I >= 0) and (I < FC.FC) then
    Result := TItem(FC.dep_0089DF30(I))
  else
    Result := nil;
end;
end.

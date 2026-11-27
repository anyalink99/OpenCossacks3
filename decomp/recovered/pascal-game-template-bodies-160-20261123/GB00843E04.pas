unit GB00843E04;
interface
type
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
end;
TV00843E04 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  function GetItem(I: Integer): TObject;
end;
implementation
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
function TV00843E04.GetItem(I: Integer): TObject;
begin
  repeat
  Self := Self;
  if (I >= 0) and (I < FC.FC) then
    Result := FC.dep_0089DF30(I)
  else
    Result := nil;
  until True;
end;
end.

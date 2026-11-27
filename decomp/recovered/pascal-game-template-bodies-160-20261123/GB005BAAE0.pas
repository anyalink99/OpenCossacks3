unit GB005BAAE0;
interface
type
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
end;
TV005BAAE0 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TL;
  function GetItem(I: Integer): TObject;
end;
implementation
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
function TV005BAAE0.GetItem(I: Integer): TObject;
begin
  repeat
  Self := Self;
  if (I >= 0) and (I < F18.FC) then
    Result := F18.dep_0089DF30(I)
  else
    Result := nil;
  until True;
end;
end.

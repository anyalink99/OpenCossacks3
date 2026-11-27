unit GB0085A834;
interface
type
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
end;
TV0085A834 = class(TObject)
  F4: TL;
  function GetItem(I: Integer): TObject;
end;
implementation
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
function TV0085A834.GetItem(I: Integer): TObject;
begin
  repeat
  Self := Self;
  if (I >= 0) and (I < F4.FC) then
    Result := F4.dep_0089DF30(I)
  else
    Result := nil;
  until True;
end;
end.

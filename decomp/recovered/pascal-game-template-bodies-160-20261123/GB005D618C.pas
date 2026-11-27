unit GB005D618C;
interface
type
TL = class(TObject)
  F4, F8, FC: Integer;
  function dep_0089DF30(I: Integer): Pointer;
end;
TX = class(TObject)
  F4: TL;
  function sub_005D618C(I: Integer): Pointer;
end;
implementation
function TL.dep_0089DF30(I: Integer): Pointer; begin Result := nil; end;
function TX.sub_005D618C(I: Integer): Pointer;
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

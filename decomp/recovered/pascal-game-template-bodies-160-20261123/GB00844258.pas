unit GB00844258;
interface
type
TL = class(TObject)
  F4, F8, FC: Integer;
  function dep_0089DF30(I: Integer): Pointer;
end;
TX = class(TObject)
  F4, F8: Integer;
  FC: TL;
  function sub_00844258(I: Integer): Pointer;
end;
implementation
function TL.dep_0089DF30(I: Integer): Pointer; begin Result := nil; end;
function TX.sub_00844258(I: Integer): Pointer;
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

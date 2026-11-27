unit GB005E2750;
interface
type
TL = class(TObject)
  Pad0: array[0..$C-4-1] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): Pointer;
end;
TX = class(TObject)
  F4: TL;
  function sub_005E2750(I: Integer): Pointer;
end;
implementation
function TL.dep_0089DF30(I: Integer): Pointer; begin Result := nil; end;
function TX.sub_005E2750(I: Integer): Pointer;
begin
  if (I >= 0) and (I < F4.FC) then
    Result := TObject(F4.dep_0089DF30(I))
  else
    Result := nil;
end;
end.

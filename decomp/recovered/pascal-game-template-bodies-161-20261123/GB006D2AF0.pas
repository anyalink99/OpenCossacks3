unit GB006D2AF0;
interface
type
TL = class(TObject) F4: Integer; F8: Pointer; FC: Integer;
  function dep_0089DF30(I: Integer): Pointer;
end;
TX = class(TObject) Pad: array[0..24-5] of Byte; F18: TL;
  function sub_006D2AF0(I: Integer): Pointer;
end;
implementation
function TL.dep_0089DF30(I: Integer): Pointer; begin Result := nil; end;
function TX.sub_006D2AF0(I: Integer): Pointer;
begin
  if (I >= 0) and (I < F18.FC) then
    repeat Result := F18.dep_0089DF30(I) until True
  else
    Result := nil;
end;
end.

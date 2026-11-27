unit GB005F6178;
// sym: TX.sub_005F6178
interface
type
TL = class(TObject)
  F4, F8, FC: Integer;
  function dep_0089DF30(I: Cardinal; C: Integer): Pointer;
end;
TX = class(TObject)
  Pad: array[4..$2AF] of Byte;
  F2B0: TL;
  function sub_005F6178(I: Cardinal; C: Integer): Pointer;
end;
implementation
function TL.dep_0089DF30(I: Cardinal; C: Integer): Pointer; begin Result := nil; end;
function TX.sub_005F6178(I: Cardinal; C: Integer): Pointer;
begin
  if I < F2B0.FC then Result := F2B0.dep_0089DF30(I, C) else Result := nil;
end;
end.

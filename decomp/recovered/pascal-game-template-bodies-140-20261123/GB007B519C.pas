unit GB007B519C;
// sym: TX.sub_007B519C
interface
type
TL = class(TObject)
  F4, F8, FC: Integer;
  function dep_0089DF30(I: Cardinal; C: Integer): Pointer;
end;
TX = class(TObject)
  Pad: array[4..$17F] of Byte;
  F180: TL;
  function sub_007B519C(I: Cardinal; C: Integer): Pointer;
end;
implementation
function TL.dep_0089DF30(I: Cardinal; C: Integer): Pointer; begin Result := nil; end;
function TX.sub_007B519C(I: Cardinal; C: Integer): Pointer;
begin
  if I < F180.FC then Result := F180.dep_0089DF30(I, C) else Result := nil;
end;
end.

unit GB00743E24;
// sym: TX.sub_00743E24
interface
type
TL = class(TObject)
  F4, F8, FC: Integer;
  function dep_0089DF30(I: Cardinal; C: Integer): Pointer;
end;
TX = class(TObject)
  Pad: array[4..$9F] of Byte;
  FA0: TL;
  function sub_00743E24(I: Cardinal; C: Integer): Pointer;
end;
implementation
function TL.dep_0089DF30(I: Cardinal; C: Integer): Pointer; begin Result := nil; end;
function TX.sub_00743E24(I: Cardinal; C: Integer): Pointer;
begin
  if I < FA0.FC then Result := FA0.dep_0089DF30(I, C) else Result := nil;
end;
end.

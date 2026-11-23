unit GB007C32D4;
interface
type
TV007C32D4 = class;
TV007C32D4 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Integer;
  Pad1: array[0..27] of Byte;
  FC8: Integer;
  function sub_007C32D4: Boolean;
end;
implementation
function TV007C32D4.sub_007C32D4: Boolean;
begin
  if (FA8 = 0) or (FC8 = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.

unit GB00571A98;
interface
type
TV00571A98 = class;
TW00571A98_1 = class;
TV00571A98 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00571A98_1;
  function sub_00571A98: Boolean;
end;
TW00571A98_1 = class(TObject)
  Pad0: array[0..803] of Byte;
  F328: Byte;
end;
implementation
function TV00571A98.sub_00571A98: Boolean;
begin
  if (FC = nil) or (FC.F328 = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.

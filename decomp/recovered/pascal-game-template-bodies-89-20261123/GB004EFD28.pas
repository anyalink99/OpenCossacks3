//@TS.sub_004EFD28
unit GB004EFD28;
interface
type
TS = class;
TA = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18: TS;
end;
TS = class(TObject)
  Pad: array[0..$20-5] of Byte;
  F20: Byte;
  Pad2: array[$21..$43] of Byte;
  F44: TA;
  function sub_004EFD28: Boolean;
end;
implementation
function TS.sub_004EFD28: Boolean;
begin
  if F44 <> nil then Result := F44.F18.sub_004EFD28
  else Result := not (F20 in [0, 3, 4]);
end;
end.

//@TS.sub_0076B808
unit GB0076B808;
interface
type
TD00771524 = class(TObject)
  constructor dep_00771524(AOwner: TObject);
end;
TD00771524C = class of TD00771524;
TS = class(TObject)
  Pad: array[0..$3A8-5] of Byte;
  F3A8: TD00771524;
  function sub_0076B808: TD00771524;
end;
var dep_0076B6A4: TD00771524C;
implementation
constructor TD00771524.dep_00771524(AOwner: TObject); begin end;
function TS.sub_0076B808: TD00771524;
begin
  if F3A8 = nil then F3A8 := dep_0076B6A4.dep_00771524(Self);
  Result := F3A8;
end;
end.

//@TS.sub_008650E0
unit GB008650E0;
interface
type
TD004AA4E4 = class(TObject)
  Pad: array[0..$19-5] of Byte;
  F19: Boolean;
  constructor dep_004AA4E4;
end;
TD004AA4E4C = class of TD004AA4E4;
TS = class(TObject)
  Pad: array[0..$2C-5] of Byte;
  F2C: TD004AA4E4;
  function sub_008650E0: TD004AA4E4;
end;
var dep_004A8D5C: TD004AA4E4C;
implementation
constructor TD004AA4E4.dep_004AA4E4; begin end;
function TS.sub_008650E0: TD004AA4E4;
begin
  if F2C = nil then begin
    F2C := dep_004A8D5C.dep_004AA4E4;
    F2C.F19 := False;
  end;
  Result := F2C;
end;
end.

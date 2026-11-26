//@TS.sub_007EFA0C
unit GB007EFA0C;
interface
type
TD004AA0E0 = class(TObject)
  Pad: array[0..$19-5] of Byte;
  F19: Boolean;
  constructor dep_004AA0E0;
end;
TD004AA0E0C = class of TD004AA0E0;
TS = class(TObject)
  Pad: array[0..$1CC-5] of Byte;
  F1CC: TD004AA0E0;
  function sub_007EFA0C: TD004AA0E0;
end;
var dep_004A8AAC: TD004AA0E0C;
implementation
constructor TD004AA0E0.dep_004AA0E0; begin end;
function TS.sub_007EFA0C: TD004AA0E0;
begin
  if F1CC = nil then begin
    F1CC := dep_004A8AAC.dep_004AA0E0;
    F1CC.F19 := False;
  end;
  Result := F1CC;
end;
end.

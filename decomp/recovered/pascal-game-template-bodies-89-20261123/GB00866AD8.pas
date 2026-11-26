//@TS.sub_00866AD8
unit GB00866AD8;
interface
type
TD004AAB54 = class(TObject)
  Pad: array[0..$19-5] of Byte;
  F19: Boolean;
  constructor dep_004AAB54;
end;
TD004AAB54C = class of TD004AAB54;
TS = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TD004AAB54;
  function sub_00866AD8: TD004AAB54;
end;
var dep_004A90B4: TD004AAB54C;
implementation
constructor TD004AAB54.dep_004AAB54; begin end;
function TS.sub_00866AD8: TD004AAB54;
begin
  if FC = nil then begin
    FC := dep_004A90B4.dep_004AAB54;
    FC.F19 := False;
  end;
  Result := FC;
end;
end.

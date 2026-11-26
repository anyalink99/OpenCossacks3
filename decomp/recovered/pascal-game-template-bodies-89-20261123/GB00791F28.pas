//@TS.sub_00791F28
unit GB00791F28;
interface
type
TS = class(TObject)
  Pad: array[0..$8C-5] of Byte;
  F8C: Single;
  function dep_007B4F2C: Integer;
  function sub_00791F28: Single;
end;
implementation
function TS.dep_007B4F2C: Integer; begin Result := 0; end;
function TS.sub_00791F28: Single;
begin
  Result := dep_007B4F2C * F8C;
end;
end.

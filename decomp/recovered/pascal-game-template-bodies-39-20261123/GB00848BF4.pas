unit GB00848BF4;
interface
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TV00848BF4 = class;
TP00848BF4 = class(TObject) constructor Create; end;
TV00848BF4 = class(TP00848BF4)
  Pad0: array[0..31] of Byte;
  F24: TD00404544;
  F28: TD00404544;
  F2C: TD00404544;
  procedure dep_00848B34;
  constructor Create;
end;
var dep_004229D8: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
procedure TV00848BF4.dep_00848B34;
begin end;
constructor TP00848BF4.Create;
begin end;
constructor TV00848BF4.Create;
begin
  inherited Create;
  F24 := dep_004229D8.dep_00404544;
  F28 := dep_004229D8.dep_00404544;
  F2C := dep_004229D8.dep_00404544;
  dep_00848B34;
end;
end.

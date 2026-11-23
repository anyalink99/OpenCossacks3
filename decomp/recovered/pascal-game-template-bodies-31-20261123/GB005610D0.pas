unit GB005610D0;
interface
type
TV005610D0 = class;
TW005610D0_1 = ^TW005610D0_1R;
TV005610D0 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Boolean;
  procedure dep_00560CD4;
  function sub_005610D0(A: TW005610D0_1): Integer;
end;
TW005610D0_1R = record
  F0: Integer;
  F4: Integer;
  F8: Integer;
end;
implementation
procedure TV005610D0.dep_00560CD4;
begin end;
function TV005610D0.sub_005610D0(A: TW005610D0_1): Integer;
var T0: Integer;
begin
  if not F3C then begin
dep_00560CD4;
end;
  A.F0 := F30;
  A.F4 := F34;
  T0 := F38;
  A.F8 := T0;
  Result := T0;
end;
end.

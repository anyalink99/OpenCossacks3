unit GB005FF594;
interface
type
TW005FF594_0 = class;
TW005FF594_1 = class;
TW005FF594_2 = class;
TW005FF594_3 = ^TW005FF594_3R;
TW005FF594_4 = class;
TW005FF594_5 = ^TW005FF594_5R;
TW005FF594_6 = ^TW005FF594_6R;
TW005FF594_0 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW005FF594_4;
end;
TW005FF594_1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW005FF594_2;
end;
TW005FF594_2 = class(TObject)
  function dep_00710280: TW005FF594_0;
end;
TW005FF594_3R = record
  F0: Integer;
end;
TW005FF594_4 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
end;
TW005FF594_5R = record
  F0: Integer;
end;
TW005FF594_6R = record
  F0: Integer;
end;
TV005FF594 = class(TObject) procedure sub_005FF594(A: Integer; B: Integer; var S0: Integer; var S1: Integer; var S2: Integer); end;
function dep_00705944: TW005FF594_1;
implementation
function TW005FF594_2.dep_00710280: TW005FF594_0;
begin Result := nil; end;
function dep_00705944: TW005FF594_1;
begin Result := nil; end;
procedure TV005FF594.sub_005FF594(A: Integer; B: Integer; var S0: Integer; var S1: Integer; var S2: Integer);
var T0: TW005FF594_0;
begin
  T0 := dep_00705944.F4C.dep_00710280;
  S2 := T0.F44.F1C;
  S1 := T0.F44.F20;
  S0 := T0.F44.F24;
end;
end.

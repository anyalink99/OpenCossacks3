unit GB005FF5C8I2;
interface
type
TW005FF5C8_0 = class;
TW005FF5C8_1 = class;
TW005FF5C8_2 = class;
TW005FF5C8_3 = class;
TW005FF5C8_4 = class;
TW005FF5C8_5 = ^TW005FF5C8_5R;
TW005FF5C8_6 = ^TW005FF5C8_6R;
TW005FF5C8_7 = ^TW005FF5C8_7R;
TW005FF5C8_0 = class(TObject)
  Pad0: array[0..175] of Byte;
  FB4: TW005FF5C8_3;
end;
TW005FF5C8_1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW005FF5C8_2;
end;
TW005FF5C8_2 = class(TObject)
  function dep_00710280: TW005FF5C8_0;
end;
TW005FF5C8_3 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW005FF5C8_4;
end;
TW005FF5C8_4 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
end;
TW005FF5C8_5R = record
  F0: Integer;
end;
TW005FF5C8_6R = record
  F0: Integer;
end;
TW005FF5C8_7R = record
  F0: Integer;
end;
TV005FF5C8 = class(TObject) procedure sub_005FF5C8(A: Integer; B: Integer; var S0: Integer; var S1: Integer; var S2: Integer); end;
function dep_00705944: TW005FF5C8_1;
implementation
function TW005FF5C8_2.dep_00710280: TW005FF5C8_0;
begin Result := nil; end;
function dep_00705944: TW005FF5C8_1;
begin Result := nil; end;
procedure TV005FF5C8.sub_005FF5C8(A: Integer; B: Integer; var S0: Integer; var S1: Integer; var S2: Integer);
var T2: TW005FF5C8_0; T1: TW005FF5C8_3;
begin
  T2 := dep_00705944.F4C.dep_00710280;
  T1 := T2.FB4;
  S2 := (T1.F44).F1C;
  S1 := (T1.F44).F20;
  S0 := (T1.F44).F24;
end;
end.

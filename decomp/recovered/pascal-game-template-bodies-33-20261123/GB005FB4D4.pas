unit GB005FB4D4;
interface
type
TW005FB4D4_0 = ^TW005FB4D4_0R;
TW005FB4D4_1 = class;
TW005FB4D4_2 = class;
TW005FB4D4_3 = class;
TW005FB4D4_4 = class;
TW005FB4D4_5 = ^TW005FB4D4_5R;
TW005FB4D4_6 = ^TW005FB4D4_6R;
TW005FB4D4_7 = ^TW005FB4D4_7R;
TW005FB4D4_0R = record
  F0: Integer;
end;
TW005FB4D4_1 = class(TObject)
  Pad0: array[0..171] of Byte;
  FB0: Integer;
  FB4: Integer;
  FB8: Integer;
  FBC: Integer;
end;
TW005FB4D4_2 = class(TObject)
  Pad0: array[0..211] of Byte;
  FD8: TW005FB4D4_1;
end;
TW005FB4D4_3 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW005FB4D4_4;
end;
TW005FB4D4_4 = class(TObject)
  function dep_007101F0: TW005FB4D4_2;
end;
TW005FB4D4_5R = record
  F0: Integer;
end;
TW005FB4D4_6R = record
  F0: Integer;
end;
TW005FB4D4_7R = record
  F0: Integer;
end;
TV005FB4D4 = class(TObject) procedure sub_005FB4D4(A: Integer; B: Integer; S0: TW005FB4D4_7; S1: TW005FB4D4_6; S2: TW005FB4D4_5; S3: TW005FB4D4_0); end;
function dep_00705944: TW005FB4D4_3;
implementation
function TW005FB4D4_4.dep_007101F0: TW005FB4D4_2;
begin Result := nil; end;
function dep_00705944: TW005FB4D4_3;
begin Result := nil; end;
procedure TV005FB4D4.sub_005FB4D4(A: Integer; B: Integer; S0: TW005FB4D4_7; S1: TW005FB4D4_6; S2: TW005FB4D4_5; S3: TW005FB4D4_0);
begin
  S3.F0 := dep_00705944.F4C.dep_007101F0.FD8.FB0;
  S2.F0 := dep_00705944.F4C.dep_007101F0.FD8.FB4;
  S1.F0 := dep_00705944.F4C.dep_007101F0.FD8.FB8;
  S0.F0 := dep_00705944.F4C.dep_007101F0.FD8.FBC;
end;
end.

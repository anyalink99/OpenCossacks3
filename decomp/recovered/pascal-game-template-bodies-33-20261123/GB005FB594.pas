unit GB005FB594;
interface
type
TW005FB594_0 = ^TW005FB594_0R;
TW005FB594_1 = class;
TW005FB594_2 = class;
TW005FB594_3 = class;
TW005FB594_4 = class;
TW005FB594_5 = ^TW005FB594_5R;
TW005FB594_6 = ^TW005FB594_6R;
TW005FB594_7 = ^TW005FB594_7R;
TW005FB594_0R = record
  F0: Integer;
end;
TW005FB594_1 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: Integer;
  FCC: Integer;
  FD0: Integer;
  FD4: Integer;
end;
TW005FB594_2 = class(TObject)
  Pad0: array[0..211] of Byte;
  FD8: TW005FB594_1;
end;
TW005FB594_3 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW005FB594_4;
end;
TW005FB594_4 = class(TObject)
  function dep_007101F0: TW005FB594_2;
end;
TW005FB594_5R = record
  F0: Integer;
end;
TW005FB594_6R = record
  F0: Integer;
end;
TW005FB594_7R = record
  F0: Integer;
end;
TV005FB594 = class(TObject) procedure sub_005FB594(A: Integer; B: Integer; S0: TW005FB594_7; S1: TW005FB594_6; S2: TW005FB594_5; S3: TW005FB594_0); end;
function dep_00705944: TW005FB594_3;
implementation
function TW005FB594_4.dep_007101F0: TW005FB594_2;
begin Result := nil; end;
function dep_00705944: TW005FB594_3;
begin Result := nil; end;
procedure TV005FB594.sub_005FB594(A: Integer; B: Integer; S0: TW005FB594_7; S1: TW005FB594_6; S2: TW005FB594_5; S3: TW005FB594_0);
begin
  S3.F0 := dep_00705944.F4C.dep_007101F0.FD8.FC8;
  S2.F0 := dep_00705944.F4C.dep_007101F0.FD8.FCC;
  S1.F0 := dep_00705944.F4C.dep_007101F0.FD8.FD0;
  S0.F0 := dep_00705944.F4C.dep_007101F0.FD8.FD4;
end;
end.

unit GB006BBE50;
interface
type
TW006BBE50_0 = ^TW006BBE50_0R;
TW006BBE50_1 = class;
TW006BBE50_2 = class;
TW006BBE50_3 = class;
TW006BBE50_4 = class;
TW006BBE50_5 = class;
TW006BBE50_6 = ^TW006BBE50_6R;
TW006BBE50_7 = ^TW006BBE50_7R;
TW006BBE50_0R = record
  F0: Integer;
end;
TW006BBE50_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
end;
TW006BBE50_2 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW006BBE50_1;
end;
TW006BBE50_3 = class(TObject)
  Pad0: array[0..187] of Byte;
  FC0: TW006BBE50_2;
end;
TW006BBE50_4 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006BBE50_5;
end;
TW006BBE50_5 = class(TObject)
  function dep_007101F0: TW006BBE50_3;
end;
TW006BBE50_6R = record
  F0: Integer;
end;
TW006BBE50_7R = record
  F0: Integer;
end;
TV006BBE50 = class(TObject) procedure sub_006BBE50(A: Integer; B: Integer; S0: TW006BBE50_7; S1: TW006BBE50_6; S2: TW006BBE50_0); end;
function dep_00705944: TW006BBE50_4;
implementation
function TW006BBE50_5.dep_007101F0: TW006BBE50_3;
begin Result := nil; end;
function dep_00705944: TW006BBE50_4;
begin Result := nil; end;
procedure TV006BBE50.sub_006BBE50(A: Integer; B: Integer; S0: TW006BBE50_7; S1: TW006BBE50_6; S2: TW006BBE50_0);
begin
  S2.F0 := dep_00705944.F4C.dep_007101F0.FC0.F44.F1C;
  S1.F0 := dep_00705944.F4C.dep_007101F0.FC0.F44.F20;
  S0.F0 := dep_00705944.F4C.dep_007101F0.FC0.F44.F24;
end;
end.

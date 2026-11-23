unit GB0071A64C;
interface
type
TV0071A64C = class;
TW0071A64C_1 = class;
TW0071A64C_2 = class;
TW0071A64C_3 = class;
TW0071A64C_4 = class;
TW0071A64C_5 = class;
TW0071A64C_6 = class;
TW0071A64C_7 = class;
TW0071A64C_8 = class;
TW0071A64C_9 = class;
TW0071A64C_10 = class;
TW0071A64C_11 = class;
TV0071A64C = class(TObject)
  F4: TW0071A64C_7;
  Pad0: array[0..299] of Byte;
  F134: TW0071A64C_1;
  F138: TW0071A64C_2;
  F13C: TW0071A64C_3;
  Pad1: array[0..3] of Byte;
  F144: TW0071A64C_4;
  F148: Integer;
  Pad2: array[0..83] of Byte;
  F1A0: TW0071A64C_5;
  F1A4: TW0071A64C_6;
  procedure sub_0071A64C(A: Integer);
end;
TW0071A64C_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
end;
TW0071A64C_2 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
end;
TW0071A64C_3 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
end;
TW0071A64C_4 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
end;
TW0071A64C_5 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
end;
TW0071A64C_6 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
end;
TW0071A64C_7 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW0071A64C_11;
  Pad1: array[0..331] of Byte;
  F1AC: TW0071A64C_8;
end;
TW0071A64C_8 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TV0071A64C;
end;
TW0071A64C_9 = class(TObject)
  function dep_007E5FA8: Integer;
end;
TW0071A64C_10 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW0071A64C_9;
end;
TW0071A64C_11 = class(TObject)
  F4: TW0071A64C_10;
end;
implementation
function TW0071A64C_9.dep_007E5FA8: Integer;
begin Result := 0; end;
procedure TV0071A64C.sub_0071A64C(A: Integer);
var L0: TW0071A64C_7;
begin
  F4 := TW0071A64C_7(A);
  F134.F1C := A;
  F138.F18 := A;
  F13C.F1C := A;
  F144.F1C := A;
  F1A0.F1C := A;
  F1A4.F1C := A;
  L0 := F4;
  L0.F1AC.F28 := Self;
  F148 := L0.F5C.F4.F5C.dep_007E5FA8;
end;
end.

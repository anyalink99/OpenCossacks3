unit GB005B569C;
interface
type
TW005B569C_0 = class;
TV005B569C = class;
TW005B569C_0 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Integer;
end;
TV005B569C = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TW005B569C_0;
  procedure dep_005BAC08(P0: Integer; P1: TObject);
  procedure sub_005B569C(A: Integer);
end;
implementation
procedure TV005B569C.dep_005BAC08(P0: Integer; P1: TObject);
begin end;
procedure TV005B569C.sub_005B569C(A: Integer);
begin
  F24.F28 := A;
  dep_005BAC08(A, F24);
end;
end.

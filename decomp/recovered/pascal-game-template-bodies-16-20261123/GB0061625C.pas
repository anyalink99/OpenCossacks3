unit GB0061625C;
interface
type
TV0061625C = class;
TW0061625C_1 = class;
TW0061625C_2 = class;
TV0061625C = class(TObject)
  F4: Byte;
  F5: Byte;
  F6: Byte;
  F7: Byte;
  F8: Byte;
  F9: Byte;
  Pad0: array[0..1] of Byte;
  FC: AnsiString;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Byte;
  Pad1: array[0..2] of Byte;
  F20: AnsiString;
  Pad2: array[0..3] of Byte;
  F28: TW0061625C_2;
  procedure sub_0061625C(A: TW0061625C_1);
end;
TW0061625C_1 = class(TObject)
  F4: Byte;
  F5: Byte;
  F6: Byte;
  F7: Byte;
  F8: Byte;
  F9: Byte;
  Pad0: array[0..1] of Byte;
  FC: AnsiString;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Byte;
  Pad1: array[0..2] of Byte;
  F20: AnsiString;
  Pad2: array[0..3] of Byte;
  F28: Integer;
end;
TW0061625C_2 = class(TObject)
  procedure dep_006173B8(P0: Integer);
end;
implementation
procedure TW0061625C_2.dep_006173B8(P0: Integer);
begin end;
procedure TV0061625C.sub_0061625C(A: TW0061625C_1);
begin
  if Pointer(A) = nil then Exit;
  F4 := A.F4;
  F5 := A.F5;
  F6 := A.F6;
  F7 := A.F7;
  F8 := A.F8;
  F9 := A.F9;
  FC := A.FC;
  F10 := A.F10;
  F14 := A.F14;
  F18 := A.F18;
  F1C := A.F1C;
  F20 := A.F20;
  F28.dep_006173B8(A.F28);
end;
end.

unit GB00627254;
interface
type
TV00627254 = class;
TW00627254_1 = class;
TV00627254 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: Integer;
  Pad1: array[0..7] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: Integer;
  Pad2: array[0..7] of Byte;
  F38: Single;
  F3C: Single;
  F40: Single;
  F44: Single;
  F48: Integer;
  Pad3: array[0..7] of Byte;
  F54: Single;
  F58: Single;
  F5C: Single;
  F60: Single;
  F64: Single;
  F68: Byte;
  F69: Byte;
  procedure dep_004CC5B4(P0: TObject);
  procedure sub_00627254(A: TW00627254_1);
end;
TW00627254_1 = class(TObject)
  procedure dep_0042A020;
  function dep_00429E48: Single;
  procedure dep_004294D4(var P0; P1: Integer);
  function dep_0042955C: Integer;
end;
implementation
procedure TV00627254.dep_004CC5B4(P0: TObject);
begin end;
procedure TW00627254_1.dep_0042A020;
begin end;
function TW00627254_1.dep_00429E48: Single;
begin Result := 0; end;
procedure TW00627254_1.dep_004294D4(var P0; P1: Integer);
begin end;
function TW00627254_1.dep_0042955C: Integer;
begin Result := 0; end;
procedure TV00627254.sub_00627254(A: TW00627254_1);
begin
  dep_004CC5B4(A);
  A.dep_0042A020;
  FC := A.dep_00429E48;
  A.dep_004294D4(F10, 12);
  F1C := A.dep_00429E48;
  F20 := A.dep_00429E48;
  F24 := A.dep_00429E48;
  F28 := A.dep_00429E48;
  A.dep_004294D4(F2C, 12);
  F38 := A.dep_00429E48;
  F3C := A.dep_00429E48;
  F40 := A.dep_00429E48;
  F44 := A.dep_00429E48;
  A.dep_004294D4(F48, 12);
  F54 := A.dep_00429E48;
  F58 := A.dep_00429E48;
  F5C := A.dep_00429E48;
  F60 := A.dep_00429E48;
  F64 := A.dep_00429E48;
  F68 := A.dep_0042955C;
  F69 := A.dep_0042955C;
end;
end.

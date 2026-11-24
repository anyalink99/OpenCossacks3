unit GB0080323CI0;
interface
type
TV0080323C = class;
TW0080323C_1 = class;
TW0080323C_2 = class;
TW0080323C_3 = class;
TW0080323C_4 = class;
TV0080323C = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW0080323C_1;
  Pad1: array[0..11] of Byte;
  F40: Integer;
  procedure sub_0080323C(A: Integer);
end;
TW0080323C_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  function dep_00424D50(P0: Integer): TW0080323C_2;
end;
TW0080323C_2 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0080323C_3;
end;
TW0080323C_3 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW0080323C_4;
end;
TW0080323C_4 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: Integer;
  procedure dep_004EF2AC(P0: Integer);
  procedure dep_004EF2C0(P0: Integer);
end;
implementation
function TW0080323C_1.dep_00424D50(P0: Integer): TW0080323C_2;
begin Result := nil; end;
procedure TW0080323C_4.dep_004EF2AC(P0: Integer);
begin end;
procedure TW0080323C_4.dep_004EF2C0(P0: Integer);
begin end;
procedure TV0080323C.sub_0080323C(A: Integer);
var I1: Integer; L2: TW0080323C_2;
begin
  F40 := A;
  for I1 := 0 to ((F30.F8) - 1) do begin
L2 := F30.dep_00424D50(I1);
L2.F14.FA0.dep_004EF2AC(F40);
L2.F14.FA0.dep_004EF2C0(L2.F14.FA0.F3C);
end;
end;
end.

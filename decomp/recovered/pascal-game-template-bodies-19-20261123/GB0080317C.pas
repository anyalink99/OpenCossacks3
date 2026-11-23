unit GB0080317C;
interface
type
TW0080317C_0 = class;
TV0080317C = class;
TW0080317C_2 = class;
TW0080317C_3 = class;
TW0080317C_4 = class;
TW0080317C_0 = class(TObject)
  function dep_00424DAC(P0: TObject): Integer;
  procedure dep_00424BA4(P0: TObject);
end;
TV0080317C = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW0080317C_0;
  Pad1: array[0..11] of Byte;
  F40: Integer;
  procedure sub_0080317C(A: TW0080317C_2);
end;
TW0080317C_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TV0080317C;
  F14: TW0080317C_4;
end;
TW0080317C_3 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: Integer;
  procedure dep_004EF2AC(P0: Integer);
  procedure dep_004EF2C0(P0: Integer);
end;
TW0080317C_4 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW0080317C_3;
end;
implementation
function TW0080317C_0.dep_00424DAC(P0: TObject): Integer;
begin Result := 0; end;
procedure TW0080317C_0.dep_00424BA4(P0: TObject);
begin end;
procedure TW0080317C_3.dep_004EF2AC(P0: Integer);
begin end;
procedure TW0080317C_3.dep_004EF2C0(P0: Integer);
begin end;
procedure TV0080317C.sub_0080317C(A: TW0080317C_2);
begin
  if Pointer(A) = nil then Exit;
  if F30.dep_00424DAC(A) >= 0 then Exit;
  F30.dep_00424BA4(A);
  A.F10 := Self;
  A.F14.FA0.dep_004EF2AC(F40);
  A.F14.FA0.dep_004EF2C0(A.F14.FA0.F3C);
end;
end.

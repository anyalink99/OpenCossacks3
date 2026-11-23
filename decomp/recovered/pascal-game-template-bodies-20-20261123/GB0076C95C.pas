unit GB0076C95C;
interface
type
TW0076C95C_0 = class;
TV0076C95C = class;
TW0076C95C_2 = class;
TW0076C95C_0 = class(TObject)
  procedure dep_004CFEDC;
  procedure dep_004CFEE0;
end;
TV0076C95C = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW0076C95C_0;
  Pad1: array[0..607] of Byte;
  F2C0: TW0076C95C_2;
  Pad2: array[0..148] of Byte;
  F359: Byte;
  procedure sub_0076C95C;
end;
TW0076C95C_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TV0076C95C;
end;
procedure dep_00863984(P0: TObject);
implementation
procedure TW0076C95C_0.dep_004CFEDC;
begin end;
procedure TW0076C95C_0.dep_004CFEE0;
begin end;
procedure dep_00863984(P0: TObject);
begin end;
procedure TV0076C95C.sub_0076C95C;
var T0: TW0076C95C_2;
begin
  F5C.dep_004CFEDC;
  T0 := F2C0;
  if Pointer(T0) <> nil then begin
T0.F10 := Self;
dep_00863984(T0);
end;
  F359 := 0;
  F5C.dep_004CFEE0;
end;
end.

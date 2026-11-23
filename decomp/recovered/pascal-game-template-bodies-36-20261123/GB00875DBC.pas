unit GB00875DBC;
interface
type
TW00875DBC_0 = ^TW00875DBC_0R;
TV00875DBC = class;
TW00875DBC_0R = record
  F0: Single;
  F4: Single;
  F8: Single;
end;
TV00875DBC = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Single;
  FAC: Single;
  procedure sub_00875DBC(A: TW00875DBC_0);
end;
implementation
procedure TV00875DBC.sub_00875DBC(A: TW00875DBC_0);
begin
  A.F0 := (Abs(FA8) * 0.5);
  A.F4 := (Abs(FAC) * 0.5);
  A.F8 := (Abs(FA8) * 0.5);
end;
end.

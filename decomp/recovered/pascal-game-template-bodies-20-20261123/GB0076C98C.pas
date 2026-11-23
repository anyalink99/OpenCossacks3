unit GB0076C98C;
interface
type
TV0076C98C = class;
TW0076C98C_1 = class;
TV0076C98C = class(TObject)
  Pad0: array[0..699] of Byte;
  F2C0: TW0076C98C_1;
  procedure sub_0076C98C;
end;
TW0076C98C_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: TV0076C98C;
  procedure dep_00863AF4(P0: Integer);
end;
procedure dep_00863A54(P0: TObject);
procedure dep_00863984(P0: TObject);
implementation
procedure TW0076C98C_1.dep_00863AF4(P0: Integer);
begin end;
procedure dep_00863A54(P0: TObject);
begin end;
procedure dep_00863984(P0: TObject);
begin end;
procedure TV0076C98C.sub_0076C98C;
var T0: TW0076C98C_1; L0: Integer; T1: TW0076C98C_1;
begin
  T0 := F2C0;
  if Pointer(T0) = nil then Exit;
  L0 := T0.FC;
  dep_00863A54(T0);
  T1 := F2C0;
  T1.F10 := Self;
  dep_00863984(T1);
  F2C0.dep_00863AF4(L0);
end;
end.

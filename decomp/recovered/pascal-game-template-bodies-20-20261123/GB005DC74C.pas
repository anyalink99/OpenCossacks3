unit GB005DC74C;
interface
type
TV005DC74C = class;
TW005DC74C_1 = class;
TW005DC74C_2 = class;
TW005DC74C_3 = class;
TW005DC74C_4 = class;
TW005DC74C_5 = class;
TW005DC74C_6 = class;
TV005DC74C = class(TObject)
  Pad0: array[0..175] of Byte;
  FB4: TW005DC74C_2;
  Pad1: array[0..143] of Byte;
  F148: TW005DC74C_1;
  procedure sub_005DC74C;
end;
TW005DC74C_1 = class(TObject)
  procedure dep_005D3D80;
end;
TW005DC74C_2 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW005DC74C_3;
  FCC: TW005DC74C_4;
  Pad1: array[0..15] of Byte;
  FE0: TW005DC74C_6;
end;
TW005DC74C_3 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: Byte;
end;
TW005DC74C_4 = class(TObject)
  Pad0: array[0..356] of Byte;
  F169: Byte;
end;
TW005DC74C_5 = class(TObject)
  procedure dep_00855F44(P0: TObject);
end;
TW005DC74C_6 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW005DC74C_5;
end;
procedure dep_005D1B2C(P0: TObject);
implementation
procedure TW005DC74C_1.dep_005D3D80;
begin end;
procedure TW005DC74C_5.dep_00855F44(P0: TObject);
begin end;
procedure dep_005D1B2C(P0: TObject);
begin end;
procedure TV005DC74C.sub_005DC74C;
var T0: TW005DC74C_1; T1: TW005DC74C_2; T2: TW005DC74C_4;
begin
  T0 := F148;
  if Pointer(T0) <> nil then begin
dep_005D1B2C(T0);
F148.dep_005D3D80;
end;
  T1 := FB4;
  if Pointer(T1) = nil then Exit;
  T1.FC8.F4C := 1;
  T2 := T1.FCC;
  T2.F169 := 1;
  T1.FE0.F10.dep_00855F44(T2);
end;
end.

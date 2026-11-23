unit GB005B5190;
interface
type
TW005B5190_0 = class;
TV005B5190 = class;
TW005B5190_0 = class(TObject)
  Pad0: array[0..8] of Byte;
  FD: Boolean;
  FE: Boolean;
  procedure dep_0042E314;
  procedure dep_0042E2EC;
  procedure dep_0042E31C;
end;
TV005B5190 = class(TObject)
  Pad0: array[0..191] of Byte;
  FC4: TW005B5190_0;
  procedure sub_005B5190;
end;
implementation
procedure TW005B5190_0.dep_0042E314;
begin end;
procedure TW005B5190_0.dep_0042E2EC;
begin end;
procedure TW005B5190_0.dep_0042E31C;
begin end;
procedure TV005B5190.sub_005B5190;
begin
  if FC4.FD then Exit;
  FC4.dep_0042E314;
  if FC4.FE then begin
FC4.dep_0042E2EC;
end;
  FC4.dep_0042E31C;
end;
end.

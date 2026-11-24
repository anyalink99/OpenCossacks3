unit GB00733B68;
interface
type
TV00733B68 = class;
TW00733B68_1 = class;
TW00733B68_2 = class;
TV00733B68 = class(TObject)
  Pad0: array[0..239] of Byte;
  FF4: TW00733B68_2;
  Pad1: array[0..31] of Byte;
  F118: TW00733B68_1;
  procedure sub_00733B68;
end;
TW00733B68_1 = class(TObject)
  procedure dep_005B4620(var P0; P1: Integer);
  procedure dep_005B3D2C;
end;
TW00733B68_2 = class(TObject)
  procedure dep_005B4948(P0: TObject);
end;
implementation
procedure TW00733B68_1.dep_005B4620(var P0; P1: Integer);
begin end;
procedure TW00733B68_1.dep_005B3D2C;
begin end;
procedure TW00733B68_2.dep_005B4948(P0: TObject);
begin end;
procedure TV00733B68.sub_00733B68;
var S0: Byte;
begin
  if F118 = nil then Exit;
  S0 := 0;
  F118.dep_005B4620(S0, 1);
  FF4.dep_005B4948(F118);
  F118.dep_005B3D2C;
  F118 := nil;
end;
end.

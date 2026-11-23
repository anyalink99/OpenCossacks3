unit GB00826AD8;
interface
type
TW00826AD8_0 = class;
TW00826AD8_1 = class;
TW00826AD8_2 = class;
TW00826AD8_3 = class;
TV00826AD8 = class;
TW00826AD8_5 = class;
TW00826AD8_6 = class;
TW00826AD8_7 = class;
TW00826AD8_0 = class(TObject)
  Pad0: array[0..219] of Byte;
  FE0: TW00826AD8_1;
end;
TW00826AD8_1 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00826AD8_5;
  Pad1: array[0..7] of Byte;
  F1C: Integer;
end;
TW00826AD8_2 = class(TObject)
  Pad0: array[0..175] of Byte;
  FB4: TW00826AD8_0;
end;
TW00826AD8_3 = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: TW00826AD8_2;
end;
TV00826AD8 = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: TW00826AD8_3;
  procedure sub_00826AD8(A: TW00826AD8_7);
end;
TW00826AD8_5 = class(TObject)
  Pad0: array[0..363] of Byte;
  F170: Byte;
  function dep_0085600C: Boolean;
  function dep_00855FE0: Boolean;
  procedure dep_008564A0(P0: TObject);
end;
TW00826AD8_6 = class(TObject)
  Pad0: array[0..315] of Byte;
  F140: Integer;
end;
TW00826AD8_7 = class(TObject)
  F4: TW00826AD8_6;
end;
implementation
function TW00826AD8_5.dep_0085600C: Boolean;
begin Result := False; end;
function TW00826AD8_5.dep_00855FE0: Boolean;
begin Result := False; end;
procedure TW00826AD8_5.dep_008564A0(P0: TObject);
begin end;
procedure TV00826AD8.sub_00826AD8(A: TW00826AD8_7);
var L0: TW00826AD8_1;
begin
  L0 := F58.F58.FB4.FE0;
  if not L0.F10.dep_0085600C then Exit;
  if not L0.F10.dep_00855FE0 then Exit;
  if A.F4.F140 <> L0.F1C then begin
L0.F1C := A.F4.F140;
L0.F10.dep_008564A0(A);
end else begin
L0.F10.F170 := 0;
end;
end;
end.

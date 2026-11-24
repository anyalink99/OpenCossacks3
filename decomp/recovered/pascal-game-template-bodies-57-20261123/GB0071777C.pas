unit GB0071777C;
interface
type
TW0071777C_0 = class;
TV0071777C = class;
TW0071777C_2 = class;
TW0071777C_0 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: Boolean;
  procedure dep_0050ACA8(P0: Byte);
end;
TV0071777C = class(TObject)
  Pad0: array[0..107] of Byte;
  F70: TW0071777C_0;
  Pad1: array[0..19] of Byte;
  F88: TW0071777C_2;
  Pad2: array[0..275] of Byte;
  F1A0: Byte;
  F1A1: Byte;
  F1A2: Byte;
  F1A3: Byte;
  F1A4: Byte;
  Pad3: array[0..42] of Byte;
  F1D0: Byte;
  procedure dep_007179A4(P0: Byte);
  procedure sub_0071777C;
end;
TW0071777C_2 = class(TObject)
  function dep_008351CC: Integer;
end;
procedure dep_005167D8(P0: Integer; P1: Byte; P2: Byte; P3: Byte);
implementation
procedure TW0071777C_0.dep_0050ACA8(P0: Byte);
begin end;
procedure TV0071777C.dep_007179A4(P0: Byte);
begin end;
function TW0071777C_2.dep_008351CC: Integer;
begin Result := 0; end;
procedure dep_005167D8(P0: Integer; P1: Byte; P2: Byte; P3: Byte);
begin end;
procedure TV0071777C.sub_0071777C;
begin
  if F70.F40 then Exit;
  if F88.dep_008351CC <> 0 then begin
dep_005167D8(F88.dep_008351CC, 2, 1, F1A0);
dep_005167D8(F88.dep_008351CC, 1, 1, F1A1);
dep_005167D8(F88.dep_008351CC, Byte(0), 1, F1A2);
dep_005167D8(F88.dep_008351CC, 4, 1, F1A3);
dep_005167D8(F88.dep_008351CC, 3, 1, F1A4);
end;
  F70.dep_0050ACA8(1);
  dep_007179A4(F1D0);
end;
end.

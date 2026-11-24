unit GB00717840;
interface
type
TW00717840_0 = class;
TV00717840 = class;
TW00717840_2 = class;
TW00717840_0 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: Boolean;
  procedure dep_0050ACA8(P0: Integer);
end;
TV00717840 = class(TObject)
  Pad0: array[0..107] of Byte;
  F70: TW00717840_0;
  Pad1: array[0..19] of Byte;
  F88: TW00717840_2;
  Pad2: array[0..275] of Byte;
  F1A0: Byte;
  F1A1: Byte;
  F1A2: Byte;
  F1A3: Byte;
  F1A4: Byte;
  procedure dep_007179A4(P0: Integer);
  procedure sub_00717840;
end;
TW00717840_2 = class(TObject)
  function dep_008351CC: Integer;
end;
function dep_005167B8(P0: Integer; P1: Byte; P2: Byte): Integer;
procedure dep_005167D8(P0: Integer; P1: Byte; P2: Byte; P3: Integer);
implementation
procedure TW00717840_0.dep_0050ACA8(P0: Integer);
begin end;
procedure TV00717840.dep_007179A4(P0: Integer);
begin end;
function TW00717840_2.dep_008351CC: Integer;
begin Result := 0; end;
function dep_005167B8(P0: Integer; P1: Byte; P2: Byte): Integer;
begin Result := 0; end;
procedure dep_005167D8(P0: Integer; P1: Byte; P2: Byte; P3: Integer);
begin end;
procedure TV00717840.sub_00717840;
begin
  if not F70.F40 then Exit;
  if F88.dep_008351CC <> 0 then begin
F1A0 := dep_005167B8(F88.dep_008351CC, 2, 1);
F1A1 := dep_005167B8(F88.dep_008351CC, 1, 1);
F1A2 := dep_005167B8(F88.dep_008351CC, Byte(0), 1);
F1A3 := dep_005167B8(F88.dep_008351CC, 4, 1);
F1A4 := dep_005167B8(F88.dep_008351CC, 3, 1);
dep_005167D8(F88.dep_008351CC, 2, 1, 1);
dep_005167D8(F88.dep_008351CC, 1, 1, 1);
dep_005167D8(F88.dep_008351CC, Byte(0), 1, 1);
dep_005167D8(F88.dep_008351CC, 4, 1, 1);
dep_005167D8(F88.dep_008351CC, 3, 1, 1);
end;
  F70.dep_0050ACA8(0);
  dep_007179A4(0);
end;
end.

unit GB00625FA8W0;
interface
type
TW00625FA8_0 = class;
TV00625FA8 = class;
TW00625FA8_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Byte;
  Pad1: array[0..2] of Byte;
  F38: Integer;
end;
TV00625FA8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Byte;
  Pad1: array[0..2] of Byte;
  F38: Integer;
  procedure dep_004C43E0(P0: TObject);
  procedure sub_00625FA8(A: TW00625FA8_0);
end;
TC006131E8 = class(TW00625FA8_0) end;
implementation
procedure TV00625FA8.dep_004C43E0(P0: TObject);
begin end;
procedure TV00625FA8.sub_00625FA8(A: TW00625FA8_0);
begin
  if (A is TC006131E8) then begin
with TW00625FA8_0(A) do begin
Self.FC := FC;
Self.F10 := F10;
Self.F14 := F14;
Self.F18 := F18;
Self.F1C := F1C;
Self.F20 := F20;
Self.F24 := F24;
Self.F28 := F28;
Self.F2C := F2C;
Self.F30 := F30;
Self.F34 := F34;
Self.F38 := F38;
end;
end;
  dep_004C43E0(A);
end;
end.

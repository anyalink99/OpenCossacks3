unit GB0061811CW0;
interface
type
TW0061811C_0 = class;
TV0061811C = class;
TW0061811C_2 = class;
TW0061811C_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Byte;
  Pad1: array[0..2] of Byte;
  F20: Integer;
  Pad2: array[0..3] of Byte;
  F28: Integer;
  F2C: Integer;
end;
TV0061811C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Byte;
  Pad1: array[0..2] of Byte;
  F20: TW0061811C_2;
  Pad2: array[0..3] of Byte;
  F28: Integer;
  F2C: Integer;
  procedure dep_004C43E0(P0: TObject);
  procedure sub_0061811C(A: TW0061811C_0);
end;
TW0061811C_2 = class(TObject)
  procedure dep_006173B8(P0: Integer);
end;
TC006120A8 = class(TW0061811C_0) end;
implementation
procedure TV0061811C.dep_004C43E0(P0: TObject);
begin end;
procedure TW0061811C_2.dep_006173B8(P0: Integer);
begin end;
procedure TV0061811C.sub_0061811C(A: TW0061811C_0);
begin
  if (A is TC006120A8) then begin
with TW0061811C_0(A) do begin
Self.FC := FC;
Self.F10 := F10;
Self.F14 := F14;
Self.F18 := F18;
Self.F1C := F1C;
Self.F20.dep_006173B8(F20);
Self.F28 := F28;
Self.F2C := F2C;
end;
end;
  dep_004C43E0(A);
end;
end.

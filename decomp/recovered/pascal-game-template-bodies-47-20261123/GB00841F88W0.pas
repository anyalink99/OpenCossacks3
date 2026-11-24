unit GB00841F88W0;
interface
type
TV00841F88 = class;
TW00841F88_1 = class;
TV00841F88 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  Pad1: array[0..2] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  procedure dep_00839454(P0: TObject);
  procedure sub_00841F88(A: TW00841F88_1);
end;
TW00841F88_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  Pad1: array[0..2] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
end;
TC008384D0 = class(TW00841F88_1) end;
implementation
procedure TV00841F88.dep_00839454(P0: TObject);
begin end;
procedure TV00841F88.sub_00841F88(A: TW00841F88_1);
begin
  dep_00839454(A);
  if A = nil then Exit;
  if not (A is TC008384D0) then Exit;
with TW00841F88_1(A) do begin
  Self.FC := FC;
  Self.F10 := F10;
  Self.F14 := F14;
  Self.F18 := F18;
  Self.F1C := F1C;
  Self.F20 := F20;
  Self.F24 := F24;
end;
end;
end.

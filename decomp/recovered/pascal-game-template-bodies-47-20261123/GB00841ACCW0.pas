unit GB00841ACCW0;
interface
type
TV00841ACC = class;
TW00841ACC_1 = class;
TV00841ACC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Byte;
  F11: Byte;
  F12: Byte;
  Pad1: array[0..0] of Byte;
  F14: AnsiString;
  F18: AnsiString;
  F1C: Byte;
  F1D: Byte;
  procedure dep_00839454(P0: TObject);
  procedure sub_00841ACC(A: TW00841ACC_1);
end;
TW00841ACC_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Byte;
  F11: Byte;
  F12: Byte;
  Pad1: array[0..0] of Byte;
  F14: AnsiString;
  F18: AnsiString;
  F1C: Byte;
  F1D: Byte;
end;
TC0083823C = class(TW00841ACC_1) end;
implementation
procedure TV00841ACC.dep_00839454(P0: TObject);
begin end;
procedure TV00841ACC.sub_00841ACC(A: TW00841ACC_1);
begin
  dep_00839454(A);
  if A = nil then Exit;
  if not (A is TC0083823C) then Exit;
with TW00841ACC_1(A) do begin
  Self.FC := FC;
  Self.F10 := F10;
  Self.F11 := F11;
  Self.F12 := F12;
  Self.F14 := F14;
  Self.F18 := F18;
  Self.F1C := F1C;
  Self.F1D := F1D;
end;
end;
end.

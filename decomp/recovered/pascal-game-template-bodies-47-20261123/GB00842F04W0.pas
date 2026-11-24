unit GB00842F04W0;
interface
type
TV00842F04 = class;
TW00842F04_1 = class;
TV00842F04 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  F19: Byte;
  F1A: Byte;
  F1B: Byte;
  F1C: Integer;
  F20: Byte;
  F21: Byte;
  procedure dep_00839454(P0: TObject);
  procedure sub_00842F04(A: TW00842F04_1);
end;
TW00842F04_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  F19: Byte;
  F1A: Byte;
  F1B: Byte;
  F1C: Integer;
  F20: Byte;
  F21: Byte;
end;
TC0083876C = class(TW00842F04_1) end;
implementation
procedure TV00842F04.dep_00839454(P0: TObject);
begin end;
procedure TV00842F04.sub_00842F04(A: TW00842F04_1);
begin
  dep_00839454(A);
  if A = nil then Exit;
  if not (A is TC0083876C) then Exit;
with TW00842F04_1(A) do begin
  Self.FC := FC;
  Self.F10 := F10;
  Self.F14 := F14;
  Self.F18 := F18;
  Self.F19 := F19;
  Self.F1B := F1B;
  Self.F1C := F1C;
  Self.F20 := F20;
  Self.F21 := F21;
  Self.F1A := F1A;
end;
end;
end.

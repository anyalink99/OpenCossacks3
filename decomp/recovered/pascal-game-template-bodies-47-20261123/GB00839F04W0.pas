unit GB00839F04W0;
interface
type
TV00839F04 = class;
TW00839F04_1 = class;
TV00839F04 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: Integer;
  procedure dep_00839454(P0: TObject);
  procedure sub_00839F04(A: TW00839F04_1);
end;
TW00839F04_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: Integer;
end;
TC00836F34 = class(TW00839F04_1) end;
implementation
procedure TV00839F04.dep_00839454(P0: TObject);
begin end;
procedure TV00839F04.sub_00839F04(A: TW00839F04_1);
begin
  dep_00839454(A);
  if A = nil then Exit;
  if not (A is TC00836F34) then Exit;
with TW00839F04_1(A) do begin
  Self.FC := FC;
  Self.F10 := F10;
end;
end;
end.

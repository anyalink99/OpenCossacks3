unit GB008429B8W0;
interface
type
TV008429B8 = class;
TW008429B8_1 = class;
TV008429B8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: Integer;
  F14: Integer;
  procedure dep_00839454(P0: TObject);
  procedure sub_008429B8(A: TW008429B8_1);
end;
TW008429B8_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: Integer;
  F14: Integer;
end;
TC00838630 = class(TW008429B8_1) end;
implementation
procedure TV008429B8.dep_00839454(P0: TObject);
begin end;
procedure TV008429B8.sub_008429B8(A: TW008429B8_1);
begin
  dep_00839454(A);
  if A = nil then Exit;
  if not (A is TC00838630) then Exit;
with TW008429B8_1(A) do begin
  Self.FC := FC;
  Self.F10 := F10;
  Self.F14 := F14;
end;
end;
end.

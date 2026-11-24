unit GB00844D08W0;
interface
type
TV00844D08 = class;
TW00844D08_1 = class;
TW00844D08_2 = class;
TV00844D08 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: AnsiString;
  F14: Byte;
  Pad2: array[0..2] of Byte;
  F18: TW00844D08_2;
  procedure dep_00839454(P0: TObject);
  procedure sub_00844D08(A: TW00844D08_1);
end;
TW00844D08_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: AnsiString;
  F14: Byte;
  Pad2: array[0..2] of Byte;
  F18: Integer;
end;
TW00844D08_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TC00838CBC = class(TW00844D08_1) end;
implementation
procedure TV00844D08.dep_00839454(P0: TObject);
begin end;
procedure TW00844D08_2.V0;
begin end;
procedure TW00844D08_2.V1;
begin end;
procedure TW00844D08_2.V2(P0: Integer);
begin end;
procedure TV00844D08.sub_00844D08(A: TW00844D08_1);
begin
  dep_00839454(A);
  if A = nil then Exit;
  if not (A is TC00838CBC) then Exit;
with TW00844D08_1(A) do begin
  Self.FC := FC;
  Self.F10 := F10;
  Self.F14 := F14;
  Self.F18.V2(F18);
end;
end;
end.

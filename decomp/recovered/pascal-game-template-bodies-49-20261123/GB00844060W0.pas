unit GB00844060W0;
interface
type
TV00844060 = class;
TW00844060_1 = class;
TV00844060 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  procedure dep_00839454(P0: TObject);
  procedure dep_008441E0(P0: Integer);
  procedure sub_00844060(A: TW00844060_1);
end;
TW00844060_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Byte;
end;
TC0083894C = class(TW00844060_1) end;
implementation
procedure TV00844060.dep_00839454(P0: TObject);
begin end;
procedure TV00844060.dep_008441E0(P0: Integer);
begin end;
procedure TV00844060.sub_00844060(A: TW00844060_1);
begin
  dep_00839454(A);
  if A = nil then Exit;
  if not (A is TC0083894C) then Exit;
with TW00844060_1(A) do begin
  dep_008441E0(FC);
  Self.F10 := F10;
end;
end;
end.

unit GB0057E5B0W0;
interface
type
TW0057E5B0_0 = class;
TV0057E5B0 = class;
TW0057E5B0_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
  F1C: Integer;
end;
TV0057E5B0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
  F1C: Integer;
  procedure dep_00425C8C(P0: TObject);
  procedure sub_0057E5B0(A: TW0057E5B0_0);
end;
TC0057D7D0 = class(TW0057E5B0_0) end;
implementation
procedure TV0057E5B0.dep_00425C8C(P0: TObject);
begin end;
procedure TV0057E5B0.sub_0057E5B0(A: TW0057E5B0_0);
begin
  if not (A is TC0057D7D0) then Exit;
with TW0057E5B0_0(A) do begin
  Self.F1C := F1C;
  Self.F18 := F18;
end;
  dep_00425C8C(A);
end;
end.

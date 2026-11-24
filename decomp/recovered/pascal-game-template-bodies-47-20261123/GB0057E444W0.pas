unit GB0057E444W0;
interface
type
TW0057E444_0 = class;
TV0057E444 = class;
TW0057E444_2 = class;
TW0057E444_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: AnsiString;
end;
TV0057E444 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0057E444_2;
  F10: AnsiString;
  procedure sub_0057E444(A: TW0057E444_0);
end;
TW0057E444_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TC0057D6DC = class(TW0057E444_0) end;
implementation
procedure TW0057E444_2.V0;
begin end;
procedure TW0057E444_2.V1;
begin end;
procedure TW0057E444_2.V2(P0: Integer);
begin end;
procedure TV0057E444.sub_0057E444(A: TW0057E444_0);
begin
  if not (A is TC0057D6DC) then Exit;
with TW0057E444_0(A) do begin
  Self.F10 := F10;
  Self.FC.V2(FC);
end;
end;
end.

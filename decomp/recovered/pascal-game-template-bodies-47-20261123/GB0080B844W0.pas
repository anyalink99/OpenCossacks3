unit GB0080B844W0;
interface
type
TW0080B844_0 = class;
TV0080B844 = class;
TW0080B844_2 = class;
TW0080B844_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Integer;
end;
TV0080B844 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: TW0080B844_2;
  procedure sub_0080B844(A: TW0080B844_0);
end;
TW0080B844_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TC00809B74 = class(TW0080B844_0) end;
implementation
procedure TW0080B844_2.V0;
begin end;
procedure TW0080B844_2.V1;
begin end;
procedure TW0080B844_2.V2(P0: Integer);
begin end;
procedure TV0080B844.sub_0080B844(A: TW0080B844_0);
begin
  if not (A is TC00809B74) then Exit;
with TW0080B844_0(A) do begin
  Self.FC := FC;
  Self.F10.V2(F10);
end;
end;
end.

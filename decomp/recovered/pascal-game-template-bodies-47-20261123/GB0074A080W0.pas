unit GB0074A080W0;
interface
type
TW0074A080_0 = class;
TV0074A080 = class;
TW0074A080_2 = class;
TW0074A080_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: AnsiString;
  F18: Integer;
  F1C: Integer;
end;
TV0074A080 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: AnsiString;
  F18: Integer;
  F1C: TW0074A080_2;
  procedure sub_0074A080(A: TW0074A080_0);
end;
TW0074A080_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TC00748D78 = class(TW0074A080_0) end;
implementation
procedure TW0074A080_2.V0;
begin end;
procedure TW0074A080_2.V1;
begin end;
procedure TW0074A080_2.V2(P0: Integer);
begin end;
procedure TV0074A080.sub_0074A080(A: TW0074A080_0);
begin
  if not (A is TC00748D78) then Exit;
with TW0074A080_0(A) do begin
  Self.FC := FC;
  Self.F18 := F18;
  Self.F10 := F10;
  Self.F14 := F14;
  Self.F1C.V2(F1C);
end;
end;
end.

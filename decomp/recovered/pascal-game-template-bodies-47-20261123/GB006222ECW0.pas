unit GB006222ECW0;
interface
type
TW006222EC_0 = class;
TW006222EC_1 = class;
TV006222EC = class;
TW006222EC_3 = class;
TW006222EC_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
end;
TW006222EC_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TV006222EC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW006222EC_1;
  F10: TW006222EC_3;
  F14: Integer;
  F18: Integer;
  procedure dep_004C43E0(P0: TObject);
  procedure sub_006222EC(A: TW006222EC_0);
end;
TW006222EC_3 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TC00612D48 = class(TW006222EC_0) end;
implementation
procedure TW006222EC_1.V0;
begin end;
procedure TW006222EC_1.V1;
begin end;
procedure TW006222EC_1.V2(P0: Integer);
begin end;
procedure TV006222EC.dep_004C43E0(P0: TObject);
begin end;
procedure TW006222EC_3.V0;
begin end;
procedure TW006222EC_3.V1;
begin end;
procedure TW006222EC_3.V2(P0: Integer);
begin end;
procedure TV006222EC.sub_006222EC(A: TW006222EC_0);
begin
  if (A is TC00612D48) then begin
with TW006222EC_0(A) do begin
Self.FC.V2(FC);
Self.F10.V2(F10);
Self.F14 := F14;
end;
F18 := -1;
end;
  dep_004C43E0(A);
end;
end.

unit GB00844188;
interface
type
TW00844188_0 = class;
TV00844188 = class;
TW00844188_2 = class;
TW00844188_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(var P0; P1: Integer); virtual;
end;
TV00844188 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  procedure dep_008394B8(P0: TObject);
  procedure dep_0084427C;
  function dep_00844234: TW00844188_2;
  procedure sub_00844188(A: TW00844188_0);
end;
TW00844188_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7(P0: TObject); virtual;
end;
implementation
procedure TW00844188_0.V0;
begin end;
procedure TW00844188_0.V1;
begin end;
procedure TW00844188_0.V2;
begin end;
procedure TW00844188_0.V3(var P0; P1: Integer);
begin end;
procedure TV00844188.dep_008394B8(P0: TObject);
begin end;
procedure TV00844188.dep_0084427C;
begin end;
function TV00844188.dep_00844234: TW00844188_2;
begin Result := nil; end;
procedure TW00844188_2.V0;
begin end;
procedure TW00844188_2.V1;
begin end;
procedure TW00844188_2.V2;
begin end;
procedure TW00844188_2.V3;
begin end;
procedure TW00844188_2.V4;
begin end;
procedure TW00844188_2.V5;
begin end;
procedure TW00844188_2.V6;
begin end;
procedure TW00844188_2.V7(P0: TObject);
begin end;
procedure TV00844188.sub_00844188(A: TW00844188_0);
var S0: Integer; I0: Integer;
begin
  if A = nil then Exit;
  dep_008394B8(A);
  dep_0084427C;
  A.V3(S0, 4);
  for I0 := 0 to (S0 - 1) do begin
dep_00844234.V7(A);
end;
  A.V3(F10, 1);
end;
end.

unit GB00843D24;
interface
type
TW00843D24_0 = class;
TV00843D24 = class;
TW00843D24_2 = class;
TW00843D24_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
end;
TV00843D24 = class(TObject)
  procedure dep_00839488(P0: TObject);
  function dep_00843E5C: Integer;
  function dep_00843E04(P0: Integer): TW00843D24_2;
  procedure sub_00843D24(A: TW00843D24_0);
end;
TW00843D24_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6(P0: TObject); virtual;
end;
implementation
procedure TW00843D24_0.V0;
begin end;
procedure TW00843D24_0.V1;
begin end;
procedure TW00843D24_0.V2;
begin end;
procedure TW00843D24_0.V3;
begin end;
procedure TW00843D24_0.V4(var P0; P1: Integer);
begin end;
procedure TV00843D24.dep_00839488(P0: TObject);
begin end;
function TV00843D24.dep_00843E5C: Integer;
begin Result := 0; end;
function TV00843D24.dep_00843E04(P0: Integer): TW00843D24_2;
begin Result := nil; end;
procedure TW00843D24_2.V0;
begin end;
procedure TW00843D24_2.V1;
begin end;
procedure TW00843D24_2.V2;
begin end;
procedure TW00843D24_2.V3;
begin end;
procedure TW00843D24_2.V4;
begin end;
procedure TW00843D24_2.V5;
begin end;
procedure TW00843D24_2.V6(P0: TObject);
begin end;
procedure TV00843D24.sub_00843D24(A: TW00843D24_0);
var S4: Integer; L0: Integer; I1: Integer; T0: TW00843D24_2;
begin
  if A = nil then Exit;
  dep_00839488(A);
  S4 := dep_00843E5C;
  A.V4(S4, 4);
  L0 := dep_00843E5C;
  for I1 := 0 to (L0 - 1) do begin
T0 := dep_00843E04(I1);
if T0 <> nil then begin
T0.V6(A);
end;
end;
end;
end.

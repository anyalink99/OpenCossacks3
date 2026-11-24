unit GB00844110;
interface
type
TW00844110_0 = class;
TV00844110 = class;
TW00844110_2 = class;
TW00844110_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
end;
TV00844110 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  procedure dep_00839488(P0: TObject);
  function dep_008442B0: Integer;
  function dep_00844258(P0: Integer): TW00844110_2;
  procedure sub_00844110(A: TW00844110_0);
end;
TW00844110_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6(P0: TObject); virtual;
end;
implementation
procedure TW00844110_0.V0;
begin end;
procedure TW00844110_0.V1;
begin end;
procedure TW00844110_0.V2;
begin end;
procedure TW00844110_0.V3;
begin end;
procedure TW00844110_0.V4(var P0; P1: Integer);
begin end;
procedure TV00844110.dep_00839488(P0: TObject);
begin end;
function TV00844110.dep_008442B0: Integer;
begin Result := 0; end;
function TV00844110.dep_00844258(P0: Integer): TW00844110_2;
begin Result := nil; end;
procedure TW00844110_2.V0;
begin end;
procedure TW00844110_2.V1;
begin end;
procedure TW00844110_2.V2;
begin end;
procedure TW00844110_2.V3;
begin end;
procedure TW00844110_2.V4;
begin end;
procedure TW00844110_2.V5;
begin end;
procedure TW00844110_2.V6(P0: TObject);
begin end;
procedure TV00844110.sub_00844110(A: TW00844110_0);
var S4: Integer; L0: Integer; I1: Integer; T0: TW00844110_2;
begin
  if A = nil then Exit;
  dep_00839488(A);
  S4 := dep_008442B0;
  A.V4(S4, 4);
  L0 := dep_008442B0;
  for I1 := 0 to (L0 - 1) do begin
T0 := dep_00844258(I1);
if T0 <> nil then begin
T0.V6(A);
end;
end;
  A.V4(F10, 1);
end;
end.

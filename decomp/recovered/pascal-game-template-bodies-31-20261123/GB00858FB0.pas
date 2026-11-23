unit GB00858FB0;
interface
type
TW00858FB0_0 = class;
TW00858FB0_1 = class;
TV00858FB0 = class;
TW00858FB0_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
end;
TW00858FB0_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV00858FB0 = class(TObject)
  F4: TW00858FB0_1;
  function dep_008590E0(P0: Integer): Integer;
  procedure sub_00858FB0(A: TW00858FB0_0);
end;
procedure dep_00858B44(P0: Integer; P1: TObject);
implementation
procedure TW00858FB0_0.V0;
begin end;
procedure TW00858FB0_0.V1;
begin end;
procedure TW00858FB0_0.V2;
begin end;
procedure TW00858FB0_0.V3;
begin end;
procedure TW00858FB0_0.V4(var P0; P1: Integer);
begin end;
function TV00858FB0.dep_008590E0(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00858B44(P0: Integer; P1: TObject);
begin end;
procedure TV00858FB0.sub_00858FB0(A: TW00858FB0_0);
var S4: Integer; I0: Integer;
begin
  if A = nil then Exit;
  S4 := F4.FC;
  A.V4(S4, 4);
  for I0 := 0 to (S4 - 1) do begin
dep_00858B44(dep_008590E0(I0), A);
end;
end;
end.

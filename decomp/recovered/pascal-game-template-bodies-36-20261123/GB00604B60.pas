unit GB00604B60;
interface
type
TW00604B60_0 = class;
TV00604B60 = class;
TW00604B60_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(P0: Integer); virtual;
end;
TV00604B60 = class(TObject)
  function dep_00425DE4: TW00604B60_0;
  procedure sub_00604B60;
end;
implementation
procedure TW00604B60_0.V0;
begin end;
procedure TW00604B60_0.V1;
begin end;
procedure TW00604B60_0.V2;
begin end;
procedure TW00604B60_0.V3;
begin end;
procedure TW00604B60_0.V4(P0: Integer);
begin end;
function TV00604B60.dep_00425DE4: TW00604B60_0;
begin Result := nil; end;
procedure TV00604B60.sub_00604B60;
var L0: TW00604B60_0;
begin
  L0 := dep_00425DE4;
  L0.V4(0);
  L0.Free;
end;
end.

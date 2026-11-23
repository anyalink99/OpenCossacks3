unit GB0083F294;
interface
type
TW0083F294_0 = class;
TV0083F294 = class;
TW0083F294_2 = class;
TW0083F294_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
end;
TV0083F294 = class(TObject)
  procedure dep_00839488(P0: TObject);
  function dep_0083F088: Integer;
  function dep_0083F060(P0: Integer): TW0083F294_2;
  procedure sub_0083F294(A: TW0083F294_0);
end;
TW0083F294_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6(P0: TObject); virtual;
end;
implementation
procedure TW0083F294_0.V0;
begin end;
procedure TW0083F294_0.V1;
begin end;
procedure TW0083F294_0.V2;
begin end;
procedure TW0083F294_0.V3;
begin end;
procedure TW0083F294_0.V4(var P0; P1: Integer);
begin end;
procedure TV0083F294.dep_00839488(P0: TObject);
begin end;
function TV0083F294.dep_0083F088: Integer;
begin Result := 0; end;
function TV0083F294.dep_0083F060(P0: Integer): TW0083F294_2;
begin Result := nil; end;
procedure TW0083F294_2.V0;
begin end;
procedure TW0083F294_2.V1;
begin end;
procedure TW0083F294_2.V2;
begin end;
procedure TW0083F294_2.V3;
begin end;
procedure TW0083F294_2.V4;
begin end;
procedure TW0083F294_2.V5;
begin end;
procedure TW0083F294_2.V6(P0: TObject);
begin end;
procedure TV0083F294.sub_0083F294(A: TW0083F294_0);
var S4: Integer; I0: Integer;
begin
  if A = nil then Exit;
  dep_00839488(A);
  S4 := dep_0083F088;
  A.V4(S4, 4);
  for I0 := 0 to (S4 - 1) do begin
dep_0083F060(I0).V6(A);
end;
end;
end.

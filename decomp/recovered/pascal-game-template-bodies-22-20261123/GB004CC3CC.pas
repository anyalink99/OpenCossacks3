unit GB004CC3CC;
interface
type
TW004CC3CC_0 = class;
TV004CC3CC = class;
TW004CC3CC_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TV004CC3CC = class(TObject)
  function dep_004CC3E4: TW004CC3CC_0;
  procedure sub_004CC3CC(A: Integer);
end;
implementation
procedure TW004CC3CC_0.V0;
begin end;
procedure TW004CC3CC_0.V1;
begin end;
procedure TW004CC3CC_0.V2(P0: Integer);
begin end;
function TV004CC3CC.dep_004CC3E4: TW004CC3CC_0;
begin Result := nil; end;
procedure TV004CC3CC.sub_004CC3CC(A: Integer);
begin
  dep_004CC3E4.V2(A);
end;
end.

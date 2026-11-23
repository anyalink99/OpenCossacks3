unit GB004EF0F0;
interface
type
TW004EF0F0_0 = class;
TV004EF0F0 = class;
TW004EF0F0_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TV004EF0F0 = class(TObject)
  function dep_004EF108: TW004EF0F0_0;
  procedure sub_004EF0F0(A: Integer);
end;
implementation
procedure TW004EF0F0_0.V0;
begin end;
procedure TW004EF0F0_0.V1;
begin end;
procedure TW004EF0F0_0.V2(P0: Integer);
begin end;
function TV004EF0F0.dep_004EF108: TW004EF0F0_0;
begin Result := nil; end;
procedure TV004EF0F0.sub_004EF0F0(A: Integer);
begin
  dep_004EF108.V2(A);
end;
end.

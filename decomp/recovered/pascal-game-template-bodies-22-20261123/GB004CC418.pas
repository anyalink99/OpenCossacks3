unit GB004CC418;
interface
type
TW004CC418_0 = class;
TV004CC418 = class;
TW004CC418_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TV004CC418 = class(TObject)
  function dep_004CC430: TW004CC418_0;
  procedure sub_004CC418(A: Integer);
end;
implementation
procedure TW004CC418_0.V0;
begin end;
procedure TW004CC418_0.V1;
begin end;
procedure TW004CC418_0.V2(P0: Integer);
begin end;
function TV004CC418.dep_004CC430: TW004CC418_0;
begin Result := nil; end;
procedure TV004CC418.sub_004CC418(A: Integer);
begin
  dep_004CC430.V2(A);
end;
end.

unit GB004EA920;
interface
type
TW004EA920_0 = class;
TV004EA920 = class;
TW004EA920_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TV004EA920 = class(TObject)
  function dep_004EA8F4: TW004EA920_0;
  procedure sub_004EA920(A: Integer);
end;
implementation
procedure TW004EA920_0.V0;
begin end;
procedure TW004EA920_0.V1;
begin end;
procedure TW004EA920_0.V2(P0: Integer);
begin end;
function TV004EA920.dep_004EA8F4: TW004EA920_0;
begin Result := nil; end;
procedure TV004EA920.sub_004EA920(A: Integer);
begin
  dep_004EA8F4.V2(A);
end;
end.

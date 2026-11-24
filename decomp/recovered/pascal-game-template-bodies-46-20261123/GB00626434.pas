unit GB00626434;
interface
type
TW00626434_0 = class;
TV00626434 = class;
TW00626434_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00626434 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const P0: AnsiString); virtual;
  procedure sub_00626434(A: TW00626434_0; B: AnsiString);
end;
implementation
function TW00626434_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00626434.V0;
begin end;
procedure TV00626434.V1;
begin end;
procedure TV00626434.V2;
begin end;
procedure TV00626434.V3(const P0: AnsiString);
begin end;
procedure TV00626434.sub_00626434(A: TW00626434_0; B: AnsiString);
begin
  if not A.dep_0040BE30('Name') then Exit;
  V3(B);
end;
end.

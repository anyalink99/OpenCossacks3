unit GB00627998;
interface
type
TW00627998_0 = class;
TV00627998 = class;
TW00627998_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00627998 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const P0: AnsiString); virtual;
  procedure sub_00627998(A: TW00627998_0; B: AnsiString);
end;
implementation
function TW00627998_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00627998.V0;
begin end;
procedure TV00627998.V1;
begin end;
procedure TV00627998.V2;
begin end;
procedure TV00627998.V3(const P0: AnsiString);
begin end;
procedure TV00627998.sub_00627998(A: TW00627998_0; B: AnsiString);
begin
  if not A.dep_0040BE30('Name') then Exit;
  V3(B);
end;
end.

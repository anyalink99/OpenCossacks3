unit GB00626D40;
interface
type
TW00626D40_0 = class;
TV00626D40 = class;
TW00626D40_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00626D40 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const P0: AnsiString); virtual;
  procedure sub_00626D40(A: TW00626D40_0; B: AnsiString);
end;
implementation
function TW00626D40_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00626D40.V0;
begin end;
procedure TV00626D40.V1;
begin end;
procedure TV00626D40.V2;
begin end;
procedure TV00626D40.V3(const P0: AnsiString);
begin end;
procedure TV00626D40.sub_00626D40(A: TW00626D40_0; B: AnsiString);
begin
  if not A.dep_0040BE30('Name') then Exit;
  V3(B);
end;
end.

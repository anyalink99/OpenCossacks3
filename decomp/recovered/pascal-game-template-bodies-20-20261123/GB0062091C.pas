unit GB0062091C;
interface
type
TW0062091C_0 = class;
TV0062091C = class;
TW0062091C_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0062091C = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const P0: AnsiString); virtual;
  procedure sub_0062091C(A: TW0062091C_0; B: AnsiString);
end;
implementation
function TW0062091C_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0062091C.V0;
begin end;
procedure TV0062091C.V1;
begin end;
procedure TV0062091C.V2;
begin end;
procedure TV0062091C.V3(const P0: AnsiString);
begin end;
procedure TV0062091C.sub_0062091C(A: TW0062091C_0; B: AnsiString);
begin
  if not A.dep_0040BE30('Name') then Exit;
  V3(B);
end;
end.

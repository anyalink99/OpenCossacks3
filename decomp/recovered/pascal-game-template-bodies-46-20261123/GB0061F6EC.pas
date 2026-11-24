unit GB0061F6EC;
interface
type
TW0061F6EC_0 = class;
TV0061F6EC = class;
TW0061F6EC_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0061F6EC = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const P0: AnsiString); virtual;
  procedure sub_0061F6EC(A: TW0061F6EC_0; B: AnsiString);
end;
implementation
function TW0061F6EC_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0061F6EC.V0;
begin end;
procedure TV0061F6EC.V1;
begin end;
procedure TV0061F6EC.V2;
begin end;
procedure TV0061F6EC.V3(const P0: AnsiString);
begin end;
procedure TV0061F6EC.sub_0061F6EC(A: TW0061F6EC_0; B: AnsiString);
begin
  if not A.dep_0040BE30('Name') then Exit;
  V3(B);
end;
end.

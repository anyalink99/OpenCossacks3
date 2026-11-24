unit GB006D826C;
interface
type
TW006D826C_0 = class;
TV006D826C = class;
TW006D826C_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006D826C = class(TObject)
  procedure dep_006D8050(const P0: AnsiString);
  procedure sub_006D826C(A: TW006D826C_0; B: AnsiString);
end;
implementation
function TW006D826C_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006D826C.dep_006D8050(const P0: AnsiString);
begin end;
procedure TV006D826C.sub_006D826C(A: TW006D826C_0; B: AnsiString);
begin
  if not A.dep_0040BE30('MaterialName') then Exit;
  dep_006D8050(B);
end;
end.

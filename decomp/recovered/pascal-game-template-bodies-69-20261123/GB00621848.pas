unit GB00621848;
interface
type
TW00621848_0 = class;
TV00621848 = class;
TW00621848_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00621848 = class(TObject)
  procedure dep_0062183C(P0: Byte);
  procedure sub_00621848(A: TW00621848_0; B: Byte);
end;
implementation
function TW00621848_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00621848.dep_0062183C(P0: Byte);
begin end;
procedure TV00621848.sub_00621848(A: TW00621848_0; B: Byte);
begin
  if not A.dep_0040BE30('Enabled') then Exit;
  dep_0062183C(B);
end;
end.

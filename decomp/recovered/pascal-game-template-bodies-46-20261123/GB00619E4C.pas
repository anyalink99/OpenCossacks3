unit GB00619E4C;
interface
type
TW00619E4C_0 = class;
TV00619E4C = class;
TW00619E4C_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00619E4C = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const P0: AnsiString); virtual;
  procedure sub_00619E4C(A: TW00619E4C_0; B: AnsiString);
end;
implementation
function TW00619E4C_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00619E4C.V0;
begin end;
procedure TV00619E4C.V1;
begin end;
procedure TV00619E4C.V2;
begin end;
procedure TV00619E4C.V3(const P0: AnsiString);
begin end;
procedure TV00619E4C.sub_00619E4C(A: TW00619E4C_0; B: AnsiString);
begin
  if not A.dep_0040BE30('Name') then Exit;
  V3(B);
end;
end.

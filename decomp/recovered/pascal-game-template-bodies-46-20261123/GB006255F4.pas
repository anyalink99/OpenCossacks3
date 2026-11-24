unit GB006255F4;
interface
type
TW006255F4_0 = class;
TV006255F4 = class;
TW006255F4_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006255F4 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const P0: AnsiString); virtual;
  procedure sub_006255F4(A: TW006255F4_0; B: AnsiString);
end;
implementation
function TW006255F4_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006255F4.V0;
begin end;
procedure TV006255F4.V1;
begin end;
procedure TV006255F4.V2;
begin end;
procedure TV006255F4.V3(const P0: AnsiString);
begin end;
procedure TV006255F4.sub_006255F4(A: TW006255F4_0; B: AnsiString);
begin
  if not A.dep_0040BE30('Name') then Exit;
  V3(B);
end;
end.

unit GB00730F28;
interface
type
TW00730F28_0 = class;
TV00730F28 = class;
TW00730F28_0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; P1: Integer): AnsiString;
  function dep_00896B1C(const P0: AnsiString; P1: Single): Single;
end;
TV00730F28 = class(TObject)
  F4: AnsiString;
  F8: Single;
  procedure sub_00730F28(A: TW00730F28_0; B: Integer);
end;
implementation
function TW00730F28_0.dep_00896BAC(const P0: AnsiString; P1: Integer): AnsiString;
begin Result := ''; end;
function TW00730F28_0.dep_00896B1C(const P0: AnsiString; P1: Single): Single;
begin Result := 0; end;
procedure TV00730F28.sub_00730F28(A: TW00730F28_0; B: Integer);
begin
  if A = nil then Exit;
  F4 := A.dep_00896BAC('ID', 0);
  F8 := A.dep_00896B1C('Frequency', 0.0);
end;
end.

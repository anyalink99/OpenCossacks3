unit GB0062279C;
interface
type
TW0062279C_0 = class;
TV0062279C = class;
TW0062279C_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0062279C = class(TObject)
  function dep_00622824: Integer;
  function sub_0062279C(A: TW0062279C_0): Integer;
end;
implementation
function TW0062279C_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV0062279C.dep_00622824: Integer;
begin Result := 0; end;
function TV0062279C.sub_0062279C(A: TW0062279C_0): Integer;
begin
  if A.dep_0040BE30('GetCount') then begin
Result := dep_00622824;
Exit;
end;
  Result := 0;
end;
end.

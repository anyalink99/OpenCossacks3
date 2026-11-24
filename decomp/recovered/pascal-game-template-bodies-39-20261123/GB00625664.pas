unit GB00625664;
interface
type
TW00625664_0 = class;
TV00625664 = class;
TW00625664_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00625664 = class(TObject)
  function dep_006256EC: Integer;
  function sub_00625664(A: TW00625664_0): Integer;
end;
implementation
function TW00625664_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV00625664.dep_006256EC: Integer;
begin Result := 0; end;
function TV00625664.sub_00625664(A: TW00625664_0): Integer;
begin
  if A.dep_0040BE30('GetCount') then begin
Result := dep_006256EC;
Exit;
end;
  Result := 0;
end;
end.

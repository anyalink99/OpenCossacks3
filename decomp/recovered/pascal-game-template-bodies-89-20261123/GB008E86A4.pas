unit GB008E86A4;
interface
type
TW0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
end;
TL = class(TObject)
  function dep_008990A4(I: Integer): TW0;
end;
TX = class(TObject)
  F4: TL;
  function sub_008E86A4: AnsiString;
end;
implementation
function TW0.dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString; begin Result := ''; end;
function TL.dep_008990A4(I: Integer): TW0; begin Result := nil; end;
function TX.sub_008E86A4: AnsiString;
begin
  Result := F4.dep_008990A4(0).dep_00896BAC('resource.form.locale', '');
end;
end.

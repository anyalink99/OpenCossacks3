unit GB0078D808;
interface
type
TV0078D808 = class;
TV0078D808 = class(TObject)
  function dep_0078D610: Boolean;
  function dep_0078D690: Boolean;
  function sub_0078D808: Boolean;
end;
implementation
function TV0078D808.dep_0078D610: Boolean;
begin Result := False; end;
function TV0078D808.dep_0078D690: Boolean;
begin Result := False; end;
function TV0078D808.sub_0078D808: Boolean;
begin
  if dep_0078D610 then begin
Result := True;
Exit;
end;
  if dep_0078D690 then begin
Result := True;
end else begin
Result := False;
end;
end;
end.

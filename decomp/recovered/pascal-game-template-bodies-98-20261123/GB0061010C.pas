unit GB0061010C;
interface
type TV = class(TObject)
  function dep_00846A44: AnsiString;
end;
procedure sub_0061010C(P: TV; var S: AnsiString); stdcall;
implementation
function TV.dep_00846A44: AnsiString; begin Result := ''; end;
procedure sub_0061010C(P: TV; var S: AnsiString); stdcall;
begin
  try
    if P <> nil then
    begin
      S := P.dep_00846A44;
    end;
  except
  end;
end;
end.

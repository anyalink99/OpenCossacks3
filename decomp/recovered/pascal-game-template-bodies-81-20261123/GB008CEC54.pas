unit GB008CEC54;
interface
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
procedure dep_008CECB0(const S: AnsiString; L: Integer);
procedure sub_008CEC54(const Fmt: AnsiString; const Args: array of const; L: Integer);
implementation
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin Result := ''; end;
procedure dep_008CECB0(const S: AnsiString; L: Integer); begin end;
procedure sub_008CEC54(const Fmt: AnsiString; const Args: array of const; L: Integer);
begin
  dep_008CECB0(dep_0040DDF8(Fmt, Args), L);
end;
end.

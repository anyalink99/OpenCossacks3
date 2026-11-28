unit GB004066BC;
interface
procedure dep_0040555C(var Dest: AnsiString; Source: PWideChar; Length: Integer);
procedure WideCharLenToStrVar(Source: PWideChar; SourceLen: Integer; var Dest: string);
implementation
procedure dep_0040555C(var Dest: AnsiString; Source: PWideChar; Length: Integer); begin end;
procedure WideCharLenToStrVar(Source: PWideChar; SourceLen: Integer;
  var Dest: string);
begin
  dep_0040555C(Dest, Source, SourceLen);
end;
end.

unit GB004066C8;
interface
procedure dep_004066BC(Source: PWideChar; SourceLen: Integer; var Dest: string);
procedure OleStrToStrVar(Source: PWideChar; var Dest: string);
implementation
procedure dep_004066BC(Source: PWideChar; SourceLen: Integer; var Dest: string); begin end;
procedure OleStrToStrVar(Source: PWideChar; var Dest: string);
begin
  dep_004066BC(Source, Length(WideString(Pointer(Source))), Dest);
end;
end.

unit GB004038D0;
interface
procedure dep_00403104(const Source; var Dest; Count: Integer);
procedure _PStrCpy(Dest: PShortString; Source: PShortString);
implementation
procedure dep_00403104(const Source; var Dest; Count: Integer); begin end;
procedure _PStrCpy(Dest: PShortString; Source: PShortString);
begin
  dep_00403104(Source^, Dest^, Byte(Source^[0])+1);
end;
end.

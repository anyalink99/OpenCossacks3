unit GB00403EBC;
interface
procedure dep_00403EC8(Dest: PShortString; const Source: PChar; MaxLen: Integer);
procedure __CToPasStr(Dest: PShortString; const Source: PChar);
implementation
procedure dep_00403EC8(Dest: PShortString; const Source: PChar; MaxLen: Integer); begin end;
procedure       __CToPasStr(Dest: PShortString; const Source: PChar);
begin
  dep_00403EC8(Dest, Source, 255);
end;
end.

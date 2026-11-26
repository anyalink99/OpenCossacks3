unit GB0060DCD8;
interface
procedure dep_008CE5EC(const S: AnsiString);
procedure sub_0060DCD8(const A: AnsiString); stdcall;
implementation
procedure dep_008CE5EC(const S: AnsiString); begin end;
procedure sub_0060DCD8(const A: AnsiString); stdcall;
begin
  dep_008CE5EC('----- ' + A + ' -----');
end;
end.

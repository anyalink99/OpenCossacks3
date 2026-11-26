unit GB0060DB3C;
interface
var dep_008FA30C: TObject;
procedure dep_008CE5EC(const S: AnsiString);
procedure dep_00891628(O: TObject);
procedure sub_0060DB3C(const S: AnsiString); stdcall;
implementation
procedure dep_008CE5EC(const S: AnsiString); begin end;
procedure dep_00891628(O: TObject); begin end;
procedure sub_0060DB3C(const S: AnsiString); stdcall;
begin
  dep_008CE5EC('----- ' + S + ' -----');
  dep_00891628(dep_008FA30C);
end;
end.

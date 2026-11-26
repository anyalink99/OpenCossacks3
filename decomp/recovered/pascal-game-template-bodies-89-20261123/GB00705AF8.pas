unit GB00705AF8;
//SYM sub_00705AF8
interface
var dep_008FC540: Pointer; dep_00905138: AnsiString;
procedure dep_00403B84(P: Pointer; var S: AnsiString);
procedure sub_00705AF8(var S: AnsiString); stdcall;
implementation
procedure dep_00403B84(P: Pointer; var S: AnsiString); begin end;
procedure sub_00705AF8(var S: AnsiString); stdcall;
begin
  dep_00403B84(dep_008FC540, S);
  dep_00905138 := dep_00905138 + S;
end;
end.

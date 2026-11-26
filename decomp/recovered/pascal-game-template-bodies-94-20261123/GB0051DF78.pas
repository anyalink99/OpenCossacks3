unit GB0051DF78;
interface
procedure sub_0051DF78(var S: AnsiString; V: Single); stdcall;
function dep_0040EA70(V: Extended): AnsiString;
implementation
function dep_0040EA70(V: Extended): AnsiString; begin end;
procedure sub_0051DF78(var S: AnsiString; V: Single); stdcall;
begin
  S := dep_0040EA70(V);
end;
end.

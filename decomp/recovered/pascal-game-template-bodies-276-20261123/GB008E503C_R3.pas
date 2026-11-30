unit GB008E503C_R3;
{ _Unit453: clears the unit's per-thread string pair (S := ''; W := ''). }
interface
threadvar
  dep_0090D018: AnsiString;
  dep_0090D01C: WideString;
procedure sub_008E503C;
implementation
procedure sub_008E503C;
begin
  dep_0090D018 := '';
  dep_0090D01C := '';
end;
end.

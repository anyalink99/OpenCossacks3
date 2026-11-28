unit GB008E56F4;
{$G+}
interface
uses GC008E56F4;
var
  dep_00905F74: Boolean;
  dep_00905F75: Boolean;
  dep_00905F76: Boolean;
  dep_00905F77: Boolean;
procedure sub_008E56F4;
implementation
var
  S: AnsiString;
procedure sub_008E56F4;
begin end;
initialization
  dep_00905F74 := dep_008F27F0 = 2;
  dep_00905F75 := (dep_008F27F4 = 5) and (dep_008F27F8 >= 1) or (dep_008F27F4 > 5);
  dep_00905F76 := (dep_008F27F4 = 5) and (dep_008F27F8 >= 2) or (dep_008F27F4 > 5);
  dep_00905F77 := dep_008F27F4 >= 6;
finalization
end.

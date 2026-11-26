unit GB004133AC;
interface
type
TCR = record A, B, C, D: Cardinal; end;
var
  dep_008FF9D8: set of 0..15;
procedure dep_004131DC(Fn: Cardinal; var R: TCR);
procedure sub_004133AC;
implementation
procedure dep_004131DC(Fn: Cardinal; var R: TCR); begin end;
procedure sub_004133AC;
var R: TCR; D: Cardinal;
begin
  dep_004131DC($80000001, R);
  D := R.D;
  if (D and $20000000) <> 0 then Include(dep_008FF9D8, 12);
  if (D and $400000) <> 0 then Include(dep_008FF9D8, 13);
  if (D and $40000000) <> 0 then Include(dep_008FF9D8, 14);
  if (D and $80000000) <> 0 then Include(dep_008FF9D8, 15);
end;
end.

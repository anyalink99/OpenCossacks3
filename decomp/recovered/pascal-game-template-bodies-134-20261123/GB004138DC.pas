unit GB004138DC;
interface
type TCR = record A, B, C, D: Cardinal; end;
var dep_008FF9C4: array[0..$13] of Byte; dep_008FF9D8: Word; dep_008FF9DA: Word;
function dep_0041318C: Boolean;
function dep_004131A4: Boolean;
procedure dep_004131DC(A: Cardinal; var R: TCR);
procedure dep_004131F8;
procedure dep_00413280;
procedure dep_0041340C;
procedure dep_004133AC;
procedure dep_00413890;
procedure dep_00413804;
procedure sub_004138DC;
implementation
function dep_0041318C: Boolean; begin Result := False; end;
function dep_004131A4: Boolean; begin Result := False; end;
procedure dep_004131DC(A: Cardinal; var R: TCR); begin end;
procedure dep_004131F8; begin end;
procedure dep_00413280; begin end;
procedure dep_0041340C; begin end;
procedure dep_004133AC; begin end;
procedure dep_00413890; begin end;
procedure dep_00413804; begin end;
procedure sub_004138DC;
var R: TCR; N: Cardinal;
begin
  FillChar(dep_008FF9C4, $18, 0);
  try
    if not dep_0041318C then
    begin
      if dep_004131A4 then dep_008FF9D8 := dep_008FF9D8 or 1;
    end
    else
    begin
      dep_004131DC(0, R);
      N := R.A;
      dep_004131F8;
      if N >= 1 then dep_00413280;
      if N >= 2 then dep_0041340C;
      dep_004131DC($80000000, R);
      N := R.A;
      if N >= $80000001 then dep_004133AC;
      if dep_008FF9D8 and $80 <> 0 then dep_00413890;
      if N >= $80000006 then dep_00413804;
    end;
  except
  end;
end;
end.

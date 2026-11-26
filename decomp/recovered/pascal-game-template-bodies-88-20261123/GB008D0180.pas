unit GB008D0180;
//sym GB008D0180
//keepname @sub_008D0180
interface
type
TD00404544 = class(TObject)
  Pad: array[0..$1D-5] of Byte;
  F1D: Boolean;
  constructor dep_00404544;
  procedure dep_00427C4C(A: Boolean);
end;
TD00404544C = class of TD00404544;
var
  dep_004229D8: TD00404544C;
  dep_00905C04, dep_00905C05: Boolean;
  dep_00905C08: Integer;
  dep_00905C0C: Boolean;
  dep_00905C10: AnsiString;
  dep_00905C30, dep_00905C31: Boolean;
  dep_00905C34: TD00404544;
  dep_00905C38: Boolean;
procedure dep_008CE448;
procedure dep_008CE730;
procedure dep_008CF16C;
procedure sub_008D0180;
implementation
constructor TD00404544.dep_00404544; begin end;
procedure TD00404544.dep_00427C4C(A: Boolean); begin end;
procedure dep_008CE448; begin end;
procedure dep_008CE730; begin end;
procedure dep_008CF16C; begin end;
procedure sub_008D0180;
begin end;
initialization
  dep_00905C30 := False;
  dep_00905C31 := False;
  dep_00905C34 := dep_004229D8.dep_00404544;
  dep_00905C34.dep_00427C4C(False);
  dep_00905C34.F1D := True;
  dep_00905C38 := False;
  dep_00905C04 := False;
  dep_00905C05 := False;
  dep_00905C08 := 0;
  dep_00905C0C := True;
  dep_00905C10 := '';
  dep_008CE448;
  dep_008CE730;
  dep_008CF16C;
finalization
end.

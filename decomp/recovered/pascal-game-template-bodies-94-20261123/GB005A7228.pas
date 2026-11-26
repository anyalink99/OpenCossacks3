unit GB005A7228;
interface
type
TX = class(TObject)
  Pad0: array[0..$1C0-5] of Byte;
  F1C0: AnsiString;
  Pad1: array[0..$278-$1C4-1] of Byte;
  F278: Integer;
  Pad2: array[0..3] of Byte;
  F280: Integer;
  F284: AnsiString;
  Pad3: array[0..3] of Byte;
  F28C: Boolean;
  procedure dep_00869EF0(var Key: Char);
  procedure sub_005A7228(var Key: Char);
end;
var
  dep_00903F94: Single;
  dep_00903F98: Boolean;
implementation
procedure TX.dep_00869EF0(var Key: Char); begin end;
procedure TX.sub_005A7228(var Key: Char);
begin
  dep_00869EF0(Key);
  dep_00903F98 := True;
  dep_00903F94 := 0.25;
  if ((Key >= #32) or ((Key = #13) and F28C)) and ((F280 = 0) or (Length(F1C0) < F280))
    and ((F284 = '') or (Pos(Key, F284) > 0) or ((Key = #13) and F28C)) then begin
    Insert(Key, F1C0, F278);
    Inc(F278);
  end;
end;
end.

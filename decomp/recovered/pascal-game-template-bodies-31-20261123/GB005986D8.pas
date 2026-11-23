unit GB005986D8;
interface
type
TV005986D8 = class;
TV005986D8 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: Integer;
  F28: Single;
  Pad1: array[0..15] of Byte;
  F3C: Single;
  Pad2: array[0..15] of Byte;
  F50: Single;
  function dep_00597FBC: Integer;
  procedure dep_00597FCC;
  procedure dep_00598138;
  procedure sub_005986D8(A: Integer; B: Integer; S0: Single);
end;
implementation
function TV005986D8.dep_00597FBC: Integer;
begin Result := 0; end;
procedure TV005986D8.dep_00597FCC;
begin end;
procedure TV005986D8.dep_00598138;
begin end;
procedure TV005986D8.sub_005986D8(A: Integer; B: Integer; S0: Single);
begin
  if dep_00597FBC <= 0 then Exit;
  dep_00597FCC;
  dep_00598138;
  if F50 <= 0.0 then Exit;
  F28 := (((((2.0 * F3C) + 1.0) * F50) * (F24 / 1000.0)) / S0);
end;
end.

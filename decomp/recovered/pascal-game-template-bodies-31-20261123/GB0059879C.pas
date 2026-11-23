unit GB0059879C;
interface
type
TV0059879C = class;
TV0059879C = class(TObject)
  Pad0: array[0..39] of Byte;
  F2C: Integer;
  F30: Single;
  Pad1: array[0..7] of Byte;
  F3C: Single;
  Pad2: array[0..19] of Byte;
  F54: Single;
  function dep_00597FBC: Integer;
  procedure dep_00597FCC;
  procedure dep_00598138;
  procedure sub_0059879C(A: Integer; B: Integer; S0: Single);
end;
implementation
function TV0059879C.dep_00597FBC: Integer;
begin Result := 0; end;
procedure TV0059879C.dep_00597FCC;
begin end;
procedure TV0059879C.dep_00598138;
begin end;
procedure TV0059879C.sub_0059879C(A: Integer; B: Integer; S0: Single);
begin
  if dep_00597FBC <= 0 then Exit;
  dep_00597FCC;
  dep_00598138;
  if F54 <= 0.0 then Exit;
  F30 := (((((2.0 * F3C) + 1.0) * F54) * (F2C / 1000.0)) / S0);
end;
end.

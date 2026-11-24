unit GB007764C8;
interface
type
TV007764C8 = class;
TV007764C8 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Single;
  F34: Single;
  Pad1: array[0..7] of Byte;
  F40: Integer;
  function dep_007764FC: Boolean;
  procedure sub_007764C8(A: Integer; B: Integer; S0: Single);
end;
implementation
function TV007764C8.dep_007764FC: Boolean;
begin Result := False; end;
procedure TV007764C8.sub_007764C8(A: Integer; B: Integer; S0: Single);
begin
  if not dep_007764FC then Exit;
  F34 := (F34 + S0);
  if F34 <= F30 then Exit;
  F34 := 0.0;
  F40 := (F40 - 1);
end;
end.

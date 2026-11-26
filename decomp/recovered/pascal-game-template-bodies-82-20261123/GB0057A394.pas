unit GB0057A394;
interface
type
TCam = class(TObject)
  procedure dep_004CE96C(A: Single; B: Single);
end;
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: Integer;
  F4C: Integer;
  function dep_00579FAC: TCam;
  procedure sub_0057A394(Value: Single);
end;
implementation
procedure TCam.dep_004CE96C(A: Single; B: Single); begin end;
function TX.dep_00579FAC: TCam; begin Result := nil; end;
procedure TX.sub_0057A394(Value: Single);
begin
  if dep_00579FAC <> nil then
    if F48 < F4C then
      dep_00579FAC.dep_004CE96C(Value, F48)
    else
      dep_00579FAC.dep_004CE96C(Value, F4C);
end;
end.

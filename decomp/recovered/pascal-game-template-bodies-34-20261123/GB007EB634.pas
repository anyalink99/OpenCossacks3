unit GB007EB634;
interface
type
TV007EB634 = class;
TV007EB634 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Integer;
  F24: Integer;
  function dep_00425DDC: Integer;
  function sub_007EB634: Boolean;
end;
implementation
function TV007EB634.dep_00425DDC: Integer;
begin Result := 0; end;
function TV007EB634.sub_007EB634: Boolean;
begin
  if (F24 <= 0) or (F20 < 0) or (dep_00425DDC <= F20) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.

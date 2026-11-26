unit GB007FFA9C;
interface
type
TX = class(TObject)
  Pad0: array[0..$BC-5] of Byte;
  FBC: Single;
  function sub_007FFA9C: Boolean;
end;
implementation
function TX.sub_007FFA9C: Boolean;
begin
  Result := Abs(FBC - 3.55) > 0.0001;
end;
end.

unit GB00872DBC;
interface
type
TX = class(TObject)
  function dep_00872E90: Single;
  function dep_00872E1C: Single;
  function sub_00872DBC: Single;
end;
implementation
function TX.dep_00872E90: Single; begin Result := 0; end;
function TX.dep_00872E1C: Single; begin Result := 0; end;
function TX.sub_00872DBC: Single;
begin
  Result := dep_00872E90 / dep_00872E1C;
end;
end.

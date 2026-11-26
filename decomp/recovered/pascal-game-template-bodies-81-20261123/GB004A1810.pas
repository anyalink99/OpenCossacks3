unit GB004A1810;
//sym TX.sub_004A1810
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Double;
  function V0: Int64; virtual;
  function dep_00427C64: Int64;
  function sub_004A1810: Integer;
end;
implementation
function TX.V0: Int64; begin Result := 0; end;
function TX.dep_00427C64: Int64; begin Result := 0; end;
function TX.sub_004A1810: Integer;
var Save: Double;
begin
  Save := F8;
  F8 := 0;
  Result := Round(100 / V0 * dep_00427C64);
  F8 := Save;
end;
end.

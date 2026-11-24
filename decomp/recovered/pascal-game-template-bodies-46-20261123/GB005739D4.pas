unit GB005739D4;
interface
type
TW005739D4_0 = class;
TV005739D4 = class;
TW005739D4_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV005739D4 = class(TObject)
  function dep_00573968: TW005739D4_0;
  function sub_005739D4: Integer;
end;
procedure dep_00567E24(P0: TObject);
implementation
function TV005739D4.dep_00573968: TW005739D4_0;
begin Result := nil; end;
procedure dep_00567E24(P0: TObject);
begin end;
function TV005739D4.sub_005739D4: Integer;
var L0: Integer;
begin
  L0 := 0;
  if Pointer(dep_00573968) <> nil then begin
L0 := dep_00573968.FC;
dep_00567E24(dep_00573968);
end;
  Result := L0;
end;
end.

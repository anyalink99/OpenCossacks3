unit GB00573A00;
interface
type
TW00573A00_0 = class;
TV00573A00 = class;
TW00573A00_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV00573A00 = class(TObject)
  function dep_00573968: TW00573A00_0;
  function sub_00573A00: Integer;
end;
procedure dep_00567A88(P0: TObject; P1: Byte);
implementation
function TV00573A00.dep_00573968: TW00573A00_0;
begin Result := nil; end;
procedure dep_00567A88(P0: TObject; P1: Byte);
begin end;
function TV00573A00.sub_00573A00: Integer;
var L0: Integer;
begin
  L0 := 0;
  if Pointer(dep_00573968) <> nil then begin
dep_00567A88(dep_00573968, 1);
L0 := dep_00573968.FC;
end;
  Result := L0;
end;
end.

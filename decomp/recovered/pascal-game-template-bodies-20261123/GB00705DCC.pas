unit GB00705DCC;
interface
type
TV00705DCC = class(TObject) Pad0: array[0..71] of Byte; FItem: Pointer;  function sub_00705DCC: Pointer; end;
function dep_00710258(A: Pointer): Pointer;
implementation
function dep_00710258(A: Pointer): Pointer;
begin Result := nil; end;
function TV00705DCC.sub_00705DCC: Pointer;
begin if FItem <> nil then Result := dep_00710258(FItem) else Result := nil; end;
end.

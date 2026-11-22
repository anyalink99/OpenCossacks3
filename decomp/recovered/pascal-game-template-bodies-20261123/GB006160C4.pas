unit GB006160C4;
interface
type
TV006160C4 = class(TObject) Pad0: array[0..31] of Byte; FItem: Pointer;  function sub_006160C4: Pointer; end;
function dep_00617330(A: Pointer): Pointer;
implementation
function dep_00617330(A: Pointer): Pointer;
begin Result := nil; end;
function TV006160C4.sub_006160C4: Pointer;
begin if FItem <> nil then Result := dep_00617330(FItem) else Result := nil; end;
end.

unit GB00547654;
interface
type
TV00547654 = class(TObject) FItem: Pointer;  function sub_00547654: Pointer; end;
function dep_00546B4C(A: Pointer): Pointer;
implementation
function dep_00546B4C(A: Pointer): Pointer;
begin Result := nil; end;
function TV00547654.sub_00547654: Pointer;
begin if FItem <> nil then Result := dep_00546B4C(FItem) else Result := nil; end;
end.

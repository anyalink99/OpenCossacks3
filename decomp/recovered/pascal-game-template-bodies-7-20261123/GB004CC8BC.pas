unit GB004CC8BC;
interface
type
TV004CC8BC = class;
TV004CC8BC = class(TObject)  function dep_004C49A8(B: Pointer): Pointer; function sub_004CC8BC(B: Pointer): TObject; end;
implementation
function TV004CC8BC.dep_004C49A8(B: Pointer): Pointer;
begin Result := nil; end;
function TV004CC8BC.sub_004CC8BC(B: Pointer): TObject;
begin Result := TObject(dep_004C49A8(B)); end;
end.

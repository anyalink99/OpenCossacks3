unit GB004CCCA0;
interface
type
TV004CCCA0 = class;
TV004CCCA0 = class(TObject)  function dep_004C49A8(B: Pointer): Pointer; function sub_004CCCA0(B: Pointer): TObject; end;
implementation
function TV004CCCA0.dep_004C49A8(B: Pointer): Pointer;
begin Result := nil; end;
function TV004CCCA0.sub_004CCCA0(B: Pointer): TObject;
begin Result := TObject(dep_004C49A8(B)); end;
end.

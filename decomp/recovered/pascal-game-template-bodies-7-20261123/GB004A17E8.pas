unit GB004A17E8;
interface
type
TV004A17E8 = class;
TV004A17E8 = class(TObject)  function dep_004A1750(B: Pointer): Pointer; function sub_004A17E8(B: Pointer): TObject; end;
implementation
function TV004A17E8.dep_004A1750(B: Pointer): Pointer;
begin Result := nil; end;
function TV004A17E8.sub_004A17E8(B: Pointer): TObject;
begin Result := TObject(dep_004A1750(B)); end;
end.

unit GB004A17FC;
interface
type
TV004A17FC = class;
TV004A17FC = class(TObject)  function dep_0040D240(B: Pointer): Pointer; function sub_004A17FC(B: Pointer): TObject; end;
implementation
function TV004A17FC.dep_0040D240(B: Pointer): Pointer;
begin Result := nil; end;
function TV004A17FC.sub_004A17FC(B: Pointer): TObject;
begin Result := TObject(dep_0040D240(B)); end;
end.

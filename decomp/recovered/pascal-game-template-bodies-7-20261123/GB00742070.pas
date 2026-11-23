unit GB00742070;
interface
type
TV00742070 = class;
TW00742070 = class;
TV00742070 = class(TObject)  function dep_00740748: TW00742070; function sub_00742070: Pointer; end;
TW00742070 = class(TObject) Pad0: array[0..307] of Byte; FX: Pointer;  end;
implementation
function TV00742070.dep_00740748: TW00742070;
begin Result := nil; end;
function TV00742070.sub_00742070: Pointer;
begin if dep_00740748 <> nil then Result := dep_00740748.FX else Result := nil; end;
end.

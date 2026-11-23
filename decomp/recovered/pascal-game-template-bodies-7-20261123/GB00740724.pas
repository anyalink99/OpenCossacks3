unit GB00740724;
interface
type
TV00740724 = class;
TW00740724 = class;
TV00740724 = class(TObject)  function dep_00740748: TW00740724; function sub_00740724: Pointer; end;
TW00740724 = class(TObject) Pad0: array[0..235] of Byte; FX: Pointer;  end;
implementation
function TV00740724.dep_00740748: TW00740724;
begin Result := nil; end;
function TV00740724.sub_00740724: Pointer;
begin if dep_00740748 <> nil then Result := dep_00740748.FX else Result := nil; end;
end.

unit GB00740700;
interface
type
TV00740700 = class;
TW00740700 = class;
TV00740700 = class(TObject)  function dep_00740748: TW00740700; function sub_00740700: Pointer; end;
TW00740700 = class(TObject) Pad0: array[0..195] of Byte; FX: Pointer;  end;
implementation
function TV00740700.dep_00740748: TW00740700;
begin Result := nil; end;
function TV00740700.sub_00740700: Pointer;
begin if dep_00740748 <> nil then Result := dep_00740748.FX else Result := nil; end;
end.

unit GB007406DC;
interface
type
TV007406DC = class;
TW007406DC = class;
TV007406DC = class(TObject)  function dep_00740748: TW007406DC; function sub_007406DC: Pointer; end;
TW007406DC = class(TObject) Pad0: array[0..175] of Byte; FX: Pointer;  end;
implementation
function TV007406DC.dep_00740748: TW007406DC;
begin Result := nil; end;
function TV007406DC.sub_007406DC: Pointer;
begin if dep_00740748 <> nil then Result := dep_00740748.FX else Result := nil; end;
end.

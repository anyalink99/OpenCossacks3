unit GC007CE9C0;
interface
type
TH = class(TObject)
  Pad0: array[0..$19B] of Byte;
  F1A0: TObject;
  Pad1: array[0..7] of Byte;
  F1AC: TObject;
end;
TGl = class(TObject)
  function dep_00710238: TH;
end;
var dep_008FA508: TGl;
implementation
function TGl.dep_00710238: TH; begin Result := nil; end;
end.

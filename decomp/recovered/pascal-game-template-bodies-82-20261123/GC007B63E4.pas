unit GC007B63E4;
interface
type
TH = class(TObject)
  function dep_0080FFE0(X, Z: Single): Single;
  function dep_0081118C(X, Z: Single): Single;
end;
T5C = class(TObject)
  function dep_00739BF8: TH;
end;
TG = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: T5C;
end;
var dep_008FA508: TG;
implementation
function TH.dep_0080FFE0(X, Z: Single): Single; begin Result := 0; end;
function TH.dep_0081118C(X, Z: Single): Single; begin Result := 0; end;
function T5C.dep_00739BF8: TH; begin Result := nil; end;
end.

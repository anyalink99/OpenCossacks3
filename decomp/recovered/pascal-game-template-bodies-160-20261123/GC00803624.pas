unit GC00803624;
interface
type
TOb = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TObject;
  function dep_0075F3C0: Byte;
end;
TGM = class(TObject)
  function dep_0076046C(const S: AnsiString): TOb;
end;
var dep_008F4D4C: TGM;
implementation
function TOb.dep_0075F3C0: Byte; begin Result := 0; end;
function TGM.dep_0076046C(const S: AnsiString): TOb; begin Result := nil; end;
end.

unit GC0088A090;
interface
type
TP88 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TObject;
  function dep_0075F3C0: Byte;
end;
TG88 = class(TObject)
  function dep_0076046C(const S: AnsiString): TP88;
end;
var
  dep_008F4D4C: TG88;
implementation
function TP88.dep_0075F3C0: Byte; begin Result := 0; end;
function TG88.dep_0076046C(const S: AnsiString): TP88; begin Result := nil; end;
end.

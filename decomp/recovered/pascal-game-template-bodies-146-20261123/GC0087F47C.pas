unit GC0087F47C;
interface
type
TX = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TObject;
  function dep_0075F3C0: Byte;
end;
TM = class(TObject)
  function dep_0076046C(const S: AnsiString): TX;
end;
var dep_008F4D4C: TM;
var dep_008F5A78: array[0..5] of AnsiString;
implementation
function TX.dep_0075F3C0: Byte; begin Result := 0; end;
function TM.dep_0076046C(const S: AnsiString): TX; begin Result := nil; end;
end.

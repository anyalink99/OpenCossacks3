unit GC008849A0;
interface
type
TOo = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  function dep_00896BAC(const N, D: string): string;
  function dep_0075F3C0: Byte;
end;
TM = class(TObject)
  function dep_0076046C(const S: string): TOo;
end;
var
  dep_008F4D4C: TM;
implementation
function TOo.dep_00896BAC(const N, D: string): string; begin Result := D; end;
function TOo.dep_0075F3C0: Byte; begin Result := 0; end;
function TM.dep_0076046C(const S: string): TOo; begin Result := nil; end;
end.

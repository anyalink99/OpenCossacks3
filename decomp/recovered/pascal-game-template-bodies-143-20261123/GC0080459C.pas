unit GC0080459C;
interface
type TMI = class Pad0: array[0..$10-5] of Byte; F10: TObject; function dep_0075F3C0: Byte; end;
TMgr = class function dep_0076046C(const S: string): TMI; end;
var dep_008F4D4C: TMgr;
implementation
function TMI.dep_0075F3C0: Byte; begin Result := 0; end;
function TMgr.dep_0076046C(const S: string): TMI; begin Result := nil; end;
end.

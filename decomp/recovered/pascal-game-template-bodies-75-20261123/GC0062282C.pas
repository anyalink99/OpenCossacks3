unit GC0062282C;
interface
type
TQ = class(TObject)
  function dep_00828528(N: Integer): TObject;
end;
TM = class(TObject)
  function dep_0078F998(const A, B: AnsiString): TObject;
end;
TG = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TM;
  function dep_00710238: TQ;
end;
var dep_008FA508: TG;
implementation
function TQ.dep_00828528(N: Integer): TObject; begin Result := nil; end;
function TM.dep_0078F998(const A, B: AnsiString): TObject; begin Result := nil; end;
function TG.dep_00710238: TQ; begin Result := nil; end;
end.

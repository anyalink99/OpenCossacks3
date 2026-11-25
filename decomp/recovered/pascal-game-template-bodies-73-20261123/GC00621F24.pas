unit GC00621F24;
interface
type
TF60 = class(TObject)
  function dep_0078F998(const A, B: AnsiString): TObject;
end;
TG = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TF60;
  function dep_00710238: TObject;
end;
var dep_008FA508: TG;
implementation
function TF60.dep_0078F998(const A, B: AnsiString): TObject; begin Result := nil; end;
function TG.dep_00710238: TObject; begin Result := nil; end;
end.

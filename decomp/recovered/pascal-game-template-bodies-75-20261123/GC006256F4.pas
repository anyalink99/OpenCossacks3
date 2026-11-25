unit GC006256F4;
interface
type
T60 = class(TObject)
  function dep_0078F998(const A, B: AnsiString): TObject;
end;
T238 = class(TObject)
  function dep_00828528(N: Integer): TObject;
end;
TG = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: T60;
  function dep_00710238: T238;
end;
var dep_008FA508: TG;
implementation
function T60.dep_0078F998(const A, B: AnsiString): TObject; begin Result := nil; end;
function T238.dep_00828528(N: Integer): TObject; begin Result := nil; end;
function TG.dep_00710238: T238; begin Result := nil; end;
end.

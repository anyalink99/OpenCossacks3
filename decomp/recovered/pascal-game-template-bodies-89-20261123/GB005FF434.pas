unit GB005FF434;
interface
type
TB = class(TObject)
  Pad0: array[0..$11C-5] of Byte;
  F11C: Single;
end;
TA = class(TObject)
  function dep_00710280: TB;
end;
TOb = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TA;
end;
function sub_005FF434: Single;
function dep_00705944: TOb;
implementation
function TA.dep_00710280: TB; begin Result := nil; end;
function dep_00705944: TOb; begin Result := nil; end;
function sub_005FF434: Single;
begin
  Result := dep_00705944.F4C.dep_00710280.F11C;
end;
end.

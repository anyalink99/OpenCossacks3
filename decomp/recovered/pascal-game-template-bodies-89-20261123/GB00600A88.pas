unit GB00600A88;
interface
type
TB = class(TObject)
  Pad0: array[0..$3C0-5] of Byte;
  F3C0: Single;
end;
TA = class(TObject)
  function dep_00710280: TB;
end;
TOb = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TA;
end;
function sub_00600A88: Single;
function dep_00705944: TOb;
implementation
function TA.dep_00710280: TB; begin Result := nil; end;
function dep_00705944: TOb; begin Result := nil; end;
function sub_00600A88: Single;
begin
  Result := dep_00705944.F4C.dep_00710280.F3C0;
end;
end.

unit GB005FB48C;
interface
type
TC = class(TObject)
  Pad0: array[0..$C4-5] of Byte;
  FC4: Single;
end;
TB = class(TObject)
  Pad0: array[0..$D8-5] of Byte;
  FD8: TC;
end;
TA = class(TObject)
  function dep_007101F0: TB;
end;
TOb = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TA;
end;
function sub_005FB48C: Single;
function dep_00705944: TOb;
implementation
function TA.dep_007101F0: TB; begin Result := nil; end;
function dep_00705944: TOb; begin Result := nil; end;
function sub_005FB48C: Single;
begin
  Result := dep_00705944.F4C.dep_007101F0.FD8.FC4;
end;
end.

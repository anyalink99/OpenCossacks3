//@TS.sub_0076FE78
unit GB0076FE78;
interface
type
TS = class(TObject)
  Pad: array[0..$2B0-5] of Byte;
  F2B0: Pointer;
  F2B4: Pointer;
  F2B8: Pointer;
  function sub_0076FE78: Pointer;
end;
function dep_00867F2C: Pointer;
implementation
function dep_00867F2C: Pointer; begin Result := nil; end;
function TS.sub_0076FE78: Pointer;
var R: Pointer;
begin
  R := dep_00867F2C;
  if (Self = TObject(R)) or (R = F2B0) or (R = F2B4) or (R = F2B8) then R := nil;
  Result := R;
end;
end.

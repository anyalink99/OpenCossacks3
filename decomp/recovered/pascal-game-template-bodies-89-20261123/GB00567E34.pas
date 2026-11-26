//@TS.sub_00567E34
unit GB00567E34;
interface
type
TS = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00425DE4(I: Integer): Pointer;
  function sub_00567E34(I: Integer): Pointer;
end;
implementation
function TS.dep_00425DDC: Integer; begin Result := 0; end;
function TS.dep_00425DE4(I: Integer): Pointer; begin Result := nil; end;
function TS.sub_00567E34(I: Integer): Pointer;
var R: Pointer;
begin
  if (I >= 0) and (I < dep_00425DDC) then R := dep_00425DE4(I);
  Result := R;
end;
end.

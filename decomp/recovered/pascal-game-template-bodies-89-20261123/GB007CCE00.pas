//@TS.sub_007CCE00
unit GB007CCE00;
interface
type
TS = class(TObject)
  function dep_007CCC18: Integer;
  function dep_004C9D70(I: Integer): Pointer;
  function sub_007CCE00(I: Integer): Pointer;
end;
implementation
function TS.dep_007CCC18: Integer; begin Result := 0; end;
function TS.dep_004C9D70(I: Integer): Pointer; begin Result := nil; end;
function TS.sub_007CCE00(I: Integer): Pointer;
begin
  if (I >= 0) and (I < dep_007CCC18) then Result := dep_004C9D70(I + 1) else Result := nil;
end;
end.

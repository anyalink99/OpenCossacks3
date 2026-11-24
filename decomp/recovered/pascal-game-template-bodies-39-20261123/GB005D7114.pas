unit GB005D7114;
interface
type
TV005D7114 = class;
TW005D7114_1 = class;
TV005D7114 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_005D70EC(P0: Integer): TW005D7114_1;
  function sub_005D7114(A: Integer): Integer;
end;
TW005D7114_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
implementation
function TV005D7114.dep_00425DDC: Integer;
begin Result := 0; end;
function TV005D7114.dep_005D70EC(P0: Integer): TW005D7114_1;
begin Result := nil; end;
function TV005D7114.sub_005D7114(A: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := 0;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if A = dep_005D70EC(I1).FC then begin
Result := Integer(dep_005D70EC(I1));
Break;
end;
end;
end;
end.

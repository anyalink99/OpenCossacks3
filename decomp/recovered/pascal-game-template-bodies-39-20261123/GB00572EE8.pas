unit GB00572EE8;
interface
type
TV00572EE8 = class;
TW00572EE8_1 = class;
TV00572EE8 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00572DDC(P0: Integer): TW00572EE8_1;
  function sub_00572EE8(A: Integer): Integer;
end;
TW00572EE8_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
implementation
function TV00572EE8.dep_00425DDC: Integer;
begin Result := 0; end;
function TV00572EE8.dep_00572DDC(P0: Integer): TW00572EE8_1;
begin Result := nil; end;
function TV00572EE8.sub_00572EE8(A: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := 0;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if A = dep_00572DDC(I1).FC then begin
Result := Integer(dep_00572DDC(I1));
Break;
end;
end;
end;
end.

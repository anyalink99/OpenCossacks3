unit GB00676B5C;
interface
type TQ = class(TObject)
  Pad: array[0..$17C-5] of Byte;
  F17C: string;
end;
TG = class(TObject)
  function dep_007061C8(A: Integer): TQ;
end;
var dep_008FC930: ^string;
function dep_00705944: TG;
procedure sub_00676B5C(var S: string; A: Integer); stdcall;
implementation
function TG.dep_007061C8(A: Integer): TQ; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_00676B5C(var S: string; A: Integer); stdcall;
var O: TQ;
begin
  try
    O := dep_00705944.dep_007061C8(A);
    if O <> nil then S := O.F17C else S := dep_008FC930^;
  except
  end;
end;
end.

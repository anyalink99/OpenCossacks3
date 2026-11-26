unit GB0067979C;
interface
type
TR = record A, B: Integer; end;
TB = class(TObject)
  Pad: array[0..$268-4-1] of Byte;
  F268: TB;
end;
TP = class(TB)
  Pad2: array[0..$288-$26C-1] of Byte;
  F288: TR;
  procedure dep_005F5848;
end;
TM = class(TObject)
  function dep_007061C8(A: Integer): TB;
end;
var dep_005F4650, dep_005F4458: TClass;
function dep_00705944: TM;
procedure sub_0067979C(A1: Integer); stdcall;
implementation
procedure TP.dep_005F5848; begin end;
function TM.dep_007061C8(A: Integer): TB; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
procedure sub_0067979C(A1: Integer); stdcall;
var O: TB; S: TR;
begin
  O := dep_00705944.dep_007061C8(A1);
  if (O <> nil) and (O is dep_005F4650) then
    O := O.F268;
  if (O <> nil) and (O is dep_005F4458) then
  begin
    S := TP(O).F288;
    TP(O).F288.A := 0;
    TP(O).F288.B := TP(O).F288.A;
    TP(O).dep_005F5848;
    TP(O).F288 := S;
  end;
end;
end.

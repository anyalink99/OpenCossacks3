unit GB00675AA0;
interface
type
TStrArr = array[0..0] of WideString;
PStrArr = ^TStrArr;
PAnsiString = ^AnsiString;
TQ = class(TObject)
  Pad: array[0..$1C4-4-1] of Byte;
  F1C4: WideString;
end;
TM = class(TObject)
  function dep_007061C8(A: Integer): TQ;
end;
var dep_008FC6D8: PStrArr;
var dep_008FC930: PAnsiString;
function dep_004A6E54(V, Lo, Hi: Integer): Integer;
function dep_00705944: TM;
procedure sub_00675AA0(A, B: Integer); stdcall;
implementation
function TM.dep_007061C8(A: Integer): TQ; begin Result := nil; end;
function dep_004A6E54(V, Lo, Hi: Integer): Integer; begin Result := 0; end;
function dep_00705944: TM; begin Result := nil; end;
procedure sub_00675AA0(A, B: Integer); stdcall;
var O: TQ;
begin
  B := dep_004A6E54(B, 0, 255);
  O := dep_00705944.dep_007061C8(A);
  if (O <> nil) and Assigned(O) then
    dep_008FC6D8^[B] := O.F1C4
  else
    dep_008FC6D8^[B] := dep_008FC930^;
end;
end.

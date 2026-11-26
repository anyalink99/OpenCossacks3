unit GB006EAB3C;
interface
type
TWA = array[0..0] of WideString;
TA = class(TObject)
  function dep_00896C48(B: Integer; C: Integer): WideString;
end;
TM = class(TObject)
  function dep_0070643C(A: TA): Pointer;
end;
var dep_008FC6D8: ^TWA;
var dep_008FBEE4: ^WideString;
function dep_004A6E54(V, Lo, Hi: Integer): Integer;
function dep_00705944: TM;
procedure sub_006EAB3C(A: TA; B: Integer; C: Integer); stdcall;
implementation
function TA.dep_00896C48(B: Integer; C: Integer): WideString; begin end;
function TM.dep_0070643C(A: TA): Pointer; begin Result := nil; end;
function dep_004A6E54(V, Lo, Hi: Integer): Integer; begin Result := 0; end;
function dep_00705944: TM; begin Result := nil; end;
procedure sub_006EAB3C(A: TA; B: Integer; C: Integer); stdcall;
begin
  C := dep_004A6E54(C, 0, 255);
  if dep_00705944.dep_0070643C(A) <> nil then
    dep_008FC6D8^[C] := A.dep_00896C48(B, 0)
  else
    dep_008FC6D8^[C] := dep_008FBEE4^;
end;
end.

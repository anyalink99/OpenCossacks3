unit GB00679BD8;
interface
type
TC005F4650 = class(TObject)
  Pad0: array[0..611] of Byte;
  F268: TObject;
end;
TC005F4458 = class(TObject)
  function dep_005F5A04(I: Integer): WideString;
end;
TG = class(TObject)
  function dep_007061C8(A: Integer): TObject;
end;
PWArr = ^TWArr;
TWArr = array[0..1000] of WideString;
PWS = ^WideString;
var
  dep_008FC6D8: PWArr;
  dep_008FBEE4: PWS;
function dep_00705944: TG;
function dep_004A6E54(V, A, B: Integer): Integer;
procedure M00679BD8(P1, P2, P3: Integer); stdcall;
implementation
function TC005F4458.dep_005F5A04(I: Integer): WideString; begin end;
function TG.dep_007061C8(A: Integer): TObject; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_004A6E54(V, A, B: Integer): Integer; begin Result := 0; end;
procedure M00679BD8(P1, P2, P3: Integer); stdcall;
var X: TObject;
begin
  X := dep_00705944.dep_007061C8(P1);
  if (X <> nil) and (X is TC005F4650) then
    X := TC005F4650(X).F268;
  P3 := dep_004A6E54(P3, 0, 255);
  if (X <> nil) and (X is TC005F4458) then
    dep_008FC6D8^[P3] := TC005F4458(X).dep_005F5A04(P2)
  else
    dep_008FC6D8^[P3] := dep_008FBEE4^;
end;
end.

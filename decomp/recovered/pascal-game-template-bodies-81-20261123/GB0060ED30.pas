unit GB0060ED30;
interface
type
T144 = class(TObject)
  function dep_005DF00C(A, B: Integer): WideString;
end;
T50 = class(TObject)
  Pad0: array[0..$144-5] of Byte;
  F144: T144;
end;
TJ = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: T50;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TJ;
end;
var dep_009044D0: array[0..255] of WideString;
function dep_00705944: TG;
function dep_004A6E54(V, A, B: Integer): Integer;
procedure sub_0060ED30(P1, P2, P3: Integer); stdcall;
implementation
function T144.dep_005DF00C(A, B: Integer): WideString; begin end;
function dep_00705944: TG; begin Result := nil; end;
function dep_004A6E54(V, A, B: Integer): Integer; begin Result := 0; end;
procedure sub_0060ED30(P1, P2, P3: Integer); stdcall;
begin
  P1 := dep_004A6E54(P1, 0, 255);
  dep_009044D0[P1] := dep_00705944.F4C.F50.F144.dep_005DF00C(P2, P3);
end;
end.

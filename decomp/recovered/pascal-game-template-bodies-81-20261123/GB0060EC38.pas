unit GB0060EC38;
//sym sub_0060EC38
interface
type
TD = class(TObject)
  function dep_005DEFC0(P, Q: Integer): WideString;
end;
TC = class(TObject)
  Pad0: array[0..$144-5] of Byte;
  F144: TD;
end;
TB = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TC;
end;
TA = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TB;
end;
var dep_009044D0: array[0..255] of WideString;
procedure sub_0060EC38(P1, P2, P3: Integer); stdcall;
function dep_004A6E54(V, Lo, Hi: Integer): Integer;
function dep_00705944: TA;
implementation
function dep_004A6E54(V, Lo, Hi: Integer): Integer; begin Result := 0; end;
function dep_00705944: TA; begin Result := nil; end;
function TD.dep_005DEFC0(P, Q: Integer): WideString; begin end;
procedure sub_0060EC38(P1, P2, P3: Integer); stdcall;
begin
  P1 := dep_004A6E54(P1, 0, 255);
  dep_009044D0[P1] := dep_00705944.F4C.F50.F144.dep_005DEFC0(P2, P3);
end;
end.

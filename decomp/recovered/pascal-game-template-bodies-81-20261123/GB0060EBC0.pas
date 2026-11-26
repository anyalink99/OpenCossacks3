unit GB0060EBC0;
//sym sub_0060EBC0
interface
type
TD = class(TObject)
  function dep_005DDBE8(P: Integer): AnsiString;
end;
TC = class(TObject)
  Pad0: array[0..$138-5] of Byte;
  F138: TD;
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
procedure sub_0060EBC0(P1, P2: Integer); stdcall;
function dep_004A6E54(V, Lo, Hi: Integer): Integer;
function dep_00705944: TA;
implementation
function dep_004A6E54(V, Lo, Hi: Integer): Integer; begin Result := 0; end;
function dep_00705944: TA; begin Result := nil; end;
function TD.dep_005DDBE8(P: Integer): AnsiString; begin end;
procedure sub_0060EBC0(P1, P2: Integer); stdcall;
begin
  P1 := dep_004A6E54(P1, 0, 255);
  dep_009044D0[P1] := dep_00705944.F4C.F50.F138.dep_005DDBE8(P2);
end;
end.

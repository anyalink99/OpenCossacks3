unit GB0060EB48;
interface
type
TQ = class(TObject)
  function dep_005DED98(B: Integer): WideString;
end;
TP3 = class(TObject)
  Pad0: array[0..$140-5] of Byte;
  F140: TQ;
end;
TP2 = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TP3;
end;
TP1 = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TP2;
end;
var
  dep_009044D0: array[0..255] of WideString;
function dep_00705944: TP1;
function dep_004A6E54(V, Lo, Hi: Integer): Integer;
procedure dep_00405B84(var D: WideString; const S: WideString);
procedure sub_0060EB48(A, B: Integer); stdcall;
implementation
function TQ.dep_005DED98(B: Integer): WideString; begin end;
function dep_00705944: TP1; begin Result := nil; end;
function dep_004A6E54(V, Lo, Hi: Integer): Integer; begin Result := 0; end;
procedure dep_00405B84(var D: WideString; const S: WideString); begin end;
procedure sub_0060EB48(A, B: Integer); stdcall;
begin
  A := dep_004A6E54(A, 0, 255);
  dep_00405B84(dep_009044D0[A], dep_00705944.F4C.F50.F140.dep_005DED98(B));
end;
end.

unit GB005FF810;
interface
type
TV2 = record X, Y: Single; end;
TR = class(TObject)
  function dep_0080FFE0(A, B: Single): Single;
end;
TQ = class(TObject)
  function dep_007101F8: TR;
end;
TM = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TQ;
end;
function dep_00705944: TM;
function sub_005FF810(X, Y: Single): Single;
implementation
function TR.dep_0080FFE0(A, B: Single): Single; begin Result := 0; end;
function TQ.dep_007101F8: TR; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function sub_005FF810(X, Y: Single): Single;
var V: TV2;
begin
  V.Y := Y;
  V.X := X;
  Result := dep_00705944.F4C.dep_007101F8.dep_0080FFE0(V.Y, -V.X);
end;
end.

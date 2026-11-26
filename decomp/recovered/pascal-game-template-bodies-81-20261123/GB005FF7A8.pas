unit GB005FF7A8;
interface
type
TK = class(TObject)
  function dep_007AC19C(X, Y: Single): Single;
end;
TM = class(TObject)
  function dep_0080FFE0(X, Y: Single): Single;
end;
TJ = class(TObject)
  function dep_00710280: TK;
  function dep_007101F8: TM;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TJ;
end;
function dep_00705944: TG;
function sub_005FF7A8(A, B: Single): Single;
implementation
function TK.dep_007AC19C(X, Y: Single): Single; begin Result := 0; end;
function TM.dep_0080FFE0(X, Y: Single): Single; begin Result := 0; end;
function TJ.dep_00710280: TK; begin Result := nil; end;
function TJ.dep_007101F8: TM; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_005FF7A8(A, B: Single): Single;
var S, L1, L2: Single;
begin
  L1 := B;
  L2 := A;
  S := dep_00705944.F4C.dep_00710280.dep_007AC19C(L1, L2);
  S := S + dep_00705944.F4C.dep_007101F8.dep_0080FFE0(L1, -L2);
  Result := S;
end;
end.

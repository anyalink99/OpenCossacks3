unit GB0081F34C;
interface
type
TQ = record A: array[0..3] of Single; end;
TB = class(TObject)
  function dep_004CA428: TQ;
  function dep_004CA5E0(const Q: TQ): Single;
end;
TX = class(TObject)
  F4, F8: Integer;
  FC: TB;
  function dep_0081F8A4: Single;
  function sub_0081F34C(P: TX; A: Single): Boolean;
end;
implementation
function TB.dep_004CA428: TQ; begin end;
function TB.dep_004CA5E0(const Q: TQ): Single; begin Result := 0; end;
function TX.dep_0081F8A4: Single; begin Result := 0; end;
function TX.sub_0081F34C(P: TX; A: Single): Boolean;
begin
  Result := Sqr(dep_0081F8A4 + P.dep_0081F8A4 + A) >= FC.dep_004CA5E0(P.FC.dep_004CA428);
end;
end.

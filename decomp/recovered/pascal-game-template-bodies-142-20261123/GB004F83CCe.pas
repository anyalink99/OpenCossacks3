unit GB004F83CCe;
interface
type
TM = array[0..15] of Single;
TMA = array[0..0] of TM;
PMA = ^TMA;
TY = class(TObject)
  function dep_004F7CC8: PMA;
end;
TX = class(TObject)
  function dep_004F8404(B: Integer): TY;
  procedure sub_004F83CC(A: Pointer; B: Integer; C, D: Integer; E: Single);
end;
procedure dep_004A2C34(const M1, M2: TM; A: Pointer; E: Single);
implementation
function TY.dep_004F7CC8: PMA; begin Result := nil; end;
function TX.dep_004F8404(B: Integer): TY; begin Result := nil; end;
procedure dep_004A2C34(const M1, M2: TM; A: Pointer; E: Single); begin end;
procedure TX.sub_004F83CC(A: Pointer; B: Integer; C, D: Integer; E: Single);
var P: PMA;
begin
  with dep_004F8404(B) do P := dep_004F7CC8;
  dep_004A2C34(P^[C], P^[D], Pointer(Integer(A) * 1), E);
end;
end.

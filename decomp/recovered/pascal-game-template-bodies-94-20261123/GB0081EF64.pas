unit GB0081EF64;
interface
type
TOb = object V: Integer; procedure dep_0050FF64; end;
TR = record A, B, C: Single; D: TOb; end;
TY = class(TObject)
  function dep_0081FA30: Single;
  function dep_0081FA54: Single;
  function dep_0081F8A4: Single;
end;
TX = class(TObject)
  function dep_0081F8C4(A, B, C: Single): TR;
  procedure sub_0081EF64(P: TY);
end;
implementation
function TY.dep_0081FA30: Single; begin Result := 0; end;
function TY.dep_0081FA54: Single; begin Result := 0; end;
function TY.dep_0081F8A4: Single; begin Result := 0; end;
function TX.dep_0081F8C4(A, B, C: Single): TR; begin end;
procedure TOb.dep_0050FF64; begin end;
procedure TX.sub_0081EF64(P: TY);
var L: TR;
begin
  L := dep_0081F8C4(P.dep_0081FA30, P.dep_0081FA54, P.dep_0081F8A4);
  L.D.dep_0050FF64;
end;
end.

unit GB0081F1A4;
interface
type
TR16 = record A, B, C, D: Integer; end;
TK = class(TObject)
  function dep_0081FA30: Single;
  function dep_0081FA54: Single;
  function dep_0081F8A4: Single;
end;
TX = class(TObject)
  function dep_0081F8C4(A, B, C: Single): TR16;
  function sub_0081F1A4(P: TK; A1: Single): Integer;
end;
function dep_0050FF64(const R: TR16): Integer;
implementation
function TK.dep_0081FA30: Single; begin Result := 0; end;
function TK.dep_0081FA54: Single; begin Result := 0; end;
function TK.dep_0081F8A4: Single; begin Result := 0; end;
function TX.dep_0081F8C4(A, B, C: Single): TR16; begin end;
function dep_0050FF64(const R: TR16): Integer; begin Result := 0; end;
function TX.sub_0081F1A4(P: TK; A1: Single): Integer;
begin
  Result := dep_0050FF64(dep_0081F8C4(P.dep_0081FA30, P.dep_0081FA54, P.dep_0081F8A4 + A1));
end;
end.

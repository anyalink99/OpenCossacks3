unit GB00745654;
interface
type
TV3 = record X, Y, Z: Single; end;
TV4 = record X, Y, Z, W: Single; end;
TX = class(TObject)
  function dep_0078EC3C(const S1, S2: AnsiString; const R: TV3; A1, A2, A3, A4, A5, A6, A7: Integer): Integer;
end;
function sub_00745654(P: Pointer; X: TX; S1, S2: AnsiString; R12: TV3; R16: TV4): Integer;
implementation
function TX.dep_0078EC3C(const S1, S2: AnsiString; const R: TV3; A1, A2, A3, A4, A5, A6, A7: Integer): Integer; begin Result := 0; end;
function sub_00745654(P: Pointer; X: TX; S1, S2: AnsiString; R12: TV3; R16: TV4): Integer;
begin
  Result := X.dep_0078EC3C(S1, S2, R12, 0, 0, 0, 0, 0, 0, 0);
end;
end.

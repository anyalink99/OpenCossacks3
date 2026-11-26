unit GB007455CC;
interface
type
TRec = record A, B, C: Integer; end;
TC = class(TObject)
  function dep_0078EC3C(const S1, S2: AnsiString; const R: TRec; A, B, C, D, E, F, G: Integer): TObject;
end;
TS = class(TObject)
  function sub_007455CC(O: TC; S1, S2: AnsiString; R: TRec): TObject;
end;
implementation
function TC.dep_0078EC3C(const S1, S2: AnsiString; const R: TRec; A, B, C, D, E, F, G: Integer): TObject; begin Result := nil; end;
function TS.sub_007455CC(O: TC; S1, S2: AnsiString; R: TRec): TObject;
begin
  Result := O.dep_0078EC3C(S1, S2, R, 0, 0, 0, 0, 0, 0, 0);
end;
end.

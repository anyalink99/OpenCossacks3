unit GB0060E010;
interface
type
TRF = set of (rfReplaceAll, rfIgnoreCase);
function sub_0060E010(A, B, C: Integer; const X, Y, Z: AnsiString): AnsiString;
function dep_00412404(const S, O, N: AnsiString; F: TRF): AnsiString;
implementation
function dep_00412404(const S, O, N: AnsiString; F: TRF): AnsiString; begin Result := ''; end;
function sub_0060E010(A, B, C: Integer; const X, Y, Z: AnsiString): AnsiString;
begin
  Result := dep_00412404(Z, Y, X, [rfReplaceAll, rfIgnoreCase]);
end;
end.

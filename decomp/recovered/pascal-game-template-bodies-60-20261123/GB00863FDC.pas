unit GB00863FDC;
interface
type
TW00863FDC_0 = class;
TW00863FDC_1 = class;
TW00863FDC_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00863FDC_1;
end;
TW00863FDC_1 = class(TObject)
  function dep_008653E4(P0: Integer): AnsiString;
end;
function dep_0089A5D4(const P0: AnsiString; P1: Single; P2: Single; P3: Single): Single;
function sub_00863FDC(A: TW00863FDC_0; B: Integer): Single;
implementation
function TW00863FDC_1.dep_008653E4(P0: Integer): AnsiString;
begin Result := ''; end;
function dep_0089A5D4(const P0: AnsiString; P1: Single; P2: Single; P3: Single): Single;
begin Result := 0; end;
function sub_00863FDC(A: TW00863FDC_0; B: Integer): Single;
begin
  Result := dep_0089A5D4(A.F18.dep_008653E4(B), 0.0, 0.0, 0.0);
end;
end.

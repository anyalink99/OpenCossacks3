unit GB004C0FDC;
{$G+}
interface
uses GC004C0FDC;
type
TW004C0FDC_0 = ^TW004C0FDC_0R;
TV004C0FDC = class;
TW004C0FDC_0R = record
  F0: Single;
  F4: Single;
end;
TV004C0FDC = class(TObject)
  function dep_004C0F3C(P0: Integer; P1: Single; P2: Single): Integer;
  procedure sub_004C0FDC(A: Integer; B: TW004C0FDC_0);
end;
implementation
function TV004C0FDC.dep_004C0F3C(P0: Integer; P1: Single; P2: Single): Integer;
begin Result := 0; end;
procedure TV004C0FDC.sub_004C0FDC(A: Integer; B: TW004C0FDC_0);
begin
  dep_00902420(dep_004C0F3C(A, B.F4, B.F0));
end;
end.

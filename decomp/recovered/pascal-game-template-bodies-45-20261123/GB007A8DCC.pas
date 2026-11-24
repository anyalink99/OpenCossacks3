unit GB007A8DCC;
interface
type TR12 = record D0: Integer; D1: Integer; D2: Integer; end;
type
TV007A8DCC = class;
TW007A8DCC_1 = ^TW007A8DCC_1R;
TV007A8DCC = class(TObject)
  Pad0: array[0..459] of Byte;
  F1D0: TR12;
  procedure sub_007A8DCC(A: TW007A8DCC_1);
end;
TW007A8DCC_1R = record
  F0: TR12;
end;
implementation
procedure TV007A8DCC.sub_007A8DCC(A: TW007A8DCC_1);
begin
  F1D0 := A.F0;
end;
end.

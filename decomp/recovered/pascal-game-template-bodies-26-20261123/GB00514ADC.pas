unit GB00514ADC;
interface
type
TW00514ADC_0 = class;
TW00514ADC_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
end;
function dep_0040D1C0(const P0: AnsiString): AnsiString;
procedure sub_00514ADC(A: TW00514ADC_0; B: AnsiString);
implementation
function dep_0040D1C0(const P0: AnsiString): AnsiString;
begin Result := ''; end;
procedure sub_00514ADC(A: TW00514ADC_0; B: AnsiString);
begin
  A.FC := dep_0040D1C0(B);
  A.F10 := B;
end;
end.

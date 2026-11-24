unit GB007364E8;
interface
type
TW007364E8_0 = class;
TW007364E8_1 = class;
TW007364E8_0 = class(TObject)
  Pad0: array[0..107] of Byte;
  F70: TW007364E8_1;
  procedure dep_007370E8;
end;
TW007364E8_1 = class(TObject)
  Pad0: array[0..111] of Byte;
  F74: Byte;
  procedure dep_0071749C;
end;
function dep_00710248(P0: TObject): Integer;
procedure dep_0076D5EC(P0: Integer; P1: TObject);
procedure dep_008CECB0(const P0: AnsiString; var P1);
procedure sub_007364E8(A: TW007364E8_0);
implementation
procedure TW007364E8_0.dep_007370E8;
begin end;
procedure TW007364E8_1.dep_0071749C;
begin end;
function dep_00710248(P0: TObject): Integer;
begin Result := 0; end;
procedure dep_0076D5EC(P0: Integer; P1: TObject);
begin end;
procedure dep_008CECB0(const P0: AnsiString; var P1);
begin end;
procedure sub_007364E8(A: TW007364E8_0);
var L0: TW007364E8_1; L8: AnsiString;
begin
  try
A.dep_007370E8;
L0 := A.F70;
if L0.F74 = 2 then begin
dep_0076D5EC(dep_00710248(L0), A);
end;
except
dep_008CECB0('OnException: DoLanOnGenerate', L8);
A.F70.dep_0071749C;
end;
end;
end.

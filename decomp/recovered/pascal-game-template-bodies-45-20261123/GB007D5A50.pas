unit GB007D5A50;
interface
type TM007D08E0 = class(TObject) class function dep_007D08E0: Integer; end; TM007D08E0C = class of TM007D08E0;
type TR12 = record D0: Integer; D1: Integer; D2: Integer; end;
type
TW007D5A50_0 = class;
TV007D5A50 = class;
TW007D5A50_2 = class;
TW007D5A50_3 = ^TW007D5A50_3R;
TW007D5A50_0 = class(TObject)
  F4: TR12;
end;
TV007D5A50 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW007D5A50_2;
  function sub_007D5A50(A: Integer; B: TW007D5A50_3): Integer;
end;
TW007D5A50_2 = class(TObject)
  procedure dep_0089DF80(P0: Integer; P1: TObject);
end;
TW007D5A50_3R = record
  F0: TR12;
end;
var dep_007D078C: TM007D08E0C;
implementation
class function TM007D08E0.dep_007D08E0: Integer;
begin Result := 0; end;
procedure TW007D5A50_2.dep_0089DF80(P0: Integer; P1: TObject);
begin end;
function TV007D5A50.sub_007D5A50(A: Integer; B: TW007D5A50_3): Integer;
var L0: TW007D5A50_0;
begin
  L0 := TW007D5A50_0(dep_007D078C.dep_007D08E0);
  FC.dep_0089DF80(A, L0);
  L0.F4 := B.F0;
  Result := Integer(L0);
end;
end.

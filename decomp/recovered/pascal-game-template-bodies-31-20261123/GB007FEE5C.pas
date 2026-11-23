unit GB007FEE5C;
interface
type
TW007FEE5C_0 = class;
TW007FEE5C_0 = class(TObject)
  Pad0: array[0..179] of Byte;
  FB8: Single;
  FBC: Single;
end;
function sub_007FEE5C(A: TW007FEE5C_0; S0: Single): Integer;
implementation
function sub_007FEE5C(A: TW007FEE5C_0; S0: Single): Integer;
begin
  A.FBC := (S0 + 0.25);
  A.FB8 := (S0 - 0.07000000000000000000027105054);
  Result := Integer(A);
end;
end.

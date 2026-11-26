//@sub_0050D790
unit GB0050D790;
interface
function sub_0050D790(B: Double; A: Int64): Double;
implementation
function sub_0050D790(B: Double; A: Int64): Double;
begin
  Result := (B * 86400 + A) / 86400;
end;
end.

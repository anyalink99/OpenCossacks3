unit GB007CCA4C;
interface
type
TV007CCA4C = class;
TW007CCA4C_1 = class;
TV007CCA4C = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW007CCA4C_1;
  procedure dep_007CC45C(var P0; P1: Single);
  procedure sub_007CCA4C(A: Integer; B: Integer; S0: Single);
end;
TW007CCA4C_1 = class(TObject)
  procedure dep_00890B44(var P0);
end;
implementation
procedure TV007CCA4C.dep_007CC45C(var P0; P1: Single);
begin end;
procedure TW007CCA4C_1.dep_00890B44(var P0);
begin end;
procedure TV007CCA4C.sub_007CCA4C(A: Integer; B: Integer; S0: Single);
var LC: array[0..11] of Byte;
begin
  dep_007CC45C(LC, S0);
  F44.dep_00890B44(LC);
end;
end.

unit GB007A5D0C;
interface
type
TW007A5D0C_0 = class;
TW007A5D0C_1 = class;
TV007A5D0C = class;
TW007A5D0C_0 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW007A5D0C_1;
end;
TW007A5D0C_1 = class(TObject)
  procedure dep_00890D34(P0: Integer; P1: Single);
end;
TV007A5D0C = class(TObject)
  Pad0: array[0..175] of Byte;
  FB4: TW007A5D0C_0;
  procedure sub_007A5D0C(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TW007A5D0C_1.dep_00890D34(P0: Integer; P1: Single);
begin end;
procedure TV007A5D0C.sub_007A5D0C(A: Integer; B: Integer; S0: Single);
begin
  FB4.F44.dep_00890D34(1, S0);
end;
end.

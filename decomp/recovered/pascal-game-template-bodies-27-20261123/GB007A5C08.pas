unit GB007A5C08;
interface
type
TW007A5C08_0 = class;
TW007A5C08_1 = class;
TV007A5C08 = class;
TW007A5C08_0 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW007A5C08_1;
end;
TW007A5C08_1 = class(TObject)
  procedure dep_00890D34(P0: Integer; P1: Single);
end;
TV007A5C08 = class(TObject)
  Pad0: array[0..175] of Byte;
  FB4: TW007A5C08_0;
  procedure dep_007A5B38;
  procedure sub_007A5C08(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TW007A5C08_1.dep_00890D34(P0: Integer; P1: Single);
begin end;
procedure TV007A5C08.dep_007A5B38;
begin end;
procedure TV007A5C08.sub_007A5C08(A: Integer; B: Integer; S0: Single);
begin
  FB4.F44.dep_00890D34(0, S0);
  dep_007A5B38;
end;
end.

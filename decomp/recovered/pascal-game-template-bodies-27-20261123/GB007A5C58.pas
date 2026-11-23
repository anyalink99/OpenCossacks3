unit GB007A5C58;
interface
type
TV007A5C58 = class;
TW007A5C58_1 = class;
TW007A5C58_2 = class;
TV007A5C58 = class(TObject)
  Pad0: array[0..175] of Byte;
  FB4: TW007A5C58_1;
  Pad1: array[0..91] of Byte;
  F114: Boolean;
  Pad2: array[0..179] of Byte;
  F1C9: Boolean;
  F1CA: Boolean;
  F1CB: Boolean;
  procedure sub_007A5C58(A: Integer; B: Integer; S0: Single);
end;
TW007A5C58_1 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW007A5C58_2;
end;
TW007A5C58_2 = class(TObject)
  procedure dep_00890D34(P0: Integer; P1: Single);
end;
implementation
procedure TW007A5C58_2.dep_00890D34(P0: Integer; P1: Single);
begin end;
procedure TV007A5C58.sub_007A5C58(A: Integer; B: Integer; S0: Single);
begin
  if F1C9 then Exit;
  if F1CA then Exit;
  if F1CB then Exit;
  if F114 then Exit;
  FB4.F44.dep_00890D34(0, S0);
end;
end.

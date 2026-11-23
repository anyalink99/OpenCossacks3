unit GB007110C0;
interface
type
TV007110C0 = class;
TW007110C0_1 = class;
TV007110C0 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: TW007110C0_1;
  procedure sub_007110C0(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer; S3: Integer);
end;
TW007110C0_1 = class(TObject)
  procedure dep_00732078;
end;
implementation
procedure TW007110C0_1.dep_00732078;
begin end;
procedure TV007110C0.sub_007110C0(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer; S3: Integer);
begin
  F6C.dep_00732078;
end;
end.

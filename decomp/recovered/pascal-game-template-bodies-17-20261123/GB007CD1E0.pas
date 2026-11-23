unit GB007CD1E0;
interface
type
TW007CD1E0_0 = class;
TV007CD1E0 = class;
TW007CD1E0_0 = class(TObject)
  procedure dep_00569A74(P0: Integer; P1: Integer; P2: Integer; P3: Integer);
end;
TV007CD1E0 = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: TW007CD1E0_0;
  procedure sub_007CD1E0(A: Integer; B: Integer; S0: Integer; S1: Integer);
end;
implementation
procedure TW007CD1E0_0.dep_00569A74(P0: Integer; P1: Integer; P2: Integer; P3: Integer);
begin end;
procedure TV007CD1E0.sub_007CD1E0(A: Integer; B: Integer; S0: Integer; S1: Integer);
begin
  FA4.dep_00569A74(A, B, S0, S1);
end;
end.

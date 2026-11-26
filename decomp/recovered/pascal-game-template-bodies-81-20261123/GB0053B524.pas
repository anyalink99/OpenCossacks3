unit GB0053B524;
interface
type
TR16 = record A, B, C, D: Integer; end;
TC = class(TObject)
  procedure dep_0053C8E0(A, B: Integer; var V14, V10, V0C: Integer; var V08: TR16; S34: Byte; const R: TR16; S2C, S28, S24, S20: Integer; S1C, S18: Byte);
end;
procedure sub_0053B524(A, B: Integer; C: TC; S34: Byte; const R: TR16; S2C, S28, S24, S20: Integer; S1C, S18: Byte; var V14, V10, V0C: Integer; var V08: TR16);
implementation
procedure TC.dep_0053C8E0(A, B: Integer; var V14, V10, V0C: Integer; var V08: TR16; S34: Byte; const R: TR16; S2C, S28, S24, S20: Integer; S1C, S18: Byte); begin end;
procedure sub_0053B524(A, B: Integer; C: TC; S34: Byte; const R: TR16; S2C, S28, S24, S20: Integer; S1C, S18: Byte; var V14, V10, V0C: Integer; var V08: TR16);
begin
  if C <> nil then
    C.dep_0053C8E0(A, B, V14, V10, V0C, V08, S34, R, S2C, S28, S24, S20, S1C, S18)
  else begin
    V14 := 0;
    V10 := 0;
    V0C := -1;
    V08 := R;
  end;
end;
end.

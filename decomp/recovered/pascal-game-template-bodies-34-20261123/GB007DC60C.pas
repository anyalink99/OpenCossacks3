unit GB007DC60C;
interface
type
TW007DC60C_0 = class;
TV007DC60C = class;
TW007DC60C_2 = class;
TW007DC60C_0 = class(TObject)

end;
TV007DC60C = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: TW007DC60C_2;
  procedure sub_007DC60C(A: TW007DC60C_0);
end;
TW007DC60C_2 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
TC007C3160 = class(TW007DC60C_0) end;
implementation
procedure TW007DC60C_2.dep_0089DD90(P0: TObject);
begin end;
procedure TV007DC60C.sub_007DC60C(A: TW007DC60C_0);
begin
  if not (A is TC007C3160) then Exit;
  F38.dep_0089DD90(A);
end;
end.

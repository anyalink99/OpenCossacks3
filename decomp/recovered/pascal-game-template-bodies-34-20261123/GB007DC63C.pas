unit GB007DC63C;
interface
type
TW007DC63C_0 = class;
TV007DC63C = class;
TW007DC63C_2 = class;
TW007DC63C_0 = class(TObject)

end;
TV007DC63C = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: TW007DC63C_2;
  procedure sub_007DC63C(A: TW007DC63C_0);
end;
TW007DC63C_2 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
TC007AF5E8 = class(TW007DC63C_0) end;
implementation
procedure TW007DC63C_2.dep_0089DD90(P0: TObject);
begin end;
procedure TV007DC63C.sub_007DC63C(A: TW007DC63C_0);
begin
  if not (A is TC007AF5E8) then Exit;
  F3C.dep_0089DD90(A);
end;
end.

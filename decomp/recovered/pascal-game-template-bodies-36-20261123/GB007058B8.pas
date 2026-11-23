unit GB007058B8;
interface
type
TV007058B8 = class;
TW007058B8_1 = class;
TV007058B8 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: TW007058B8_1;
  procedure dep_0042E314;
  procedure sub_007058B8;
end;
TW007058B8_1 = class(TObject)
  procedure dep_0051D464;
end;
implementation
procedure TV007058B8.dep_0042E314;
begin end;
procedure TW007058B8_1.dep_0051D464;
begin end;
procedure TV007058B8.sub_007058B8;
begin
  if F40 <> nil then begin
F40.dep_0051D464;
end;
  dep_0042E314;
end;
end.

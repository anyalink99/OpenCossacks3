unit GB007CE98C;
interface
type
TW007CE98C_0 = class;
TW007CE98C_1 = class;
TV007CE98C = class;
TW007CE98C_3 = class;
TW007CE98C_4 = class;
TW007CE98C_0 = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: TW007CE98C_1;
end;
TW007CE98C_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TV007CE98C = class(TObject)
  Pad0: array[0..147] of Byte;
  F98: TW007CE98C_0;
  Pad1: array[0..7] of Byte;
  FA4: TW007CE98C_4;
  procedure sub_007CE98C;
end;
TW007CE98C_3 = class(TObject)
  procedure dep_00565E18(P0: Integer);
end;
TW007CE98C_4 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW007CE98C_3;
end;
implementation
procedure TW007CE98C_3.dep_00565E18(P0: Integer);
begin end;
procedure TV007CE98C.sub_007CE98C;
begin
  if F98.F58 = nil then Exit;
  FA4.FA0.dep_00565E18(F98.F58.F8);
  F98.F58 := nil;
end;
end.

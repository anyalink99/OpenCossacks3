unit GB007F8E08;
interface
type
TW007F8E08_0 = class;
TW007F8E08_1 = class;
TV007F8E08 = class;
TW007F8E08_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
TW007F8E08_1 = class(TObject)
  procedure dep_00424EEC;
end;
TV007F8E08 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW007F8E08_1;
  procedure sub_007F8E08(A: TW007F8E08_0);
end;
implementation
procedure TW007F8E08_1.dep_00424EEC;
begin end;
procedure TV007F8E08.sub_007F8E08(A: TW007F8E08_0);
begin
  if A = nil then Exit;
  A.F10 := 0;
  F30.dep_00424EEC;
end;
end.

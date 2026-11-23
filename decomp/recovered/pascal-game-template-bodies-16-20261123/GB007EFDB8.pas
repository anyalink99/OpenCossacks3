unit GB007EFDB8;
interface
type
TW007EFDB8_0 = class;
TW007EFDB8_1 = class;
TV007EFDB8 = class;
TW007EFDB8_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  procedure dep_007F83B8;
end;
TW007EFDB8_1 = class(TObject)
  procedure dep_0089E038(P0: TObject);
end;
TV007EFDB8 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW007EFDB8_1;
  procedure sub_007EFDB8(A: TW007EFDB8_0);
end;
implementation
procedure TW007EFDB8_0.dep_007F83B8;
begin end;
procedure TW007EFDB8_1.dep_0089E038(P0: TObject);
begin end;
procedure TV007EFDB8.sub_007EFDB8(A: TW007EFDB8_0);
begin
  if Pointer(A) = nil then Exit;
  A.F10 := 0;
  F30.dep_0089E038(A);
  A.dep_007F83B8;
end;
end.

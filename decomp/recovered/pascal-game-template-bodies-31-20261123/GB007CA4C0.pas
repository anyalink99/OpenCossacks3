unit GB007CA4C0;
interface
type
TV007CA4C0 = class;
TW007CA4C0_1 = class;
TV007CA4C0 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: TW007CA4C0_1;
  Pad1: array[0..203] of Byte;
  F178: Single;
  procedure sub_007CA4C0;
end;
TW007CA4C0_1 = class(TObject)
  procedure dep_0078F6D0(P0: TObject);
end;
implementation
procedure TW007CA4C0_1.dep_0078F6D0(P0: TObject);
begin end;
procedure TV007CA4C0.sub_007CA4C0;
begin
  if F178 <= 0.0 then Exit;
  FA8.dep_0078F6D0(Self);
end;
end.

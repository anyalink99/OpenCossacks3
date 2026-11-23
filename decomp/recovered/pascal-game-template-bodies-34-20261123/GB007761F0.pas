unit GB007761F0;
interface
type
TW007761F0_0 = class;
TV007761F0 = class;
TW007761F0_0 = class(TObject)

end;
TV007761F0 = class(TObject)
  Pad0: array[0..379] of Byte;
  F180: TW007761F0_0;
  procedure sub_007761F0(A: TW007761F0_0);
end;
TC005DA018 = class(TW007761F0_0) end;
implementation
procedure TV007761F0.sub_007761F0(A: TW007761F0_0);
begin
  if (A is TC005DA018) then begin
F180 := A;
Exit;
end;
  F180 := nil;
end;
end.

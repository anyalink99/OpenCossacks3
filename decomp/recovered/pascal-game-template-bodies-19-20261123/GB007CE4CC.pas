unit GB007CE4CC;
interface
type
TW007CE4CC_0 = class;
TV007CE4CC = class;
TW007CE4CC_2 = class;
TW007CE4CC_3 = class;
TW007CE4CC_0 = class(TObject)
  function dep_004056C0: Integer;
end;
TV007CE4CC = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007CE4CC_3;
  Pad1: array[0..151] of Byte;
  F164: Integer;
  procedure sub_007CE4CC(A: TW007CE4CC_0);
end;
TW007CE4CC_2 = class(TObject)
  procedure dep_0083B970(P0: TObject);
end;
TW007CE4CC_3 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW007CE4CC_2;
end;
implementation
function TW007CE4CC_0.dep_004056C0: Integer;
begin Result := 0; end;
procedure TW007CE4CC_2.dep_0083B970(P0: TObject);
begin end;
procedure TV007CE4CC.sub_007CE4CC(A: TW007CE4CC_0);
begin
  if A.dep_004056C0 > 0 then begin
F164 := -1;
end;
  FC8.F1C.dep_0083B970(A);
end;
end.

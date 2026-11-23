unit GB007CE44C;
interface
type
TW007CE44C_0 = class;
TV007CE44C = class;
TW007CE44C_2 = class;
TW007CE44C_3 = class;
TW007CE44C_0 = class(TObject)
  function dep_004056C0: Integer;
end;
TV007CE44C = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007CE44C_3;
  Pad1: array[0..147] of Byte;
  F160: Integer;
  procedure sub_007CE44C(A: TW007CE44C_0);
end;
TW007CE44C_2 = class(TObject)
  procedure dep_0083B90C(P0: TObject);
end;
TW007CE44C_3 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW007CE44C_2;
end;
implementation
function TW007CE44C_0.dep_004056C0: Integer;
begin Result := 0; end;
procedure TW007CE44C_2.dep_0083B90C(P0: TObject);
begin end;
procedure TV007CE44C.sub_007CE44C(A: TW007CE44C_0);
begin
  if A.dep_004056C0 > 0 then begin
F160 := -1;
end;
  FC8.F1C.dep_0083B90C(A);
end;
end.

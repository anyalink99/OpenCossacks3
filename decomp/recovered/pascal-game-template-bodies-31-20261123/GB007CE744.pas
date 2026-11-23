unit GB007CE744;
interface
type
TV007CE744 = class;
TW007CE744_1 = class;
TW007CE744_2 = class;
TV007CE744 = class(TObject)
  Pad0: array[0..355] of Byte;
  F168: Integer;
  function dep_007CE3C0: Integer;
  function dep_007CE3CC(P0: Integer): TW007CE744_1;
  function sub_007CE744: Integer;
end;
TW007CE744_1 = class(TObject)
  Pad0: array[0..171] of Byte;
  FB0: TW007CE744_2;
end;
TW007CE744_2 = class(TObject)

end;
implementation
function TV007CE744.dep_007CE3C0: Integer;
begin Result := 0; end;
function TV007CE744.dep_007CE3CC(P0: Integer): TW007CE744_1;
begin Result := nil; end;
function TV007CE744.sub_007CE744: Integer;
var L0: Integer; I1: Integer;
begin
  if F168 < 0 then begin
F168 := 0;
L0 := dep_007CE3C0;
for I1 := 0 to (L0 - 1) do begin
if TObject(dep_007CE3CC(I1).FB0) = Self then begin
F168 := (F168 + 1);
end;
end;
end;
  Result := F168;
end;
end.

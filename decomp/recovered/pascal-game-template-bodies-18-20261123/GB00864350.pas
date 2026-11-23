unit GB00864350;
interface
type
TW00864350_0 = class;
TW00864350_1 = class;
TV00864350 = class;
TW00864350_0 = class(TObject)
  function dep_0040C758: AnsiString;
end;
TW00864350_1 = class(TObject)
  procedure dep_00865418(P0: Integer; const P1: AnsiString);
end;
TV00864350 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00864350_1;
  procedure sub_00864350(A: Integer; B: TW00864350_0);
end;
implementation
function TW00864350_0.dep_0040C758: AnsiString;
begin Result := ''; end;
procedure TW00864350_1.dep_00865418(P0: Integer; const P1: AnsiString);
begin end;
procedure TV00864350.sub_00864350(A: Integer; B: TW00864350_0);
var L4: AnsiString;
begin
  L4 := B.dep_0040C758;
  F18.dep_00865418(A, L4);
end;
end.

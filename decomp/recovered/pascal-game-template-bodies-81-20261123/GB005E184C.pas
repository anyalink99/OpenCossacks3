unit GB005E184C;
interface
type
TI = class(TObject)
  F4: Integer;
  F8: AnsiString;
end;
TX = class;
TD005E0A78 = class(TI) constructor dep_005E0A78(X: TX); end;
TD005E0A78C = class of TD005E0A78;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  procedure dep_0089DD90(O: TI);
end;
TN = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: AnsiString;
end;
TX = class(TObject)
  F4: TL;
  F8: TN;
  function sub_005E184C: TI;
end;
var
  dep_005E05F8: TD005E0A78C;
function dep_0040C758(I: Integer): AnsiString;
implementation
constructor TD005E0A78.dep_005E0A78(X: TX); begin end;
procedure TL.dep_0089DD90(O: TI); begin end;
function dep_0040C758(I: Integer): AnsiString; begin end;
function TX.sub_005E184C: TI;
begin
  Result := dep_005E05F8.dep_005E0A78(Self);
  Result.F8 := 'r.' + F8.FC + '.' + dep_0040C758(F4.FC);
  F4.dep_0089DD90(Result);
end;
end.

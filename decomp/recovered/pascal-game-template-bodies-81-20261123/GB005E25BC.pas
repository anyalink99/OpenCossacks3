unit GB005E25BC;
interface
type
TQ = class(TObject) public
  F4, F8: Integer; FC: AnsiString;
end;
TD005E1BE0 = class(TQ) constructor dep_005E1BE0(A: TObject); end;
TD005E1BE0C = class of TD005E1BE0;
TL = class(TObject) public
  F4, F8, FC: Integer;
  procedure dep_0089DD90(O: TObject);
end;
TS = class(TObject) public
  F4: TL;
  function sub_005E25BC: TQ;
end;
var dep_005E0748: TD005E1BE0C;
function dep_0040C758(V: Integer): AnsiString;
implementation
constructor TD005E1BE0.dep_005E1BE0(A: TObject); begin end;
procedure TL.dep_0089DD90(O: TObject); begin end;
function dep_0040C758(V: Integer): AnsiString; begin Result := ''; end;
function TS.sub_005E25BC: TQ;
begin
  Result := dep_005E0748.dep_005E1BE0(Self);
  Result.FC := 'q.' + dep_0040C758(F4.FC);
  F4.dep_0089DD90(Result);
end;
end.

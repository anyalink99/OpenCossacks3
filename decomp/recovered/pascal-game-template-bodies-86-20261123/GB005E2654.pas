unit GB005E2654;
interface
type
TD005E1BE0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: string;
  constructor dep_005E1BE0(AOwner: TObject);
end;
TD005E1BE0C = class of TD005E1BE0;
TL = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  procedure dep_0089DF80(P: Integer; Result: TD005E1BE0);
end;
TX = class(TObject)
  F4: TL;
  function sub_005E2654(P: Integer): TD005E1BE0;
end;
var dep_005E0748: TD005E1BE0C;
function dep_0040C758(I: Integer): string;
implementation
constructor TD005E1BE0.dep_005E1BE0(AOwner: TObject); begin end;
procedure TL.dep_0089DF80(P: Integer; Result: TD005E1BE0); begin end;
function dep_0040C758(I: Integer): string; begin end;
function TX.sub_005E2654(P: Integer): TD005E1BE0;

begin
  Result := dep_005E0748.dep_005E1BE0(Self);
  Result.FC := 'q.' + dep_0040C758(F4.FC);
  F4.dep_0089DF80(P, Result);
end;
end.

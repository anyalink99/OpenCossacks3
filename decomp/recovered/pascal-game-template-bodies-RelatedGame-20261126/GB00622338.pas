unit GB00622338;
interface
type
TD = class(TObject)
  Pad: array[0..$18-4-1] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TDC = class of TD;
{$A1}
TE = class(TObject)
  Pad: array[0..$19-4-1] of Byte;
  F19: Boolean;
  constructor dep_004AA304;
end;
{$A8}
TEC = class of TE;
TP = class(TObject)
  constructor Create(AOwner: TObject);
end;
TX = class(TP)
  Pad: array[0..$C-4-1] of Byte;
  FC: TD;
  F10: TE;
  F14: Pointer;
  F18: Integer;
  constructor Create(AOwner: TObject);
end;
var dep_0089D1DC: TDC;
var dep_004A8B9C: TEC;
implementation
constructor TD.dep_0089DD0C; begin end;
constructor TE.dep_004AA304; begin end;
constructor TP.Create(AOwner: TObject); begin end;
constructor TX.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F14 := nil;
  FC := dep_0089D1DC.dep_0089DD0C;
  FC.F18 := False;
  F10 := dep_004A8B9C.dep_004AA304;
  F10.F19 := False;
  F18 := -1;
end;
end.

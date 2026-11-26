unit GB0080B794;
interface
type
TOw = class(TObject) Pad: array[0..$24-5] of Byte; F24: Integer; end;
TD = class(TObject)
  Pad: array[0..$138-5] of Byte;
  F138: Integer;
  constructor dep_00809EF8(AOwner: TObject);
end;
TDC = class of TD;
TP = class(TObject)
  constructor Create(AOwner: TOw);
end;
TX = class(TP)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: TD;
  constructor Create(AOwner: TOw);
end;
var dep_0080973C: TDC;
implementation
constructor TD.dep_00809EF8(AOwner: TObject); begin end;
constructor TP.Create(AOwner: TOw); begin end;
constructor TX.Create(AOwner: TOw);
begin
  F10 := dep_0080973C.dep_00809EF8(nil);
  F10.F138 := AOwner.F24;
  FC := 'DefName';
  inherited Create(AOwner);
end;
end.

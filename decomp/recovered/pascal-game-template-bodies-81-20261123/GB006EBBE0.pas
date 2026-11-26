unit GB006EBBE0;
interface
type
TD006EBC44 = class(TObject) constructor dep_006EBC44(AOwner: TObject); end;
TD006EBC44C = class of TD006EBC44;
TL = class(TObject)
  function dep_0089DD90(P: TObject): Integer;
end;
TP006EBBE0 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TV006EBBE0 = class(TP006EBBE0)
  Pad0: array[0..$48-5] of Byte;
  F48: TL;
  Pad1: array[0..$58-$4C-1] of Byte;
  F58: Boolean;
  Pad2: array[0..$F8-$59-1] of Byte;
  FF8: TD006EBC44;
  constructor Create(AOwner: TObject);
end;
var dep_006EB4F4: TD006EBC44C;
implementation
constructor TD006EBC44.dep_006EBC44(AOwner: TObject); begin end;
function TL.dep_0089DD90(P: TObject): Integer; begin Result := 0; end;
constructor TP006EBBE0.Create(AOwner: TObject); begin end;
constructor TV006EBBE0.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F58 := False;
  FF8 := dep_006EB4F4.dep_006EBC44(Self);
  F48.dep_0089DD90(FF8);
end;
end.

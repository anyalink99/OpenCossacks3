unit GB005E5890;
interface
type TS = set of 0..7;
TP = class(TObject)
  constructor Create(AOwner: TObject);
end;
TX = class(TP)
  Pad: array[0..$224-5] of Byte;
  F224: Char;
  Pad2: array[0..$22D-$225-1] of Byte;
  F22D: TS;
  constructor Create(AOwner: TObject);
end;
var dep_008FCD74: ^Char;
implementation
constructor TP.Create(AOwner: TObject); begin end;
constructor TX.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F22D := [];
  F224 := dep_008FCD74^;
end;
end.

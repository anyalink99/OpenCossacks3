unit GB008CB594;
//SYM TX.Create
//BINDS {"GB008CB594.TP.Create": 4673028}
interface
type
TSL = class(TObject) procedure dep_00427C4C(B: Boolean); end;
TSLC = class of TSL;
TP = class(TObject) constructor Create(AOwner: TObject); end;
TX = class(TP)
  Pad0: array[0..$3A4-5] of Byte;
  F3A4: TSL;
  F3A8: TSL;
  Pad1: array[0..7] of Byte;
  F3B4: TSL;
  constructor Create(AOwner: TObject);
end;
var
  dep_004229D8: TSLC;
implementation
procedure TSL.dep_00427C4C(B: Boolean); begin end;
constructor TP.Create(AOwner: TObject); begin end;
constructor TX.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F3A4 := dep_004229D8.Create;
  F3A8 := dep_004229D8.Create;
  F3B4 := dep_004229D8.Create;
  F3B4.dep_00427C4C(False);
end;
end.

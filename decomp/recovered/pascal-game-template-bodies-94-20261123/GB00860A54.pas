unit GB00860A54;
//va=860A54
//size=211
//sym=TX.Create
//keep=@TX.Create
//binds={"GB00860A54.TP.Create": 4348400}
interface
type
TP = class(TObject)
  constructor Create;
  function dep_00425A7C: Integer;
end;
TX = class(TP)
  Pad0: array[0..$C-5] of Byte;
  FC: string;
  F10: Double;
  F18: Double;
  F20: Double;
  F28: Double;
  F30: Byte;
  F31: Boolean;
  Pad1: array[0..1] of Byte;
  F34: string;
  F38: Byte;
  Pad2: array[0..2] of Byte;
  F3C: Integer;
  constructor Create(A: TObject);
end;
function dep_0040DDF8(const Fmt: string; const Args: array of const): string;
implementation
constructor TP.Create; begin end;
function TP.dep_00425A7C: Integer; begin Result := 0; end;
function dep_0040DDF8(const Fmt: string; const Args: array of const): string; begin end;
constructor TX.Create(A: TObject);
begin
  inherited Create;
  FC := dep_0040DDF8('Event%d', [dep_00425A7C]);
  F10 := 0;
  F18 := 0;
  F20 := 0;
  F28 := 0;
  F30 := 0;
  F31 := False;
  F34 := '';
  F38 := 0;
  F3C := 0;
end;
end.

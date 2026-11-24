unit GB0086E4B8;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type
TV0086E4B8 = class;
TP0086E4B8 = class(TObject) constructor Create(P0: Integer); end;
TV0086E4B8 = class(TP0086E4B8)
  Pad0: array[0..51] of Byte;
  F38: AnsiString;
  Pad1: array[0..11] of Byte;
  F48: Integer;
  F4C: TD0089DD0C;
  F50: Byte;
  constructor Create(A: Integer);
end;
var dep_0089D1DC: TD0089DD0CC;
const dep_0086E518: Byte = 9;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP0086E4B8.Create(P0: Integer);
begin end;
constructor TV0086E4B8.Create(A: Integer);
begin
  F4C := dep_0089D1DC.dep_0089DD0C;
  F48 := A;
  F50 := dep_0086E518;
  F38 := '';
  inherited Create(0);
end;
end.

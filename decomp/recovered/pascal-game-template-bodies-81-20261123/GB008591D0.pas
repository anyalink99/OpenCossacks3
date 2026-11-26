unit GB008591D0;
interface
type
TM = record F: array[0..15] of Integer; end;
{$A1}
TX = class(TObject)
  F4: Integer;
  F8: Byte;
  Pad: array[0..2] of Byte;
  FC: AnsiString;
  F10: TM;
  F50: Boolean;
  F51: Boolean;
  Pad2: array[0..1] of Byte;
  F54: Integer;
  F58: Boolean;
  F59: Boolean;
  F5A: Boolean;
  constructor Create(A: Integer);
end;
{$A8}
var dep_008FCCEC: ^TM;
implementation
constructor TX.Create(A: Integer);
begin
  F4 := A;
  F8 := 4;
  FC := '';
  F10 := dep_008FCCEC^;
  F50 := True;
  F51 := False;
  F59 := True;
  F54 := -1;
  F5A := False;
  F58 := False;
end;
end.

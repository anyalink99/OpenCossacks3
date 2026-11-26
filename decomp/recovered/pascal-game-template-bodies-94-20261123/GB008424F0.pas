unit GB008424F0;
interface
type
TR16 = record A, B, C, D: Integer; end;
PR16 = ^TR16;
TP = class(TObject)
  constructor Create;
end;
TX = class(TP)
  Pad0: array[0..$C-5] of Byte;
  FC: TR16;
  F1C: TR16;
  constructor Create;
end;
var
  dep_008FBD74: PR16;
  dep_008FC030: PR16;
implementation
constructor TP.Create; begin end;
constructor TX.Create;
begin
  inherited Create;
  FC := dep_008FBD74^;
  F1C := dep_008FC030^;
end;
end.

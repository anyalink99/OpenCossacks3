unit GB005F3888e;
interface
type
TC004A8AAC = class(TObject)
  Pad: array[4..$18] of Byte;
  F19: Boolean;
  constructor dep_004AA0E0;
end;
TP = class(TObject)
  constructor Create(AOwner: TObject);
end;
TX = class(TP)
  Pad: array[4..$1AF] of Byte;
  F1B0: TC004A8AAC;
  procedure dep_005F3BF8;
  constructor Create(AOwner: TObject);
end;
implementation
constructor TC004A8AAC.dep_004AA0E0; begin end;
constructor TP.Create(AOwner: TObject); begin end;
procedure TX.dep_005F3BF8; begin end;
constructor TX.Create(AOwner: TObject);
var O, D: TC004A8AAC; S: TX;
begin
  repeat
  D := O;
  S := Self;
  O := TC004A8AAC.dep_004AA0E0;
  F1B0 := O;
  O.F19 := False;
  inherited Create(AOwner);
  dep_005F3BF8;
  until True;
end;
end.

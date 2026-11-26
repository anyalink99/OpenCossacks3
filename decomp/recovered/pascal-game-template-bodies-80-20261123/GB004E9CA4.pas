unit GB004E9CA4;
//M TX.Create
//B TP.Create=890780
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TP = class(TObject)
  constructor Create;
end;
TX = class;
TD = class(TObject)
  constructor dep_004E99CC(AOwner: TX; const C: TVec4; A, B: Integer);
  constructor dep_004E9988(AOwner: TX);
end;
TDC = class of TD;
TX = class(TP)
  Pad0: array[0..$18-$4-1] of Byte;
  F18, F1C, F20, F24: TD;
  F28: Byte;
  F29: Boolean;
  constructor Create;
end;
var dep_004E6CA4: TDC;
dep_008F58DC, dep_008F58FC: TVec4;
implementation
constructor TP.Create; begin end;
constructor TD.dep_004E99CC(AOwner: TX; const C: TVec4; A, B: Integer); begin end;
constructor TD.dep_004E9988(AOwner: TX); begin end;
constructor TX.Create;
begin
  inherited Create;
  F18 := dep_004E6CA4.dep_004E99CC(Self, dep_008F58DC, 0, 0);
  F1C := dep_004E6CA4.dep_004E99CC(Self, dep_008F58FC, 0, 0);
  F24 := dep_004E6CA4.dep_004E9988(Self);
  F20 := dep_004E6CA4.dep_004E9988(Self);
  F29 := True;
end;
end.

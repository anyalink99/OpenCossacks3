unit GB005D8F04;
interface
type
TVector = array[0..3] of Single;
TC004A89AC = class(TObject)
  Pad0: array[0..$19-5] of Byte;
  F19: Boolean;
  constructor dep_004A9B84;
end;
TP = class(TObject)
  constructor Create(Collection: TObject); virtual;
end;
TX = class(TP)
  Pad0: array[0..$0C-5] of Byte;
  F0C: Pointer;
  F10: TVector;
  F20: TVector;
  F30: TC004A89AC;
  F34: Single;
  constructor Create(Collection: TObject); override;
end;
function dep_004A21E8(X, Y, Z, W: Single): TVector;
implementation
constructor TC004A89AC.dep_004A9B84; begin end;
constructor TP.Create(Collection: TObject); begin end;
function dep_004A21E8(X, Y, Z, W: Single): TVector; begin end;
constructor TX.Create(Collection: TObject);
begin
  inherited Create(Collection);
  F10 := dep_004A21E8(1, 0, 0, 0);
  F20 := dep_004A21E8(1, 0, 0, 1);
  F0C := nil;
  F30 := TC004A89AC.dep_004A9B84;
  F30.F19 := False;
  F34 := 1;
end;
end.

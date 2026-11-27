unit GB00769058;
interface
type
TC007669B8 = class(TObject)
  Pad: array[4..$17] of Byte;
  F18: TObject;
  constructor dep_00768D58;
end;
TP = class(TObject)
  constructor Create(AOwner: TObject);
end;
TX = class(TP)
  Pad: array[4..$2F] of Byte;
  F30: Boolean;
  F34: TC007669B8;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  constructor Create(AOwner: TObject);
end;
implementation
constructor TC007669B8.dep_00768D58; begin end;
constructor TP.Create(AOwner: TObject); begin end;
constructor TX.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F30 := True;
  F34 := TC007669B8.dep_00768D58;
  F34.F18 := Self;
  F38 := 0;
  F3C := 0;
  F40 := 0;
end;
end.

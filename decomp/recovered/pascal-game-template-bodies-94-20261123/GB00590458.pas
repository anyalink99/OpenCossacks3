unit GB00590458;
interface
type
TS = set of 0..7;
TA = class(TObject) Pad: array[0..$48-5] of Byte; F48: Boolean; F49: Boolean; end;
TP = class(TObject)
  constructor Create(AOwner: TObject);
end;
TX = class(TP)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TS;
  Pad1: array[0..$A0-$3D-1] of Byte;
  FA0: TA;
  constructor Create(AOwner: TObject);
end;
implementation
constructor TP.Create(AOwner: TObject); begin end;
constructor TX.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  FA0.F48 := False;
  FA0.F49 := False;
  F3C := F3C + [0];
end;
end.

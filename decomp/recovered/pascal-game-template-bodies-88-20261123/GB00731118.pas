unit GB00731118;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TXClimaticZoneItem = class(TP)
  Pad0: array[0..$10-5] of Byte;
  F10: TObject;
  F14: TObject;
  F18: TObject;
  F1C: TObject;
  F20: Integer;
  F24: array[0..3] of TObject;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
destructor TXClimaticZoneItem.Destroy;
var I: Byte;
begin
  F10.Destroy;
  F14.Destroy;
  F18.Destroy;
  F1C.Destroy;
  for I := 0 to 3 do
    F24[I].Destroy;
  inherited Destroy;
end;
end.

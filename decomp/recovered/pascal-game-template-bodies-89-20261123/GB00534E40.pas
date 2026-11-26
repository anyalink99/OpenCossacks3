//@TDSManager.Destroy
//bind GB00534E40.TP.Destroy=0051934C
unit GB00534E40;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TDSManager = class(TP)
  Pad: array[0..$40-5] of Byte;
  F40: TObject;
  F44: TObject;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
destructor TDSManager.Destroy;
begin
  inherited Destroy;
  F40.Free;
  F44.Free;
end;
end.

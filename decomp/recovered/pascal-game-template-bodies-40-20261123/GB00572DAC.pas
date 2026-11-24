unit GB00572DAC;
interface
type
TP00572DAC = class(TObject) destructor Destroy; override; end;
TV00572DAC = class(TP00572DAC) destructor Destroy; override; end;
implementation
destructor TP00572DAC.Destroy;
begin end;
destructor TV00572DAC.Destroy;
begin
  inherited Destroy;
end;
end.

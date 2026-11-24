unit GB00791108;
interface
type
TV00791108 = class;
TP00791108 = class(TObject) destructor Destroy; override; end;
TV00791108 = class(TP00791108)
  Pad0: array[0..59] of Byte;
  F40: Integer;
  destructor Destroy; override;
end;
implementation
destructor TP00791108.Destroy;
begin end;
destructor TV00791108.Destroy;
begin
  F40 := 0;
  inherited Destroy;
end;
end.

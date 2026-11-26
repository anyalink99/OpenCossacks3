unit GB00576660;
interface
type
TX = class(TObject)
  F4: TObject;
  Pad0: array[0..$14-8-1] of Byte;
  F14: TObject;
  F18: TObject;
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
begin
  inherited Destroy;
  F4.Free;
  F14.Free;
  F18.Free;
end;
end.

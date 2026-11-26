unit GB00789CA0;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: TObject;
  Pad0: array[0..$9C-$C-1] of Byte;
  F9C: TObject;
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
begin
  F8.Destroy;
  F9C.Destroy;
  inherited Destroy;
end;
end.

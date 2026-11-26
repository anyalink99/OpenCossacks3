unit GB0058C25C;
interface
type
TX = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TObject;
  F10: TObject;
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
begin
  FC.Free;
  F10.Free;
  inherited;
end;
end.

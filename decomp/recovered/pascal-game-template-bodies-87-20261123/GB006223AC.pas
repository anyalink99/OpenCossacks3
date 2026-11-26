unit GB006223AC;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TObject;
  F10: TObject;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
destructor TX.Destroy;
begin
  inherited Destroy;
  FC.Free;
  F10.Free;
end;
end.

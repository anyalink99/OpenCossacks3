unit GB00851F94;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: TObject;
  FC: Pointer;
  F10: TObject;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
destructor TX.Destroy;
begin
  F10.Free;
  FC := nil;
  F8.Free;
  inherited Destroy;
end;
end.

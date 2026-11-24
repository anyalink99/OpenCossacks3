unit GB0077156C;
interface
type
TV0077156C = class;
TP0077156C = class(TObject) destructor Destroy; override; end;
TV0077156C = class(TP0077156C)
  Pad0: array[0..59] of Byte;
  F40: Integer;
  destructor Destroy; override;
end;
implementation
destructor TP0077156C.Destroy;
begin end;
destructor TV0077156C.Destroy;
begin
  F40 := 0;
  inherited Destroy;
end;
end.

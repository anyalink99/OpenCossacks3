unit GB0072956C;
interface
type
TX = class(TObject)
  Pad: array[0..$44-5] of Byte;
  F44: TObject;

  destructor Destroy; override;
end;
implementation

destructor TX.Destroy;
begin
  F44.Free;
  inherited Destroy;
end;
end.

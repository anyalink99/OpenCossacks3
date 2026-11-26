unit GB007E7988;
interface
type
TX = class(TObject)
  F4: TObject;
  F8: TObject;

  destructor Destroy; override;
end;
implementation

destructor TX.Destroy;
begin
  F4.Free;
  F8.Free;
  inherited Destroy;
end;
end.

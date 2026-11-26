unit GB008D2594;
interface
type
TX = class(TObject)
  Pad: array[0..$48-5] of Byte;
  F48: TObject;

  destructor Destroy; override;
end;
implementation

destructor TX.Destroy;
begin
  F48.Destroy;
  inherited Destroy;
end;
end.

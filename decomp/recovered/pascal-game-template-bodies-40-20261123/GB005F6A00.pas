unit GB005F6A00;
interface
type
TV005F6A00 = class;
TP005F6A00 = class(TObject) destructor Destroy; override; end;
TV005F6A00 = class(TP005F6A00)
  Pad0: array[0..611] of Byte;
  F268: AnsiString;
  destructor Destroy; override;
end;
implementation
destructor TP005F6A00.Destroy;
begin end;
destructor TV005F6A00.Destroy;
begin
  F268 := '';
  inherited Destroy;
end;
end.

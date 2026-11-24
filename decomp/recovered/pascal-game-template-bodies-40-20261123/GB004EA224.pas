unit GB004EA224;
interface
type
TV004EA224 = class;
TP004EA224 = class(TObject) destructor Destroy; override; end;
TV004EA224 = class(TP004EA224)
  Pad0: array[0..35] of Byte;
  F28: Integer;
  destructor Destroy; override;
end;
implementation
destructor TP004EA224.Destroy;
begin end;
destructor TV004EA224.Destroy;
begin
  F28 := 0;
  inherited Destroy;
end;
end.

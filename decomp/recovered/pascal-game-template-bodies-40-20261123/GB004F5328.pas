unit GB004F5328;
interface
type
TV004F5328 = class;
TP004F5328 = class(TObject) destructor Destroy; override; end;
TV004F5328 = class(TP004F5328)
  Pad0: array[0..27] of Byte;
  F20: Integer;
  destructor Destroy; override;
end;
implementation
destructor TP004F5328.Destroy;
begin end;
destructor TV004F5328.Destroy;
begin
  F20 := 0;
  inherited Destroy;
end;
end.

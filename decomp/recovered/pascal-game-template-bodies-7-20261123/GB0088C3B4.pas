unit GB0088C3B4;
interface
type
TP0088C3B4 = class(TObject) destructor Destroy; override; end;
TV0088C3B4 = class(TP0088C3B4) Pad0: array[0..99] of Byte; F68: TObject; destructor Destroy; override; end;
implementation
destructor TP0088C3B4.Destroy;
begin end;
destructor TV0088C3B4.Destroy;
begin F68.Free; inherited Destroy; end;
end.

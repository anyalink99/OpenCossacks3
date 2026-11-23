unit GB0088C5C4;
interface
type
TP0088C5C4 = class(TObject) destructor Destroy; override; end;
TV0088C5C4 = class(TP0088C5C4) Pad0: array[0..131] of Byte; F88: TObject; Pad1: array[0..7] of Byte; F94: TObject; F98: TObject; destructor Destroy; override; end;
implementation
destructor TP0088C5C4.Destroy;
begin end;
destructor TV0088C5C4.Destroy;
begin F88.Free; F94.Free; F98.Free; inherited Destroy; end;
end.

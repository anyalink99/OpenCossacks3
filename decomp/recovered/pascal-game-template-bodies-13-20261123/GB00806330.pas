unit GB00806330;
interface
type
TP00806330 = class(TObject) destructor Destroy; override; end;
TV00806330 = class(TP00806330) Pad0: array[0..3] of Byte; F8: Pointer;  destructor Destroy; override; end;
implementation
destructor TP00806330.Destroy;
begin end;
destructor TV00806330.Destroy;
begin F8 := nil; inherited Destroy; end;
end.

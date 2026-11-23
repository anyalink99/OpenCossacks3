unit GB0088CEA8;
interface
type
TP0088CEA8 = class(TObject) destructor Destroy; override; end;
TV0088CEA8 = class(TP0088CEA8) Pad0: array[0..179] of Byte; FB8: TObject; Pad1: array[0..51] of Byte; FF0: Pointer;  destructor Destroy; override; end;
implementation
destructor TP0088CEA8.Destroy;
begin end;
destructor TV0088CEA8.Destroy;
begin FB8.Free; FF0 := nil; inherited Destroy; end;
end.

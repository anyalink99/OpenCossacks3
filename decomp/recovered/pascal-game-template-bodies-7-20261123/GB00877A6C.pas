unit GB00877A6C;
interface
type
TP00877A6C = class(TObject) destructor Destroy; override; end;
TV00877A6C = class(TP00877A6C) Pad0: array[0..219] of Byte; FE0: TObject; Pad1: array[0..3] of Byte; FE8: TObject; destructor Destroy; override; end;
implementation
destructor TP00877A6C.Destroy;
begin end;
destructor TV00877A6C.Destroy;
begin FE0.Free; FE8.Free; inherited Destroy; end;
end.

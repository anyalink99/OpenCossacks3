unit GB00875A1C;
interface
type
TP00875A1C = class(TObject) destructor Destroy; override; end;
TV00875A1C = class(TP00875A1C) Pad0: array[0..199] of Byte; FCC: TObject; Pad1: array[0..7] of Byte; FD8: TObject; Pad2: array[0..11] of Byte; FE8: TObject; destructor Destroy; override; end;
implementation
destructor TP00875A1C.Destroy;
begin end;
destructor TV00875A1C.Destroy;
begin FCC.Free; FD8.Free; FE8.Free; inherited Destroy; end;
end.

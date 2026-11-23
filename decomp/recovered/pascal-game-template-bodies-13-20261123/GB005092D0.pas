unit GB005092D0;
interface
type
TP005092D0 = class(TObject) destructor Destroy; override; end;
TV005092D0 = class(TP005092D0) Pad0: array[0..195] of Byte; FC8: TObject; Pad1: array[0..3] of Byte; FD0: TObject; FD4: TObject; FD8: TObject; procedure dep_00509C48; destructor Destroy; override; end;
implementation
destructor TP005092D0.Destroy;
begin end;
procedure TV005092D0.dep_00509C48;
begin end;
destructor TV005092D0.Destroy;
begin FD0.Free; dep_00509C48; FD8.Free; FD4.Free; FC8.Free; inherited Destroy; end;
end.

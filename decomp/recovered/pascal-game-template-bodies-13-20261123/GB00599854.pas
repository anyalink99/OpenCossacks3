unit GB00599854;
interface
type
TP00599854 = class(TObject) destructor Destroy; override; end;
TV00599854 = class(TP00599854) Pad0: array[0..43] of Byte; F30: TObject; procedure dep_00599ACC; destructor Destroy; override; end;
implementation
destructor TP00599854.Destroy;
begin end;
procedure TV00599854.dep_00599ACC;
begin end;
destructor TV00599854.Destroy;
begin dep_00599ACC; F30.Free; inherited Destroy; end;
end.

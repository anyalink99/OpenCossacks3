unit GB006059C4;
interface
type
TP006059C4 = class(TObject) destructor Destroy; override; end;
TV006059C4 = class(TP006059C4) Pad0: array[0..7] of Byte; FC: TObject; procedure dep_00605B08; destructor Destroy; override; end;
implementation
destructor TP006059C4.Destroy;
begin end;
procedure TV006059C4.dep_00605B08;
begin end;
destructor TV006059C4.Destroy;
begin dep_00605B08; FC.Free; inherited Destroy; end;
end.

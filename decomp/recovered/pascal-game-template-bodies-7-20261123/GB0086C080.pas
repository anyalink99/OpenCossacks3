unit GB0086C080;
interface
type
TP0086C080 = class(TObject) destructor Destroy; override; end;
TV0086C080 = class(TP0086C080) Pad0: array[0..523] of Byte; F210: TObject; destructor Destroy; override; end;
implementation
destructor TP0086C080.Destroy;
begin end;
destructor TV0086C080.Destroy;
begin F210.Free; inherited Destroy; end;
end.

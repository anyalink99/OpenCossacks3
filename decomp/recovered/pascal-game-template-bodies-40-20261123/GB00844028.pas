unit GB00844028;
interface
type
TV00844028 = class;
TW00844028_1 = class;
TP00844028 = class(TObject) destructor Destroy; override; end;
TV00844028 = class(TP00844028)
  Pad0: array[0..7] of Byte;
  FC: TW00844028_1;
  procedure dep_0084427C;
  destructor Destroy; override;
end;
TW00844028_1 = class(TObject)

end;
implementation
procedure TV00844028.dep_0084427C;
begin end;
destructor TP00844028.Destroy;
begin end;
destructor TV00844028.Destroy;
begin
  dep_0084427C;
  FC.Destroy;
  inherited Destroy;
end;
end.

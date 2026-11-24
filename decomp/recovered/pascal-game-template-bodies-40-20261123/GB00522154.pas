unit GB00522154;
interface
type
TV00522154 = class;
TW00522154_1 = class;
TV00522154 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW00522154_1;
  destructor Destroy; override;
end;
TW00522154_1 = class(TObject)
  procedure dep_0089E1B4;
end;
implementation
procedure TW00522154_1.dep_0089E1B4;
begin end;
destructor TV00522154.Destroy;
begin
  F8.dep_0089E1B4;
  inherited Destroy;
end;
end.

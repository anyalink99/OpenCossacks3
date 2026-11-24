unit GB0079B368;
interface
type
TW0079B368_0 = class;
TW0079B368_1 = class;
TV0079B368 = class;
TW0079B368_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0079B368_1;
end;
TW0079B368_1 = class(TObject)

end;
TV0079B368 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: TW0079B368_0;
  destructor Destroy; override;
end;
implementation
destructor TV0079B368.Destroy;
var L0: TW0079B368_1;
begin
  L0 := F38.F8;
  F38.Free;
  L0.Free;
  inherited Destroy;
end;
end.

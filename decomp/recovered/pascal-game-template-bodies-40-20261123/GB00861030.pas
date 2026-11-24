unit GB00861030;
interface
type
TV00861030 = class;
TW00861030_1 = class;
TP00861030 = class(TObject) destructor Destroy; override; end;
TV00861030 = class(TP00861030)
  Pad0: array[0..43] of Byte;
  F30: TW00861030_1;
  procedure dep_00861204;
  destructor Destroy; override;
end;
TW00861030_1 = class(TObject)

end;
implementation
procedure TV00861030.dep_00861204;
begin end;
destructor TP00861030.Destroy;
begin end;
destructor TV00861030.Destroy;
begin
  dep_00861204;
  F30.Free;
  inherited Destroy;
end;
end.

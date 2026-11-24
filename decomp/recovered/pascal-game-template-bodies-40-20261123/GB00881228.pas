unit GB00881228;
interface
type
TV00881228 = class;
TW00881228_1 = class;
TP00881228 = class(TObject) destructor Destroy; override; end;
TV00881228 = class(TP00881228)
  Pad0: array[0..155] of Byte;
  FA0: TW00881228_1;
  procedure dep_008811A4;
  destructor Destroy; override;
end;
TW00881228_1 = class(TObject)

end;
implementation
procedure TV00881228.dep_008811A4;
begin end;
destructor TP00881228.Destroy;
begin end;
destructor TV00881228.Destroy;
begin
  dep_008811A4;
  FA0.Free;
  inherited Destroy;
end;
end.

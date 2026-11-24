unit GB00887208;
interface
type
TV00887208 = class;
TW00887208_1 = class;
TP00887208 = class(TObject) destructor Destroy; override; end;
TV00887208 = class(TP00887208)
  Pad0: array[0..155] of Byte;
  FA0: TW00887208_1;
  procedure dep_00887184;
  destructor Destroy; override;
end;
TW00887208_1 = class(TObject)

end;
implementation
procedure TV00887208.dep_00887184;
begin end;
destructor TP00887208.Destroy;
begin end;
destructor TV00887208.Destroy;
begin
  dep_00887184;
  FA0.Free;
  inherited Destroy;
end;
end.

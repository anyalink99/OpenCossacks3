unit GB00742E64;
interface
type
TV00742E64 = class;
TW00742E64_1 = class;
TP00742E64 = class(TObject) destructor Destroy; override; end;
TV00742E64 = class(TP00742E64)
  Pad0: array[0..155] of Byte;
  FA0: TW00742E64_1;
  procedure dep_00743D9C;
  destructor Destroy; override;
end;
TW00742E64_1 = class(TObject)

end;
implementation
procedure TV00742E64.dep_00743D9C;
begin end;
destructor TP00742E64.Destroy;
begin end;
destructor TV00742E64.Destroy;
begin
  dep_00743D9C;
  FA0.Free;
  inherited Destroy;
end;
end.

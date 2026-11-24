unit GB005957F0;
interface
type
TW005957F0_0 = class;
TV005957F0 = class;
TW005957F0_2 = class;
TW005957F0_0 = class(TObject)

end;
TP005957F0 = class(TObject) destructor Destroy; override; end;
TV005957F0 = class(TP005957F0)
  Pad0: array[0..179] of Byte;
  FB8: TW005957F0_2;
  Pad1: array[0..3] of Byte;
  FC0: TW005957F0_0;
  destructor Destroy; override;
end;
TW005957F0_2 = class(TObject)

end;
implementation
destructor TP005957F0.Destroy;
begin end;
destructor TV005957F0.Destroy;
begin
  FC0.Destroy;
  FB8.Destroy;
  inherited Destroy;
end;
end.

unit GB005BB294;
interface
type
TV005BB294 = class;
TW005BB294_1 = class;
TP005BB294 = class(TObject) destructor Destroy; override; end;
TV005BB294 = class(TP005BB294)
  Pad0: array[0..59] of Byte;
  F40: TW005BB294_1;
  destructor Destroy; override;
end;
TW005BB294_1 = class(TObject)
  procedure dep_0089E1B4;
end;
implementation
procedure TW005BB294_1.dep_0089E1B4;
begin end;
destructor TP005BB294.Destroy;
begin end;
destructor TV005BB294.Destroy;
begin
  F40.dep_0089E1B4;
  inherited Destroy;
end;
end.

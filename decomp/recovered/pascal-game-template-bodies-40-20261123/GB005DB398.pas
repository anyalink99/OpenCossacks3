unit GB005DB398;
interface
type
TW005DB398_0 = class;
TV005DB398 = class;
TW005DB398_2 = class;
TW005DB398_3 = class;
TW005DB398_4 = class;
TW005DB398_0 = class(TObject)

end;
TP005DB398 = class(TObject) destructor Destroy; override; end;
TV005DB398 = class(TP005DB398)
  Pad0: array[0..155] of Byte;
  FA0: TW005DB398_2;
  Pad1: array[0..155] of Byte;
  F140: TW005DB398_4;
  Pad2: array[0..3] of Byte;
  F148: TW005DB398_0;
  procedure dep_005DB24C;
  destructor Destroy; override;
end;
TW005DB398_2 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW005DB398_3;
end;
TW005DB398_3 = class(TObject)
  procedure dep_004CFEDC;
  procedure dep_004CFEE0;
end;
TW005DB398_4 = class(TObject)

end;
implementation
procedure TV005DB398.dep_005DB24C;
begin end;
procedure TW005DB398_3.dep_004CFEDC;
begin end;
procedure TW005DB398_3.dep_004CFEE0;
begin end;
destructor TP005DB398.Destroy;
begin end;
destructor TV005DB398.Destroy;
begin
  F148.Destroy;
  FA0.F30.dep_004CFEDC;
  dep_005DB24C;
  F140.Destroy;
  FA0.F30.dep_004CFEE0;
  inherited Destroy;
end;
end.

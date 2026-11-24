unit GB00579E78;
interface
type
TW00579E78_0 = class;
TV00579E78 = class;
TW00579E78_0 = class(TObject)

end;
TP00579E78 = class(TObject) destructor Destroy; override; end;
TV00579E78 = class(TP00579E78)
  Pad0: array[0..515] of Byte;
  F208: TW00579E78_0;
  destructor Destroy; override;
end;
implementation
destructor TP00579E78.Destroy;
begin end;
destructor TV00579E78.Destroy;
begin
  F208.Free;
  F208 := nil;
  inherited Destroy;
end;
end.

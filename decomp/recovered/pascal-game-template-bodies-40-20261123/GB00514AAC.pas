unit GB00514AAC;
interface
type
TW00514AAC_0 = class;
TV00514AAC = class;
TW00514AAC_0 = class(TObject)

end;
TP00514AAC = class(TObject) destructor Destroy; override; end;
TV00514AAC = class(TP00514AAC)
  Pad0: array[0..15] of Byte;
  F14: TW00514AAC_0;
  destructor Destroy; override;
end;
implementation
destructor TP00514AAC.Destroy;
begin end;
destructor TV00514AAC.Destroy;
begin
  F14.Free;
  inherited Destroy;
end;
end.

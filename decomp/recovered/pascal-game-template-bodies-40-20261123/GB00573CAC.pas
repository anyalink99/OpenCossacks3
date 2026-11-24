unit GB00573CAC;
interface
type
TW00573CAC_0 = class;
TV00573CAC = class;
TW00573CAC_0 = class(TObject)

end;
TP00573CAC = class(TObject) destructor Destroy; override; end;
TV00573CAC = class(TP00573CAC)
  Pad0: array[0..11] of Byte;
  F10: TW00573CAC_0;
  destructor Destroy; override;
end;
implementation
destructor TP00573CAC.Destroy;
begin end;
destructor TV00573CAC.Destroy;
begin
  F10.Destroy;
  inherited Destroy;
end;
end.

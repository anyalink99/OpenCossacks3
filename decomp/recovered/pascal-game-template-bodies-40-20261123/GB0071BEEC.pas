unit GB0071BEEC;
interface
type
TW0071BEEC_0 = class;
TV0071BEEC = class;
TW0071BEEC_2 = class;
TW0071BEEC_0 = class(TObject)

end;
TP0071BEEC = class(TObject) destructor Destroy; override; end;
TV0071BEEC = class(TP0071BEEC)
  Pad0: array[0..11] of Byte;
  F10: TW0071BEEC_0;
  Pad1: array[0..11] of Byte;
  F20: TW0071BEEC_2;
  destructor Destroy; override;
end;
TW0071BEEC_2 = class(TObject)

end;
implementation
destructor TP0071BEEC.Destroy;
begin end;
destructor TV0071BEEC.Destroy;
begin
  F10.Destroy;
  F20.Destroy;
  inherited Destroy;
end;
end.

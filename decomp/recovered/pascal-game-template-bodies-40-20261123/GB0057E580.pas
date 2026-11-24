unit GB0057E580;
interface
type
TW0057E580_0 = class;
TV0057E580 = class;
TW0057E580_0 = class(TObject)

end;
TP0057E580 = class(TObject) destructor Destroy; override; end;
TV0057E580 = class(TP0057E580)
  Pad0: array[0..23] of Byte;
  F1C: TW0057E580_0;
  destructor Destroy; override;
end;
implementation
destructor TP0057E580.Destroy;
begin end;
destructor TV0057E580.Destroy;
begin
  F1C.Destroy;
  inherited Destroy;
end;
end.

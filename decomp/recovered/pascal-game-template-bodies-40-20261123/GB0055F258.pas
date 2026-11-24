unit GB0055F258;
interface
type
TW0055F258_0 = class;
TV0055F258 = class;
TW0055F258_0 = class(TObject)

end;
TP0055F258 = class(TObject) destructor Destroy; override; end;
TV0055F258 = class(TP0055F258)
  Pad0: array[0..115] of Byte;
  F78: TW0055F258_0;
  destructor Destroy; override;
end;
implementation
destructor TP0055F258.Destroy;
begin end;
destructor TV0055F258.Destroy;
begin
  F78.Free;
  inherited Destroy;
end;
end.

unit GB0057E414;
interface
type
TW0057E414_0 = class;
TV0057E414 = class;
TW0057E414_0 = class(TObject)

end;
TP0057E414 = class(TObject) destructor Destroy; override; end;
TV0057E414 = class(TP0057E414)
  Pad0: array[0..7] of Byte;
  FC: TW0057E414_0;
  destructor Destroy; override;
end;
implementation
destructor TP0057E414.Destroy;
begin end;
destructor TV0057E414.Destroy;
begin
  FC.Free;
  inherited Destroy;
end;
end.

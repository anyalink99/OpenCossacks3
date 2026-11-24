unit GB0072A438;
interface
type
TW0072A438_0 = class;
TV0072A438 = class;
TW0072A438_0 = class(TObject)

end;
TP0072A438 = class(TObject) destructor Destroy; override; end;
TV0072A438 = class(TP0072A438)
  Pad0: array[0..11] of Byte;
  F10: TW0072A438_0;
  destructor Destroy; override;
end;
implementation
destructor TP0072A438.Destroy;
begin end;
destructor TV0072A438.Destroy;
begin
  F10.Free;
  inherited Destroy;
end;
end.

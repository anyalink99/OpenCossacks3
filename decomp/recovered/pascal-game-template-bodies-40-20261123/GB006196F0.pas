unit GB006196F0;
interface
type
TW006196F0_0 = class;
TV006196F0 = class;
TW006196F0_2 = class;
TW006196F0_0 = class(TObject)

end;
TP006196F0 = class(TObject) destructor Destroy; override; end;
TV006196F0 = class(TP006196F0)
  Pad0: array[0..7] of Byte;
  FC: TW006196F0_0;
  F10: TW006196F0_2;
  destructor Destroy; override;
end;
TW006196F0_2 = class(TObject)

end;
implementation
destructor TP006196F0.Destroy;
begin end;
destructor TV006196F0.Destroy;
begin
  FC.Free;
  F10.Free;
  inherited Destroy;
end;
end.

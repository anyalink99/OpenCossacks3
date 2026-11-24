unit GB005DAAD0;
interface
type
TW005DAAD0_0 = class;
TV005DAAD0 = class;
TW005DAAD0_2 = class;
TW005DAAD0_0 = class(TObject)

end;
TP005DAAD0 = class(TObject) destructor Destroy; override; end;
TV005DAAD0 = class(TP005DAAD0)
  Pad0: array[0..43] of Byte;
  F30: TW005DAAD0_2;
  F34: TW005DAAD0_0;
  destructor Destroy; override;
end;
TW005DAAD0_2 = class(TObject)

end;
implementation
destructor TP005DAAD0.Destroy;
begin end;
destructor TV005DAAD0.Destroy;
begin
  F34.Destroy;
  F30.Destroy;
  inherited Destroy;
end;
end.

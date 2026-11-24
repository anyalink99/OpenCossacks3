unit GB00845A70;
interface
type
TW00845A70_0 = class;
TV00845A70 = class;
TW00845A70_0 = class(TObject)

end;
TP00845A70 = class(TObject) destructor Destroy; override; end;
TV00845A70 = class(TP00845A70)
  Pad0: array[0..7] of Byte;
  FC: TW00845A70_0;
  destructor Destroy; override;
end;
implementation
destructor TP00845A70.Destroy;
begin end;
destructor TV00845A70.Destroy;
begin
  FC.Destroy;
  inherited Destroy;
end;
end.

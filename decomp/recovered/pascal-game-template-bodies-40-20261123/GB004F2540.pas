unit GB004F2540;
interface
type
TW004F2540_0 = class;
TV004F2540 = class;
TW004F2540_0 = class(TObject)

end;
TP004F2540 = class(TObject) destructor Destroy; override; end;
TV004F2540 = class(TP004F2540)
  Pad0: array[0..7] of Byte;
  FC: TW004F2540_0;
  destructor Destroy; override;
end;
implementation
destructor TP004F2540.Destroy;
begin end;
destructor TV004F2540.Destroy;
begin
  FC.Free;
  inherited Destroy;
end;
end.

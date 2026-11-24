unit GB005B3918;
interface
type
TW005B3918_0 = class;
TV005B3918 = class;
TW005B3918_0 = class(TObject)

end;
TV005B3918 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW005B3918_0;
  destructor Destroy; override;
end;
implementation
destructor TV005B3918.Destroy;
begin
  FC.Free;
  inherited Destroy;
end;
end.

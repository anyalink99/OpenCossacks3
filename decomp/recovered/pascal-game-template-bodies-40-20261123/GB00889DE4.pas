unit GB00889DE4;
interface
type
TW00889DE4_0 = class;
TV00889DE4 = class;
TW00889DE4_2 = class;
TW00889DE4_3 = class;
TW00889DE4_0 = class(TObject)

end;
TP00889DE4 = class(TObject) destructor Destroy; override; end;
TV00889DE4 = class(TP00889DE4)
  Pad0: array[0..19] of Byte;
  F18: TW00889DE4_2;
  F1C: TW00889DE4_3;
  F20: TW00889DE4_0;
  destructor Destroy; override;
end;
TW00889DE4_2 = class(TObject)

end;
TW00889DE4_3 = class(TObject)

end;
implementation
destructor TP00889DE4.Destroy;
begin end;
destructor TV00889DE4.Destroy;
begin
  F20.Free;
  F18.Free;
  F1C.Free;
  inherited Destroy;
end;
end.

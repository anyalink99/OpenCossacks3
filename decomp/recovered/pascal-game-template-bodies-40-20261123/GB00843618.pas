unit GB00843618;
interface
type
TW00843618_0 = class;
TV00843618 = class;
TW00843618_2 = class;
TW00843618_0 = class(TObject)

end;
TP00843618 = class(TObject) destructor Destroy; override; end;
TV00843618 = class(TP00843618)
  Pad0: array[0..23] of Byte;
  F1C: TW00843618_0;
  Pad1: array[0..7] of Byte;
  F28: TW00843618_2;
  destructor Destroy; override;
end;
TW00843618_2 = class(TObject)

end;
implementation
destructor TP00843618.Destroy;
begin end;
destructor TV00843618.Destroy;
begin
  F1C.Destroy;
  F28.Destroy;
  inherited Destroy;
end;
end.

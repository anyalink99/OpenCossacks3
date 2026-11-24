unit GB00844744;
interface
type
TW00844744_0 = class;
TV00844744 = class;
TW00844744_2 = class;
TW00844744_0 = class(TObject)

end;
TP00844744 = class(TObject) destructor Destroy; override; end;
TV00844744 = class(TP00844744)
  Pad0: array[0..27] of Byte;
  F20: TW00844744_0;
  Pad1: array[0..7] of Byte;
  F2C: TW00844744_2;
  destructor Destroy; override;
end;
TW00844744_2 = class(TObject)

end;
implementation
destructor TP00844744.Destroy;
begin end;
destructor TV00844744.Destroy;
begin
  F20.Destroy;
  F2C.Destroy;
  inherited Destroy;
end;
end.

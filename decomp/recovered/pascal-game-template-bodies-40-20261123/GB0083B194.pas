unit GB0083B194;
interface
type
TW0083B194_0 = class;
TV0083B194 = class;
TW0083B194_2 = class;
TW0083B194_3 = class;
TW0083B194_0 = class(TObject)

end;
TP0083B194 = class(TObject) destructor Destroy; override; end;
TV0083B194 = class(TP0083B194)
  Pad0: array[0..27] of Byte;
  F20: TW0083B194_0;
  Pad1: array[0..7] of Byte;
  F2C: TW0083B194_2;
  Pad2: array[0..3] of Byte;
  F34: TW0083B194_3;
  destructor Destroy; override;
end;
TW0083B194_2 = class(TObject)

end;
TW0083B194_3 = class(TObject)

end;
implementation
destructor TP0083B194.Destroy;
begin end;
destructor TV0083B194.Destroy;
begin
  F20.Destroy;
  F2C.Destroy;
  F34.Destroy;
  inherited Destroy;
end;
end.

unit GB008A03C8;
interface
type
TW008A03C8_0 = class;
TV008A03C8 = class;
TW008A03C8_0 = class(TObject)

end;
TP008A03C8 = class(TObject) destructor Destroy; override; end;
TV008A03C8 = class(TP008A03C8)
  Pad0: array[0..767] of Byte;
  F304: TW008A03C8_0;
  destructor Destroy; override;
end;
implementation
destructor TP008A03C8.Destroy;
begin end;
destructor TV008A03C8.Destroy;
begin
  F304.Free;
  inherited Destroy;
end;
end.

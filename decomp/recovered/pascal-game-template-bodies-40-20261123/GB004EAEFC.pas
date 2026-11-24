unit GB004EAEFC;
interface
type
TW004EAEFC_0 = class;
TV004EAEFC = class;
TW004EAEFC_2 = class;
TW004EAEFC_0 = class(TObject)

end;
TP004EAEFC = class(TObject) destructor Destroy; override; end;
TV004EAEFC = class(TP004EAEFC)
  Pad0: array[0..39] of Byte;
  F2C: TW004EAEFC_2;
  F30: TW004EAEFC_0;
  destructor Destroy; override;
end;
TW004EAEFC_2 = class(TObject)

end;
implementation
destructor TP004EAEFC.Destroy;
begin end;
destructor TV004EAEFC.Destroy;
begin
  F30.Free;
  F2C.Free;
  inherited Destroy;
end;
end.

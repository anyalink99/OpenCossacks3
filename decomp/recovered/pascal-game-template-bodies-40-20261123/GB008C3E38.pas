unit GB008C3E38;
interface
type
TW008C3E38_0 = class;
TV008C3E38 = class;
TW008C3E38_0 = class(TObject)

end;
TV008C3E38 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW008C3E38_0;
  destructor Destroy; override;
end;
implementation
destructor TV008C3E38.Destroy;
begin
  F8.Free;
  inherited Destroy;
end;
end.

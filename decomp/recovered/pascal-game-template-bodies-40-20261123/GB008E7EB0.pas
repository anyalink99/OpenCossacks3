unit GB008E7EB0;
interface
type
TW008E7EB0_0 = class;
TV008E7EB0 = class;
TW008E7EB0_0 = class(TObject)

end;
TV008E7EB0 = class(TObject)
  F4: TW008E7EB0_0;
  destructor Destroy; override;
end;
implementation
destructor TV008E7EB0.Destroy;
begin
  F4.Free;
  inherited Destroy;
end;
end.

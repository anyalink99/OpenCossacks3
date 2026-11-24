unit GB0054161C;
interface
type
TV0054161C = class;
TW0054161C_1 = class;
TV0054161C = class(TObject)
  F4: TW0054161C_1;
  procedure dep_00541650;
  destructor Destroy; override;
end;
TW0054161C_1 = class(TObject)

end;
implementation
procedure TV0054161C.dep_00541650;
begin end;
destructor TV0054161C.Destroy;
begin
  dep_00541650;
  F4.Free;
  inherited Destroy;
end;
end.

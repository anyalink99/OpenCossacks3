unit GB005DDA1C;
interface
type
TV005DDA1C = class;
TW005DDA1C_1 = class;
TV005DDA1C = class(TObject)
  F4: TW005DDA1C_1;
  procedure dep_005DDA50;
  destructor Destroy; override;
end;
TW005DDA1C_1 = class(TObject)

end;
implementation
procedure TV005DDA1C.dep_005DDA50;
begin end;
destructor TV005DDA1C.Destroy;
begin
  dep_005DDA50;
  F4.Free;
  inherited Destroy;
end;
end.

unit GB005D7798;
interface
type
TW005D7798_0 = class;
TV005D7798 = class;
TW005D7798_2 = class;
TW005D7798_0 = class(TObject)

end;
TP005D7798 = class(TObject) destructor Destroy; override; end;
TV005D7798 = class(TP005D7798)
  Pad0: array[0..83] of Byte;
  F58: TW005D7798_0;
  F5C: TW005D7798_2;
  destructor Destroy; override;
end;
TW005D7798_2 = class(TObject)

end;
implementation
destructor TP005D7798.Destroy;
begin end;
destructor TV005D7798.Destroy;
begin
  F58.Free;
  F5C.Free;
  inherited Destroy;
end;
end.

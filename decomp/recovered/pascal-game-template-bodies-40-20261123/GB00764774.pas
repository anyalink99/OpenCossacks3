unit GB00764774;
interface
type
TV00764774 = class;
TW00764774_1 = class;
TW00764774_2 = class;
TW00764774_3 = class;
TP00764774 = class(TObject) destructor Destroy; override; end;
TV00764774 = class(TP00764774)
  Pad0: array[0..155] of Byte;
  FA0: TW00764774_1;
  FA4: TW00764774_2;
  FA8: TW00764774_3;
  procedure dep_00764AC8;
  destructor Destroy; override;
end;
TW00764774_1 = class(TObject)

end;
TW00764774_2 = class(TObject)

end;
TW00764774_3 = class(TObject)

end;
implementation
procedure TV00764774.dep_00764AC8;
begin end;
destructor TP00764774.Destroy;
begin end;
destructor TV00764774.Destroy;
begin
  dep_00764AC8;
  FA0.Free;
  FA4.Free;
  FA8.Free;
  inherited Destroy;
end;
end.

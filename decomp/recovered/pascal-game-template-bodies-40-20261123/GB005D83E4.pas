unit GB005D83E4;
interface
type
TV005D83E4 = class;
TW005D83E4_1 = class;
TW005D83E4_2 = class;
TW005D83E4_3 = class;
TW005D83E4_4 = class;
TW005D83E4_5 = class;
TW005D83E4_6 = class;
TP005D83E4 = class(TObject) destructor Destroy; override; end;
TV005D83E4 = class(TP005D83E4)
  Pad0: array[0..155] of Byte;
  FA0: TW005D83E4_6;
  FA4: TW005D83E4_1;
  FA8: TW005D83E4_2;
  FAC: TW005D83E4_3;
  Pad1: array[0..3] of Byte;
  FB4: TW005D83E4_4;
  FB8: TW005D83E4_5;
  procedure dep_005D8460;
  destructor Destroy; override;
end;
TW005D83E4_1 = class(TObject)

end;
TW005D83E4_2 = class(TObject)

end;
TW005D83E4_3 = class(TObject)

end;
TW005D83E4_4 = class(TObject)

end;
TW005D83E4_5 = class(TObject)

end;
TW005D83E4_6 = class(TObject)
  procedure dep_0089E1B4;
end;
implementation
procedure TV005D83E4.dep_005D8460;
begin end;
procedure TW005D83E4_6.dep_0089E1B4;
begin end;
destructor TP005D83E4.Destroy;
begin end;
destructor TV005D83E4.Destroy;
begin
  dep_005D8460;
  FA4.Free;
  FA8.Free;
  FAC.Free;
  FB4.Free;
  FB8.Free;
  FA0.dep_0089E1B4;
  inherited Destroy;
end;
end.

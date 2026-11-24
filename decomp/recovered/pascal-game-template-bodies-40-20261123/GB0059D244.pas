unit GB0059D244;
interface
type
TW0059D244_0 = class;
TV0059D244 = class;
TW0059D244_2 = class;
TW0059D244_3 = class;
TW0059D244_4 = class;
TW0059D244_5 = class;
TW0059D244_6 = class;
TW0059D244_7 = class;
TW0059D244_8 = class;
TW0059D244_9 = class;
TW0059D244_10 = class;
TW0059D244_0 = class(TObject)

end;
TP0059D244 = class(TObject) destructor Destroy; override; end;
TV0059D244 = class(TP0059D244)
  Pad0: array[0..159] of Byte;
  FA4: TW0059D244_0;
  FA8: TW0059D244_3;
  FAC: TW0059D244_2;
  FB0: TW0059D244_4;
  FB4: TW0059D244_5;
  FB8: TW0059D244_6;
  FBC: TW0059D244_7;
  FC0: TW0059D244_8;
  FC4: TW0059D244_9;
  FC8: TW0059D244_10;
  destructor Destroy; override;
end;
TW0059D244_2 = class(TObject)

end;
TW0059D244_3 = class(TObject)

end;
TW0059D244_4 = class(TObject)

end;
TW0059D244_5 = class(TObject)

end;
TW0059D244_6 = class(TObject)

end;
TW0059D244_7 = class(TObject)

end;
TW0059D244_8 = class(TObject)

end;
TW0059D244_9 = class(TObject)

end;
TW0059D244_10 = class(TObject)

end;
implementation
destructor TP0059D244.Destroy;
begin end;
destructor TV0059D244.Destroy;
begin
  FA4.Free;
  FAC.Free;
  FA8.Free;
  FB0.Free;
  FB4.Free;
  FB8.Free;
  FBC.Free;
  FC0.Free;
  FC4.Free;
  FC8.Free;
  inherited Destroy;
end;
end.

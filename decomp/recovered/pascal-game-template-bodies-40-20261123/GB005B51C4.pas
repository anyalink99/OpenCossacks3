unit GB005B51C4;
interface
type
TV005B51C4 = class;
TW005B51C4_1 = class;
TW005B51C4_2 = class;
TW005B51C4_3 = class;
TW005B51C4_4 = class;
TW005B51C4_5 = class;
TW005B51C4_6 = class;
TW005B51C4_7 = class;
TW005B51C4_8 = class;
TW005B51C4_9 = class;
TW005B51C4_10 = class;
TV005B51C4 = class(TObject)
  F4: TW005B51C4_3;
  F8: TW005B51C4_2;
  FC: TW005B51C4_4;
  F10: TW005B51C4_10;
  F14: TW005B51C4_5;
  F18: TW005B51C4_6;
  Pad0: array[0..3] of Byte;
  F20: TW005B51C4_7;
  F24: TW005B51C4_8;
  Pad1: array[0..75] of Byte;
  F74: TW005B51C4_9;
  Pad2: array[0..75] of Byte;
  FC4: TW005B51C4_1;
  procedure dep_005B5190;
  procedure dep_005B58A4(P0: Integer);
  procedure dep_005BAB3C;
  destructor Destroy; override;
end;
TW005B51C4_1 = class(TObject)

end;
TW005B51C4_2 = class(TObject)

end;
TW005B51C4_3 = class(TObject)

end;
TW005B51C4_4 = class(TObject)

end;
TW005B51C4_5 = class(TObject)
  procedure dep_0089E1B4;
end;
TW005B51C4_6 = class(TObject)

end;
TW005B51C4_7 = class(TObject)

end;
TW005B51C4_8 = class(TObject)

end;
TW005B51C4_9 = class(TObject)

end;
TW005B51C4_10 = class(TObject)

end;
implementation
procedure TV005B51C4.dep_005B5190;
begin end;
procedure TV005B51C4.dep_005B58A4(P0: Integer);
begin end;
procedure TV005B51C4.dep_005BAB3C;
begin end;
procedure TW005B51C4_5.dep_0089E1B4;
begin end;
destructor TV005B51C4.Destroy;
begin
  dep_005B5190;
  FC4.Free;
  dep_005B58A4(0);
  dep_005BAB3C;
  F8.Free;
  F4.Free;
  FC.Free;
  F14.dep_0089E1B4;
  F18.Free;
  F20.Free;
  F24.Free;
  F74.Free;
  F10.Free;
  inherited Destroy;
end;
end.

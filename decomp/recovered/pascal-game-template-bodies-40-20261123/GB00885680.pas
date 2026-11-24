unit GB00885680;
interface
type
TV00885680 = class;
TW00885680_1 = class;
TW00885680_2 = class;
TW00885680_3 = class;
TW00885680_4 = class;
TW00885680_5 = class;
TW00885680_6 = class;
TP00885680 = class(TObject) destructor Destroy; override; end;
TV00885680 = class(TP00885680)
  Pad0: array[0..43] of Byte;
  F30: TW00885680_4;
  F34: TW00885680_1;
  F38: TW00885680_5;
  F3C: TW00885680_6;
  Pad1: array[0..39] of Byte;
  F68: TW00885680_2;
  F6C: TW00885680_3;
  procedure dep_00885844(P0: Integer);
  procedure dep_0088550C(P0: Integer);
  procedure dep_008857F8;
  procedure dep_00890768;
  destructor Destroy; override;
end;
TW00885680_1 = class(TObject)
  procedure dep_00402EAC;
end;
TW00885680_2 = class(TObject)

end;
TW00885680_3 = class(TObject)

end;
TW00885680_4 = class(TObject)

end;
TW00885680_5 = class(TObject)

end;
TW00885680_6 = class(TObject)

end;
implementation
procedure TV00885680.dep_00885844(P0: Integer);
begin end;
procedure TV00885680.dep_0088550C(P0: Integer);
begin end;
procedure TV00885680.dep_008857F8;
begin end;
procedure TV00885680.dep_00890768;
begin end;
procedure TW00885680_1.dep_00402EAC;
begin end;
destructor TP00885680.Destroy;
begin end;
destructor TV00885680.Destroy;
begin
  dep_00885844(0);
  dep_0088550C(0);
  dep_008857F8;
  dep_00890768;
  F34.dep_00402EAC;
  F68.Free;
  F6C.Free;
  F30.Free;
  F38.Free;
  F3C.Free;
  inherited Destroy;
end;
end.

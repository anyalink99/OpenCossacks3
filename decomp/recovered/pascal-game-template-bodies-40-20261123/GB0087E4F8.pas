unit GB0087E4F8;
interface
type
TV0087E4F8 = class;
TW0087E4F8_1 = class;
TW0087E4F8_2 = class;
TP0087E4F8 = class(TObject) destructor Destroy; override; end;
TV0087E4F8 = class(TP0087E4F8)
  Pad0: array[0..43] of Byte;
  F30: TW0087E4F8_2;
  F34: TW0087E4F8_1;
  procedure dep_0087E678(P0: Integer);
  procedure dep_0087E460(P0: Integer);
  procedure dep_0087E644;
  procedure dep_00890768;
  destructor Destroy; override;
end;
TW0087E4F8_1 = class(TObject)
  procedure dep_00402EAC;
end;
TW0087E4F8_2 = class(TObject)

end;
implementation
procedure TV0087E4F8.dep_0087E678(P0: Integer);
begin end;
procedure TV0087E4F8.dep_0087E460(P0: Integer);
begin end;
procedure TV0087E4F8.dep_0087E644;
begin end;
procedure TV0087E4F8.dep_00890768;
begin end;
procedure TW0087E4F8_1.dep_00402EAC;
begin end;
destructor TP0087E4F8.Destroy;
begin end;
destructor TV0087E4F8.Destroy;
begin
  dep_0087E678(0);
  dep_0087E460(0);
  dep_0087E644;
  dep_00890768;
  F34.dep_00402EAC;
  F30.Free;
  inherited Destroy;
end;
end.

library MapProbe;
uses C3MapIO, C3MapNative, C3MapTags;
procedure KeepMethods(Obj: TXMapIOView);
begin
  Obj.SaveMapFile('map');
  Obj.LoadMapFile('map', '', False);
  Obj.WriteReplayContainer(nil, 'map');
  Obj.SaveMapState(nil, 0);
end;
exports KeepMethods, RecordCustomBeginTagObject;
begin
end.

unit GB0052F3DC;
interface
type
TV0052F3DC = class;
TW0052F3DC_1 = class;
TV0052F3DC = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0052F3DC_1;
  destructor Destroy; override;
end;
TW0052F3DC_1 = class(TObject)
  procedure dep_0089E1B4;
end;
implementation
procedure TW0052F3DC_1.dep_0089E1B4;
begin end;
destructor TV0052F3DC.Destroy;
begin
  F8.dep_0089E1B4;
  inherited Destroy;
end;
end.

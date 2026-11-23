unit GB0087A3DC;
interface
type
TV0087A3DC = class;
TV0087A3DC = class(TObject) Pad0: array[0..227] of Byte; FE8: AnsiString; FEC: Integer; procedure sub_0087A3DC(const A: AnsiString); end;
implementation
procedure TV0087A3DC.sub_0087A3DC(const A: AnsiString);
begin FE8 := A; FEC := 0; end;
end.

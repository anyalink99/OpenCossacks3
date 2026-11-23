unit GB0076CB84;
interface
type
TV0076CB84 = class;
TW0076CB84 = class;
TV0076CB84 = class(TObject) Pad0: array[0..699] of Byte; FO: TW0076CB84; Pad1: array[0..111] of Byte; FS: AnsiString; procedure dep_0076C95C; procedure sub_0076CB84; end;
TW0076CB84 = class(TObject)  procedure dep_00863A38(const S: AnsiString); end;
implementation
procedure TV0076CB84.dep_0076C95C;
begin end;
procedure TW0076CB84.dep_00863A38(const S: AnsiString);
begin end;
procedure TV0076CB84.sub_0076CB84;
begin if (FS <> '') and (FO <> nil) then begin FO.dep_00863A38(FS); dep_0076C95C; end; end;
end.

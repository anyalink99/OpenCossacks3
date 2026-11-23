unit GB0076CBB4;
interface
type
TV0076CBB4 = class;
TW0076CBB4 = class;
TV0076CBB4 = class(TObject) Pad0: array[0..699] of Byte; FO: TW0076CBB4; Pad1: array[0..115] of Byte; FS: AnsiString; procedure dep_0076C95C; procedure sub_0076CBB4; end;
TW0076CBB4 = class(TObject)  procedure dep_00863A38(const S: AnsiString); end;
implementation
procedure TV0076CBB4.dep_0076C95C;
begin end;
procedure TW0076CBB4.dep_00863A38(const S: AnsiString);
begin end;
procedure TV0076CBB4.sub_0076CBB4;
begin if (FS <> '') and (FO <> nil) then begin FO.dep_00863A38(FS); dep_0076C95C; end; end;
end.

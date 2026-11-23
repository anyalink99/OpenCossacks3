unit GB0076FF2C;
interface
type
TV0076FF2C = class;
TW0076FF2C = class;
TV0076FF2C = class(TObject) Pad0: array[0..699] of Byte; FO: TW0076FF2C; Pad1: array[0..71] of Byte; FS: AnsiString; procedure dep_0076C95C; procedure sub_0076FF2C; end;
TW0076FF2C = class(TObject)  procedure dep_00863A38(const S: AnsiString); end;
implementation
procedure TV0076FF2C.dep_0076C95C;
begin end;
procedure TW0076FF2C.dep_00863A38(const S: AnsiString);
begin end;
procedure TV0076FF2C.sub_0076FF2C;
begin if (FS <> '') and (FO <> nil) then begin FO.dep_00863A38(FS); dep_0076C95C; end; end;
end.

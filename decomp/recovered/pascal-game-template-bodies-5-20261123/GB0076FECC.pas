unit GB0076FECC;
interface
type
TV0076FECC = class;
TW0076FECC = class;
TV0076FECC = class(TObject) Pad0: array[0..699] of Byte; FO: TW0076FECC; Pad1: array[0..59] of Byte; FS: AnsiString; procedure dep_0076C95C; procedure sub_0076FECC; end;
TW0076FECC = class(TObject)  procedure dep_00863A38(const S: AnsiString); end;
implementation
procedure TV0076FECC.dep_0076C95C;
begin end;
procedure TW0076FECC.dep_00863A38(const S: AnsiString);
begin end;
procedure TV0076FECC.sub_0076FECC;
begin if (FS <> '') and (FO <> nil) then begin FO.dep_00863A38(FS); dep_0076C95C; end; end;
end.

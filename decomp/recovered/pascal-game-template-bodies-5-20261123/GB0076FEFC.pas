unit GB0076FEFC;
interface
type
TV0076FEFC = class;
TW0076FEFC = class;
TV0076FEFC = class(TObject) Pad0: array[0..699] of Byte; FO: TW0076FEFC; Pad1: array[0..67] of Byte; FS: AnsiString; procedure dep_0076C95C; procedure sub_0076FEFC; end;
TW0076FEFC = class(TObject)  procedure dep_00863A38(const S: AnsiString); end;
implementation
procedure TV0076FEFC.dep_0076C95C;
begin end;
procedure TW0076FEFC.dep_00863A38(const S: AnsiString);
begin end;
procedure TV0076FEFC.sub_0076FEFC;
begin if (FS <> '') and (FO <> nil) then begin FO.dep_00863A38(FS); dep_0076C95C; end; end;
end.

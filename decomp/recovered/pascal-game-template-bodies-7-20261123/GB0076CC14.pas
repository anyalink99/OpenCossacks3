unit GB0076CC14;
interface
type
TV0076CC14 = class;
TW0076CC14 = class;
TV0076CC14 = class(TObject) Pad0: array[0..699] of Byte; FO: TW0076CC14; Pad1: array[0..123] of Byte; FS: AnsiString; procedure dep_0076C95C; procedure sub_0076CC14; end;
TW0076CC14 = class(TObject)  procedure dep_00863A38(const S: AnsiString); end;
implementation
procedure TV0076CC14.dep_0076C95C;
begin end;
procedure TW0076CC14.dep_00863A38(const S: AnsiString);
begin end;
procedure TV0076CC14.sub_0076CC14;
begin if (FS <> '') and (FO <> nil) then begin FO.dep_00863A38(FS); dep_0076C95C; end; end;
end.

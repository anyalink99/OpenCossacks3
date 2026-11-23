unit GB00770190;
interface
type
TV00770190 = class;
TW00770190 = class;
TV00770190 = class(TObject) Pad0: array[0..699] of Byte; FO: TW00770190; Pad1: array[0..79] of Byte; FS: AnsiString; procedure dep_0076C95C; procedure sub_00770190; end;
TW00770190 = class(TObject)  procedure dep_00863A38(const S: AnsiString); end;
implementation
procedure TV00770190.dep_0076C95C;
begin end;
procedure TW00770190.dep_00863A38(const S: AnsiString);
begin end;
procedure TV00770190.sub_00770190;
begin if (FS <> '') and (FO <> nil) then begin FO.dep_00863A38(FS); dep_0076C95C; end; end;
end.

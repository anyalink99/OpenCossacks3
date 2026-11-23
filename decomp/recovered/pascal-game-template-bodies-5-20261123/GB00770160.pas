unit GB00770160;
interface
type
TV00770160 = class;
TW00770160 = class;
TV00770160 = class(TObject) Pad0: array[0..699] of Byte; FO: TW00770160; Pad1: array[0..75] of Byte; FS: AnsiString; procedure dep_0076C95C; procedure sub_00770160; end;
TW00770160 = class(TObject)  procedure dep_00863A38(const S: AnsiString); end;
implementation
procedure TV00770160.dep_0076C95C;
begin end;
procedure TW00770160.dep_00863A38(const S: AnsiString);
begin end;
procedure TV00770160.sub_00770160;
begin if (FS <> '') and (FO <> nil) then begin FO.dep_00863A38(FS); dep_0076C95C; end; end;
end.

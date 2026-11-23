unit GB0076CAC4;
interface
type
TV0076CAC4 = class;
TW0076CAC4 = class;
TV0076CAC4 = class(TObject) Pad0: array[0..699] of Byte; FO: TW0076CAC4; Pad1: array[0..3] of Byte; FS: AnsiString; procedure dep_0076C95C; procedure sub_0076CAC4; end;
TW0076CAC4 = class(TObject)  procedure dep_00863A38(const S: AnsiString); end;
implementation
procedure TV0076CAC4.dep_0076C95C;
begin end;
procedure TW0076CAC4.dep_00863A38(const S: AnsiString);
begin end;
procedure TV0076CAC4.sub_0076CAC4;
begin if (FS <> '') and (FO <> nil) then begin FO.dep_00863A38(FS); dep_0076C95C; end; end;
end.

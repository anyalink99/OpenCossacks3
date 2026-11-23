unit GB007700A0;
interface
type
TV007700A0 = class;
TW007700A0 = class;
TV007700A0 = class(TObject) Pad0: array[0..699] of Byte; FO: TW007700A0; Pad1: array[0..91] of Byte; FS: AnsiString; procedure dep_0076C95C; procedure sub_007700A0; end;
TW007700A0 = class(TObject)  procedure dep_00863A38(const S: AnsiString); end;
implementation
procedure TV007700A0.dep_0076C95C;
begin end;
procedure TW007700A0.dep_00863A38(const S: AnsiString);
begin end;
procedure TV007700A0.sub_007700A0;
begin if (FS <> '') and (FO <> nil) then begin FO.dep_00863A38(FS); dep_0076C95C; end; end;
end.

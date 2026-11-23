unit GB007701C0;
interface
type
TV007701C0 = class;
TW007701C0 = class;
TV007701C0 = class(TObject) Pad0: array[0..699] of Byte; FO: TW007701C0; Pad1: array[0..95] of Byte; FS: AnsiString; procedure dep_0076C95C; procedure sub_007701C0; end;
TW007701C0 = class(TObject)  procedure dep_00863A38(const S: AnsiString); end;
implementation
procedure TV007701C0.dep_0076C95C;
begin end;
procedure TW007701C0.dep_00863A38(const S: AnsiString);
begin end;
procedure TV007701C0.sub_007701C0;
begin if (FS <> '') and (FO <> nil) then begin FO.dep_00863A38(FS); dep_0076C95C; end; end;
end.

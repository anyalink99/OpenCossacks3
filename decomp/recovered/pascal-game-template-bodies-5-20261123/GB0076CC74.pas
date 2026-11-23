unit GB0076CC74;
interface
type
TV0076CC74 = class;
TW0076CC74 = class;
TV0076CC74 = class(TObject) Pad0: array[0..699] of Byte; FO: TW0076CC74; Pad1: array[0..15] of Byte; FS: AnsiString; procedure dep_0076C95C; procedure sub_0076CC74; end;
TW0076CC74 = class(TObject)  procedure dep_00863A38(const S: AnsiString); end;
implementation
procedure TV0076CC74.dep_0076C95C;
begin end;
procedure TW0076CC74.dep_00863A38(const S: AnsiString);
begin end;
procedure TV0076CC74.sub_0076CC74;
begin if (FS <> '') and (FO <> nil) then begin FO.dep_00863A38(FS); dep_0076C95C; end; end;
end.

unit GB0076D02C;
interface
type
TV0076D02C = class;
TW0076D02C = class;
TV0076D02C = class(TObject) Pad0: array[0..699] of Byte; FO: TW0076D02C; Pad1: array[0..35] of Byte; FS: AnsiString; procedure dep_0076C95C; procedure sub_0076D02C; end;
TW0076D02C = class(TObject)  procedure dep_00863A38(const S: AnsiString); end;
implementation
procedure TV0076D02C.dep_0076C95C;
begin end;
procedure TW0076D02C.dep_00863A38(const S: AnsiString);
begin end;
procedure TV0076D02C.sub_0076D02C;
begin if (FS <> '') and (FO <> nil) then begin FO.dep_00863A38(FS); dep_0076C95C; end; end;
end.

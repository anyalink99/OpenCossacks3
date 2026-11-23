unit GB0076D08C;
interface
type
TV0076D08C = class;
TW0076D08C = class;
TV0076D08C = class(TObject) Pad0: array[0..699] of Byte; FO: TW0076D08C; Pad1: array[0..43] of Byte; FS: AnsiString; procedure dep_0076C95C; procedure sub_0076D08C; end;
TW0076D08C = class(TObject)  procedure dep_00863A38(const S: AnsiString); end;
implementation
procedure TV0076D08C.dep_0076C95C;
begin end;
procedure TW0076D08C.dep_00863A38(const S: AnsiString);
begin end;
procedure TV0076D08C.sub_0076D08C;
begin if (FS <> '') and (FO <> nil) then begin FO.dep_00863A38(FS); dep_0076C95C; end; end;
end.

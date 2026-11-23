unit GB0076D05C;
interface
type
TV0076D05C = class;
TW0076D05C = class;
TV0076D05C = class(TObject) Pad0: array[0..699] of Byte; FO: TW0076D05C; Pad1: array[0..39] of Byte; FS: AnsiString; procedure dep_0076C95C; procedure sub_0076D05C; end;
TW0076D05C = class(TObject)  procedure dep_00863A38(const S: AnsiString); end;
implementation
procedure TV0076D05C.dep_0076C95C;
begin end;
procedure TW0076D05C.dep_00863A38(const S: AnsiString);
begin end;
procedure TV0076D05C.sub_0076D05C;
begin if (FS <> '') and (FO <> nil) then begin FO.dep_00863A38(FS); dep_0076C95C; end; end;
end.

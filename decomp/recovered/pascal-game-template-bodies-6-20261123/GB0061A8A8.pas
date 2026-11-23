unit GB0061A8A8;
interface
type
TV0061A8A8 = class;
TW0061A8A8 = class;
TV0061A8A8 = class(TObject) Pad0: array[0..107] of Byte; FS: AnsiString; function dep_004CC5C8: TW0061A8A8; procedure sub_0061A8A8; end;
TW0061A8A8 = class(TObject)  procedure dep_007CA310(const S: AnsiString); end;
implementation
function TV0061A8A8.dep_004CC5C8: TW0061A8A8;
begin Result := nil; end;
procedure TW0061A8A8.dep_007CA310(const S: AnsiString);
begin end;
procedure TV0061A8A8.sub_0061A8A8;
begin if (FS <> '') and (dep_004CC5C8 <> nil) then dep_004CC5C8.dep_007CA310(FS); end;
end.

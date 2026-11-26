unit GB004C3EF8;
interface
type
TX = class(TObject)
  procedure sub_004C3EF8(P: Pointer);
end;
procedure dep_008CE250(A: Integer; const S: AnsiString);
implementation
procedure dep_008CE250(A: Integer; const S: AnsiString); begin end;
procedure TX.sub_004C3EF8(P: Pointer);
begin
  dep_008CE250(0, 'Export for ' + ClassName + ' not available.');
end;
end.

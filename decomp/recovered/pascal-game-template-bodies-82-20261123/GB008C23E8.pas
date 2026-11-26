unit GB008C23E8;
interface
type
TX = class(TObject)
  procedure dep_008C2178(B: Pointer; const S: AnsiString);
  procedure sub_008C23E8(B: Pointer; C: Boolean);
end;
function dep_0040CBFC(B: Boolean; U: Boolean): AnsiString;
implementation
function dep_0040CBFC(B: Boolean; U: Boolean): AnsiString; begin end;
procedure TX.dep_008C2178(B: Pointer; const S: AnsiString); begin end;
procedure TX.sub_008C23E8(B: Pointer; C: Boolean);
begin
  C := C; C := C; B := B;
  dep_008C2178(B, dep_0040CBFC(C, True));
end;
end.

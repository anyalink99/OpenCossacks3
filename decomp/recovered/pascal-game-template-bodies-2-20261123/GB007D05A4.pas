unit GB007D05A4;
interface
type
TV007D05A4 = class;
TV007D05A4 = class(TObject) Pad0: array[0..295] of Byte; FS: AnsiString; Pad1: array[0..7] of Byte; FG: Integer; procedure sub_007D05A4(const S: AnsiString); end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean;
begin Result := False; end;
procedure TV007D05A4.sub_007D05A4(const S: AnsiString);
begin if not dep_0040BE30(S, FS) then begin FS := S; FG := -1; end; end;
end.

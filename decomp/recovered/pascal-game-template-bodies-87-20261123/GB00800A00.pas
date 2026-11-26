unit GB00800A00;
interface
type
TY = class(TObject)
  Pad0: array[0..$B4-5] of Byte;
  FB4: Byte;
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TY;
  procedure sub_00800A00(const S: AnsiString; var R: AnsiString);
end;
var dep_008FA624: array[Byte] of AnsiString;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_00800A00(const S: AnsiString; var R: AnsiString);
begin
  if dep_0040BE30(S, 'BlendingMode') then R := dep_008FA624[F14.FB4] else R := '';
end;
end.

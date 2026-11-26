unit GB0053E0A4;
interface
var dep_008FBEE4: ^WideString;
function dep_0043A13C(A, B: Integer): Integer;
procedure dep_0053E3B8(Src, Dst: PWideChar; Len: Integer);
procedure sub_0053E0A4(const W: WideString; Start, Count: Integer; var R: WideString);
implementation
function dep_0043A13C(A, B: Integer): Integer; begin Result := 0; end;
procedure dep_0053E3B8(Src, Dst: PWideChar; Len: Integer); begin end;
procedure sub_0053E0A4(const W: WideString; Start, Count: Integer; var R: WideString);
begin
  if Start <= Length(W) then
  begin
    SetLength(R, dep_0043A13C(Length(W) - Start + 1, Count));
    dep_0053E3B8(PWideChar(Integer(PWideChar(W)) + Start * 2 - 2), PWideChar(R), Length(R));
  end
  else
    R := dep_008FBEE4^;
end;
end.

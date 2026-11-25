unit GB008C99A4;
interface
type
TEd = class(TObject)
  function dep_008AC898: AnsiString;
  function dep_008B8460: Integer;
  procedure dep_008B85B8(I: Integer);
  procedure dep_008BC6E4(I: Integer);
end;
TV = class(TObject)
  Pad0: array[0..$348-5] of Byte;
  F348: TEd;
  procedure sub_008C99A4(Sel: Boolean; var Res: AnsiString);
end;
implementation
function TEd.dep_008AC898: AnsiString; begin Result := ''; end;
function TEd.dep_008B8460: Integer; begin Result := 0; end;
procedure TEd.dep_008B85B8(I: Integer); begin end;
procedure TEd.dep_008BC6E4(I: Integer); begin end;
procedure TV.sub_008C99A4(Sel: Boolean; var Res: AnsiString);
var A, B: Integer; C: Char; Found: Boolean; I, Len: Integer;
begin
  Res := '';
  if Length(F348.dep_008AC898) > F348.dep_008B8460 then begin
    A := -1;
    B := -1;
    Found := False;
    for I := F348.dep_008B8460 downto 1 do begin
      case F348.dep_008AC898[I] of
        ' '..'"', '%'..'/', ':'..'?', '['..'^', '{', '}': Found := True;
      end;
      C := F348.dep_008AC898[I];
      if C < ' ' then Found := True;
      if Found then begin A := I + 1; Break; end;
    end;
    Found := False;
    if F348.dep_008B8460 > 0 then
      for I := F348.dep_008B8460 to Length(F348.dep_008AC898) do begin
        case F348.dep_008AC898[I] of
          ' '..'"', '%'..'/', ':'..'?', '['..'^', '{', '}': Found := True;
        end;
        C := F348.dep_008AC898[I];
      if C < ' ' then Found := True;
        if Found then begin B := I - 1; Break; end;
      end;
    if (A >= 0) and (B >= 0) then begin
      Res := Copy(F348.dep_008AC898, A, B - A + 1);
      if (Length(Res) > 0) and Sel then begin
        F348.dep_008B85B8(A - 1);
        F348.dep_008BC6E4(B - A + 1);
      end;
    end;
  end;
end;

end.

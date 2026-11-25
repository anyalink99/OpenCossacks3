unit GB008C5D3C;
interface
type
TEd = class(TObject)
  function dep_008AC898: AnsiString;
  function dep_008B8460: Integer;
  procedure dep_008B85B8(I: Integer);
  procedure dep_008BC6E4(I: Integer);
end;
TH = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TEd;
end;
TV = class(TObject)
  function dep_008C70D8: TH;
  procedure sub_008C5D3C(Sel: Boolean; var Res: AnsiString);
end;
implementation
function TV.dep_008C70D8: TH; begin Result := nil; end;
function TEd.dep_008AC898: AnsiString; begin Result := ''; end;
function TEd.dep_008B8460: Integer; begin Result := 0; end;
procedure TEd.dep_008B85B8(I: Integer); begin end;
procedure TEd.dep_008BC6E4(I: Integer); begin end;
procedure TV.sub_008C5D3C(Sel: Boolean; var Res: AnsiString);
var A, B: Integer; C: Char; Found: Boolean; I, Len: Integer;
begin
  Res := '';
  if Length(dep_008C70D8.F8.dep_008AC898) > dep_008C70D8.F8.dep_008B8460 then begin
    A := -1;
    B := -1;
    Found := False;
    for I := dep_008C70D8.F8.dep_008B8460 downto 1 do begin
      case dep_008C70D8.F8.dep_008AC898[I] of
        ' '..'"', '%'..'/', ':'..'?', '['..'^', '{', '}': Found := True;
      end;
      C := dep_008C70D8.F8.dep_008AC898[I];
      if C < ' ' then Found := True;
      if Found then begin A := I + 1; Break; end;
    end;
    Found := False;
    if dep_008C70D8.F8.dep_008B8460 > 0 then
      for I := dep_008C70D8.F8.dep_008B8460 to Length(dep_008C70D8.F8.dep_008AC898) do begin
        case dep_008C70D8.F8.dep_008AC898[I] of
          ' '..'"', '%'..'/', ':'..'?', '['..'^', '{', '}': Found := True;
        end;
        C := dep_008C70D8.F8.dep_008AC898[I];
      if C < ' ' then Found := True;
        if Found then begin B := I - 1; Break; end;
      end;
    if (A >= 0) and (B >= 0) then begin
      Res := Copy(dep_008C70D8.F8.dep_008AC898, A, B - A + 1);
      if (Length(Res) > 0) and Sel then begin
        dep_008C70D8.F8.dep_008B85B8(A - 1);
        dep_008C70D8.F8.dep_008BC6E4(B - A + 1);
      end;
    end;
  end;
end;

end.

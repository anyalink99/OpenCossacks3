unit GB00544BE8;
{$G+}
interface
uses GC00544BE8;
procedure sub_00544BE8(S: AnsiString; PSrc, POp: Integer; const Prev: AnsiString);
procedure dep_00544B68(Cond: Boolean; const Msg: AnsiString);
function dep_0040C9B4(const S: AnsiString; Def: Integer): Integer;
procedure dep_004AFE34(Target, PName: Integer; Param: Single); stdcall;
procedure dep_004B0304;
implementation
procedure dep_00544B68(Cond: Boolean; const Msg: AnsiString); begin end;
function dep_0040C9B4(const S: AnsiString; Def: Integer): Integer; begin Result := 0; end;
procedure dep_004AFE34(Target, PName: Integer; Param: Single); stdcall; begin end;
procedure dep_004B0304; begin end;
procedure sub_00544BE8(S: AnsiString; PSrc, POp: Integer; const Prev: AnsiString);
var Orig, Md: AnsiString; I, Src, Op, N: Integer;
begin
  Orig := S;
  I := Pos('.', S);
  if I > 0 then begin
    Md := Copy(S, I + 1, MaxInt);
    S := Copy(S, 1, I - 1);
  end else
    Md := 'rgb';
  if Md = 'rgb' then begin
    if Copy(S, 1, 1) = '~' then begin
      Op := $301;
      S := Copy(S, 2, MaxInt);
    end else if Copy(S, 1, 2) = '1-' then begin
      Op := $301;
      S := Copy(S, 3, MaxInt);
    end else
      Op := $300;
  end else if Copy(Md, 1, 1) = 'a' then begin
    if Copy(S, 1, 1) = '~' then begin
      Op := $303;
      S := Copy(S, 2, MaxInt);
    end else if Copy(S, 1, 2) = '1-' then begin
      Op := $303;
      S := Copy(S, 3, MaxInt);
    end else
      Op := $302;
  end else
    Op := 0;
  Src := 0;
  if (S = 'tex') or (S = Prev) then
    Src := $1702
  else if ((S = 'tex0') and (Prev = 'tex1')) or ((S = 'tex1') and (Prev = 'tex2'))
    or ((S = 'tex2') and (Prev = 'tex3')) then
    Src := $8578
  else if (S = 'col') or (S = 'col0') or (S = 'primarycolor') then
    Src := $8577
  else if (S = 'envcol') or (S = 'constcol') or (S = 'constantcolor') then
    Src := $8576
  else if Copy(S, 1, 3) = 'tex' then begin
    dep_00544B68(dep_00901B55 or dep_00901BCE, 'Requires GL_ARB_texture_env_crossbar or NV_texture_env_combine4');
    N := dep_0040C9B4(Copy(S, 4, MaxInt), -1);
    case N of
      0..7: Src := N + $84C0;
    end;
  end;
  dep_00544B68((Op > 0) and (Src > 0), 'invalid argument : "' + Orig + '"');
  dep_004AFE34($2300, PSrc, Src);
  dep_004AFE34($2300, POp, Op);
  dep_004B0304;
end;
end.

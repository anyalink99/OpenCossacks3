unit GameUnit154;
{$I oc3.inc}

{ Texture combiner setup from a small script ("Tex0:=Tex1*Tex0;"), native segment 154 (exception class
  ETextureCombinerError, declared in port/decl OSWTextureCombiners). Translated from this repository's decomp/
  recovery and checked against the disassembly of the game binary. }

interface

uses
  Classes, SysUtils, OSWTextureCombiners;

type
  ETextureCombinerError = OSWTextureCombiners.ETextureCombinerError;

procedure Sub_00544B68(Condition: Boolean; const Msg: AnsiString);       { assert or raise }
procedure Sub_00544B84(const S: AnsiString; var R: AnsiString);          { remove spaces }
procedure Sub_00544BE8(S: AnsiString; PSrc, POp: Integer; const Prev: AnsiString);   { one combiner argument }
procedure Sub_00545148(const Command: AnsiString);                        { one combiner command }
procedure Sub_00545880(const S: AnsiString);                              { set up the texture combiners }

implementation

uses
  D7StrFloat,
  OSWOpenGL;

{ 0x544B68 }
procedure Sub_00544B68(Condition: Boolean; const Msg: AnsiString);
begin
  if Condition then Exit;
  raise ETextureCombinerError.Create(Msg);
end;

{ 0x544B84 }
procedure Sub_00544B84(const S: AnsiString; var R: AnsiString);
var
  L, I, J: Integer;
  C: AnsiChar;
begin
  L := Length(S);
  SetLength(R, L);
  J := 1;
  for I := 1 to L do
  begin
    C := S[I];
    if C <> ' ' then
    begin
      R[J] := C;
      Inc(J);
    end;
  end;
  SetLength(R, J - 1);
end;

{ 0x544BE8 }
procedure Sub_00544BE8(S: AnsiString; PSrc, POp: Integer; const Prev: AnsiString);
var
  Orig, Md, Msg: AnsiString;
  I, Src, Op, N: Integer;
begin
  Orig := S;
  I := Pos('.', S);
  if I > 0 then
  begin
    Md := Copy(S, I + 1, MaxInt);
    S := Copy(S, 1, I - 1);
  end
  else
    Md := 'rgb';
  if Md = 'rgb' then
  begin
    if Copy(S, 1, 1) = '~' then
    begin
      Op := $301;
      S := Copy(S, 2, MaxInt);
    end
    else if Copy(S, 1, 2) = '1-' then
    begin
      Op := $301;
      S := Copy(S, 3, MaxInt);
    end
    else
      Op := $300;
  end
  else if Copy(Md, 1, 1) = 'a' then
  begin
    if Copy(S, 1, 1) = '~' then
    begin
      Op := $303;
      S := Copy(S, 2, MaxInt);
    end
    else if Copy(S, 1, 2) = '1-' then
    begin
      Op := $303;
      S := Copy(S, 3, MaxInt);
    end
    else
      Op := $302;
  end
  else
    Op := 0;
  Src := 0;
  if (S = 'tex') or (S = Prev) then
    Src := $1702                      { GL_TEXTURE }
  else if ((S = 'tex0') and (Prev = 'tex1')) or ((S = 'tex1') and (Prev = 'tex2')) or
    ((S = 'tex2') and (Prev = 'tex3')) then
    Src := $8578                      { GL_PREVIOUS }
  else if (S = 'col') or (S = 'col0') or (S = 'primarycolor') then
    Src := $8577                      { GL_PRIMARY_COLOR }
  else if (S = 'envcol') or (S = 'constcol') or (S = 'constantcolor') then
    Src := $8576                      { GL_CONSTANT }
  else if Copy(S, 1, 3) = 'tex' then
  begin
    Sub_00544B68(GL_ARB_texture_env_crossbar or GL_NV_texture_env_combine4,
      'Requires GL_ARB_texture_env_crossbar or NV_texture_env_combine4');
    N := D7StrToIntDef(Copy(S, 4, MaxInt), -1);
    if (N >= 0) and (N < 8) then
      Src := N + $84C0;
  end;
  Msg := 'invalid argument : "' + Orig + '"';
  Sub_00544B68((Op > 0) and (Src > 0), Msg);
  glTexEnvf($2300, PSrc, Src);
  glTexEnvf($2300, POp, Op);
  Sub_004B0304;
end;

{ 0x545148 }
procedure Sub_00545148(const Command: AnsiString);
var
  Cmd, Dest, A0, A1, A2, Fn, T: AnsiString;
  CT, Mode, SrcB, OpB, I: Integer;
  SL: TStringList;
begin
  Sub_00544B84(Trim(Command), T);
  Cmd := LowerCase(T);
  if (Copy(Cmd, 1, 2) <> '//') and (Cmd <> '') then
  begin
    if Cmd[Length(Cmd)] = ';' then
    begin
      Cmd := Trim(Copy(Cmd, 1, Length(Cmd) - 1));
      if Cmd = '' then Exit;
    end;
    I := Pos(':=', Cmd);
    Dest := Copy(Cmd, 1, I - 1);
    Cmd := Copy(Cmd, I + 2, MaxInt);
    I := Pos('.', Dest);
    CT := $8571;      { GL_COMBINE_RGB }
    SrcB := $8580;    { GL_SOURCE0_RGB }
    OpB := $8590;     { GL_OPERAND0_RGB }
    if I > 0 then
    begin
      if Copy(Dest, I + 1, 1) = 'a' then
      begin
        CT := $8572;
        SrcB := $8588;
        OpB := $8598;
      end;
      Dest := Copy(Dest, 1, I - 1);
    end;
    if Copy(Dest, 1, 3) = 'tex' then
    begin
      I := D7StrToIntDef(Copy(Dest, 4, MaxInt), -1);
      Sub_00544B68(I >= 0, 'Invalid destination texture unit "' + Dest + '"');
      glActiveTextureARB(I + $84C0);
    end
    else
      Sub_00544B68(False, 'Invalid destination "' + Dest + '"');
    glTexEnvi($2300, $2200, $8570);   { GL_TEXTURE_ENV_MODE := GL_COMBINE }
    Sub_004B0304;
    Mode := 0;
    A0 := '';
    A1 := '';
    A2 := '';
    I := Pos('+', Cmd);
    if I > 0 then
    begin
      if Copy(Cmd, Length(Cmd) - 3, 4) = '-0.5' then
      begin
        Mode := $8574;
        SetLength(Cmd, Length(Cmd) - 4);
      end
      else
        Mode := $104;
      A0 := Copy(Cmd, 1, I - 1);
      A1 := Copy(Cmd, I + 1, MaxInt);
    end;
    I := Pos('*', Cmd);
    if I > 0 then
    begin
      Mode := $2100;
      A0 := Copy(Cmd, 1, I - 1);
      A1 := Copy(Cmd, I + 1, MaxInt);
      Cmd := '';
    end;
    I := Pos('(', Cmd);
    if I > 0 then
    begin
      SL := TStringList.Create;
      try
        Fn := Copy(Cmd, 1, I - 1);
        I := Pos('(', Cmd);
        Cmd := Copy(Cmd, I + 1, MaxInt);
        I := Pos(')', Cmd);
        SL.CommaText := Copy(Cmd, 1, I - 1);
        if Fn = 'interpolate' then
        begin
          Sub_00544B68(SL.Count = 3, 'Invalid parameter count');
          Mode := $8575;
          A0 := SL[0];
          A1 := SL[1];
          A2 := SL[2];
        end
        else if Fn = 'dot3' then
        begin
          Sub_00544B68(SL.Count = 2, 'Invalid parameter count');
          Sub_00544B68(GL_ARB_texture_env_dot3, 'Requires GL_ARB_texture_env_dot3');
          Mode := $86AE;
          A0 := SL[0];
          A1 := SL[1];
        end
        else
          Sub_00544B68(False, 'Invalid function "' + Fn + '"');
      finally
        SL.Free;
      end;
      Cmd := '';
    end;
    I := Pos('-', Cmd);
    if I > 0 then
    begin
      Mode := $84E7;
      A0 := Copy(Cmd, 1, I - 1);
      A1 := Copy(Cmd, I + 1, MaxInt);
      Cmd := '';
    end;
    if Mode = 0 then
    begin
      Mode := $1E01;
      A0 := Cmd;
    end;
    glTexEnvi($2300, CT, Mode);
    Sub_004B0304;
    if A0 <> '' then Sub_00544BE8(A0, SrcB, OpB, Dest);
    if A1 <> '' then Sub_00544BE8(A1, SrcB + 1, OpB + 1, Dest);
    if A2 <> '' then Sub_00544BE8(A2, SrcB + 2, OpB + 2, Dest);
    glActiveTextureARB($84C0);
  end;
end;

{ 0x545880 }
procedure Sub_00545880(const S: AnsiString);
var
  L: TStringList;
  I: Integer;
begin
  if GL_ARB_texture_env_combine and GL_ARB_multitexture then
  begin
    L := TStringList.Create;
    try
      L.Text := S;
      for I := 0 to L.Count - 1 do
        Sub_00545148(L[I]);
    finally
      L.Free;
    end;
  end;
end;

end.

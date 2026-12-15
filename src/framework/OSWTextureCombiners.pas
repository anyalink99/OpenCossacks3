unit OSWTextureCombiners;

interface

uses SysUtils;

type
  ETextureCombinerError = class(Exception) // @size $0C
  end;

procedure TCAssertCheck(const b : Boolean; const errMsg : AnsiString); // @addr $544B68
function RemoveSpaces(const str : AnsiString) : AnsiString; // @addr $544B84
procedure ProcessTextureCombinerArgument(arg : AnsiString; sourceEnum, operandEnum : Integer;
                                         const dest : AnsiString); // @addr $544BE8
procedure ProcessTextureCombinerLine(const tcLine : AnsiString); // @addr $545148
procedure SetupTextureCombiners(const Source: AnsiString); // @addr $545880

implementation

// @unit-initialization $545978
// @unit-finalization $545948

uses Classes, OSWOpenGL, OSWOpenGLTokens, OSWXOpenGL;

const
  GL_ONE_MINUS_SRC_COLOR = $301;
  GL_SRC_COLOR = $300;
  GL_ONE_MINUS_SRC_ALPHA = $303;
  GL_SRC_ALPHA = $302;
  GL_TEXTURE = $1702;
  GL_PREVIOUS_ARB = $8578;
  GL_PRIMARY_COLOR_ARB = $8577;
  GL_CONSTANT_COLOR_ARB = $8576;
  GL_TEXTURE0_ARB = $84C0;
  GL_TEXTURE_ENV = $2300;
  GL_TEXTURE_ENV_MODE = $2200;
  GL_COMBINE_RGB_ARB = $8571;
  GL_SOURCE0_RGB_ARB = $8580;
  GL_OPERAND0_RGB_ARB = $8590;
  GL_COMBINE_ALPHA_ARB = $8572;
  GL_SOURCE0_ALPHA_ARB = $8588;
  GL_OPERAND0_ALPHA_ARB = $8598;
  GL_COMBINE_ARB = $8570;
  GL_ADD_SIGNED_ARB = $8574;
  GL_ADD = $104;
  GL_MODULATE = $2100;
  GL_INTERPOLATE_ARB = $8575;
  GL_DOT3_RGB_ARB = $86AE;
  GL_SUBTRACT_ARB = $84E7;
  GL_REPLACE = $1E01;

{ @routine $544B68 TCAssertCheck }
procedure TCAssertCheck(const b : Boolean; const errMsg : AnsiString);
begin
   if not b then
      raise ETextureCombinerError.Create(errMsg);
end;
{ @end $544B68 }

{ @routine $544B84 RemoveSpaces }
function RemoveSpaces(const str : AnsiString) : AnsiString;
var
   c : Char;
   i, p, n : Integer;
begin
   n:=Length(str);
   SetLength(Result, n);
   p:=1;
   for i:=1 to n do begin
      c:=str[i];
      if c<>' ' then begin
         Result[p]:=c;
         Inc(p);
      end;
   end;
   SetLength(Result, p-1);
end;
{ @end $544B84 }

{ @routine $544BE8 ProcessTextureCombinerArgument }
procedure ProcessTextureCombinerArgument(arg : AnsiString; sourceEnum, operandEnum : Integer;
                                         const dest : AnsiString);
var
   sourceValue, operandValue, n, p : Integer;
   origArg, qualifier : AnsiString;
begin
   origArg:=arg;
   p:=Pos('.', arg);
   if p>0 then begin
      qualifier:=Copy(arg, p+1, MaxInt);
      arg:=Copy(arg, 1, p-1);
   end else qualifier:='rgb';
   if qualifier='rgb' then begin
      if Copy(arg, 1, 1)='~' then begin
         operandValue:=GL_ONE_MINUS_SRC_COLOR;
         arg:=Copy(arg, 2, MaxInt);
      end else if Copy(arg, 1, 2)='1-' then begin
         operandValue:=GL_ONE_MINUS_SRC_COLOR;
         arg:=Copy(arg, 3, MaxInt);
      end else operandValue:=GL_SRC_COLOR;
   end else if Copy(qualifier, 1, 1)='a' then begin
      if Copy(arg, 1, 1)='~' then begin
         operandValue:=GL_ONE_MINUS_SRC_ALPHA;
         arg:=Copy(arg, 2, MaxInt);
      end else if Copy(arg, 1, 2)='1-' then begin
         operandValue:=GL_ONE_MINUS_SRC_ALPHA;
         arg:=Copy(arg, 3, MaxInt);
      end else operandValue:=GL_SRC_ALPHA;
   end else operandValue:=0;
   sourceValue:=0;
   if (arg='tex') or (arg=dest) then
      sourceValue:=GL_TEXTURE
   else if ((arg='tex0') and (dest='tex1')) or ((arg='tex1') and (dest='tex2'))
        or ((arg='tex2') and (dest='tex3')) then
      sourceValue:=GL_PREVIOUS_ARB
   else if (arg='col') or (arg='col0') or (arg='primarycolor') then
      sourceValue:=GL_PRIMARY_COLOR_ARB
   else if (arg='envcol') or (arg='constcol') or (arg='constantcolor') then
      sourceValue:=GL_CONSTANT_COLOR_ARB
   else if Copy(arg, 1, 3)='tex' then begin
      TCAssertCheck(GL_ARB_texture_env_crossbar or GL_NV_texture_env_combine4,
             'Requires GL_ARB_texture_env_crossbar or NV_texture_env_combine4');
      n:=StrToIntDef(Copy(arg, 4, MaxInt), -1);
      if n in [0..7] then
         sourceValue:=GL_TEXTURE0_ARB+n;
   end;
   TCAssertCheck((operandValue>0) and (sourceValue>0),
                 'invalid argument : "'+origArg+'"');
   glTexEnvf(GL_TEXTURE_ENV, sourceEnum , sourceValue);
   glTexEnvf(GL_TEXTURE_ENV, operandEnum, operandValue);
   CheckOpenGLError;
end;
{ @end $544BE8 }

{ @routine $545148 ProcessTextureCombinerLine }
procedure ProcessTextureCombinerLine(const tcLine : AnsiString);
var
   line, dest, arg1, arg2, arg3, funcname : AnsiString;
   p : Integer;
   destEnum, operEnum : Integer;
   sourceBaseEnum, operandBaseEnum : Integer;
   sl : TStrings;
begin
   line:=LowerCase(RemoveSpaces(Trim(tcLine)));
   if Copy(line, 1, 2)='//' then Exit;
   if line='' then Exit;
   if line[Length(line)]=';' then begin
      line:=Trim(Copy(line, 1, Length(line)-1));
      if line='' then Exit;
   end;
   p:=Pos(':=', line);
   dest:=Copy(line, 1, p-1);
   line:=Copy(line, p+2, MaxInt);
   p:=Pos('.', dest);
   destEnum:=GL_COMBINE_RGB_ARB;
   sourceBaseEnum:=GL_SOURCE0_RGB_ARB;
   operandBaseEnum:=GL_OPERAND0_RGB_ARB;
   if p>0 then begin
      if Copy(dest, p+1, 1)='a' then begin
         destEnum:=GL_COMBINE_ALPHA_ARB;
         sourceBaseEnum:=GL_SOURCE0_ALPHA_ARB;
         operandBaseEnum:=GL_OPERAND0_ALPHA_ARB;
      end;
      dest:=Copy(dest, 1, p-1);
   end;
   if Copy(dest, 1, 3)='tex' then begin
      p:=StrToIntDef(Copy(dest, 4, MaxInt), -1);
      TCAssertCheck(p>=0, 'Invalid destination texture unit "'+dest+'"');
      glActiveTextureARB(GL_TEXTURE0_ARB+p)
   end else TCAssertCheck(False, 'Invalid destination "'+dest+'"');
   glTexEnvi(GL_TEXTURE_ENV, GL_TEXTURE_ENV_MODE, GL_COMBINE_ARB);
   CheckOpenGLError;
   operEnum:=0;
   arg1:=''; arg2:=''; arg3:='';
   p:=Pos('+', line);
   if p>0 then begin
      if Copy(line, Length(line)-3, 4)='-0.5' then begin
         operEnum:=GL_ADD_SIGNED_ARB;
         SetLength(line, Length(line)-4);
      end else operEnum:=GL_ADD;
      arg1:=Copy(line, 1, p-1);
      arg2:=Copy(line, p+1, MaxInt);
   end;
   p:=Pos('*', line);
   if p>0 then begin
      operEnum:=GL_MODULATE;
      arg1:=Copy(line, 1, p-1);
      arg2:=Copy(line, p+1, MaxInt);
      line:='';
   end;
   p:=Pos('(', line);
   if p>0 then begin
      sl:=TStringList.Create;
      try
         funcName:=Copy(line, 1, p-1);
         p:=Pos('(', line);
         line:=Copy(line, p+1, MaxInt);
         p:=Pos(')', line);
         sl.CommaText:=Copy(line, 1, p-1);
         if funcName='interpolate' then begin
            TCAssertCheck(sl.Count=3, 'Invalid parameter count');
            operEnum:=GL_INTERPOLATE_ARB;
            arg1:=sl[0];
            arg2:=sl[1];
            arg3:=sl[2];
         end else if funcName='dot3' then begin
            TCAssertCheck(sl.Count=2, 'Invalid parameter count');
            TCAssertCheck(GL_ARB_texture_env_dot3, 'Requires GL_ARB_texture_env_dot3');
            operEnum:=GL_DOT3_RGB_ARB;
            arg1:=sl[0];
            arg2:=sl[1];
         end else TCAssertCheck(False, 'Invalid function "'+funcName+'"');
      finally
         sl.Free;
      end;
      line:='';
   end;
   p:=Pos('-', line);
   if p>0 then begin
      operEnum:=GL_SUBTRACT_ARB;
      arg1:=Copy(line, 1, p-1);
      arg2:=Copy(line, p+1, MaxInt);
      line:='';
   end;
   if operEnum=0 then begin
      operEnum:=GL_REPLACE;
      arg1:=line;
   end;

   glTexEnvi(GL_TEXTURE_ENV, destEnum, operEnum);
   CheckOpenGLError;
   if arg1<>'' then
      ProcessTextureCombinerArgument(arg1, sourceBaseEnum, operandBaseEnum, dest);
   if arg2<>'' then
      ProcessTextureCombinerArgument(arg2, sourceBaseEnum+1, operandBaseEnum+1, dest);
   if arg3<>'' then
      ProcessTextureCombinerArgument(arg3, sourceBaseEnum+2, operandBaseEnum+2, dest);

   glActiveTextureARB(GL_TEXTURE0_ARB);
end;
{ @end $545148 }

{ @routine $545880 SetupTextureCombiners }
procedure SetupTextureCombiners(const Source: AnsiString);
var
   i : Integer;
   sl : TStringList;
begin
   if not (GL_ARB_texture_env_combine and GL_ARB_multitexture) then Exit;
   sl:=TStringList.Create;
   try
      sl.Text:=Source;
      for i:=0 to sl.Count-1 do
         ProcessTextureCombinerLine(sl[i]);
   finally
      sl.Free;
   end;
end;
{ @end $545880 }

initialization
finalization
end.

unit GB005BC8EC;
interface
type
TV005BC8EC = class;
TV005BC8EC = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: AnsiString;
  procedure sub_005BC8EC(var A: AnsiString);
end;
implementation
procedure TV005BC8EC.sub_005BC8EC(var A: AnsiString);
begin
  if Length(F5C) > 0 then begin
A := F5C;
Exit;
end;
  A := 'uniform float offset;'+#13+#10+'void main()'+#13+#10+'{'+#13+#10+'   gl_TexCoord[0]=vec4(gl_MultiTexCoord0.x+offset, gl_MultiTexCoord0.y+offset, gl_MultiTexCoord0.zw);'+#13+#10+'   gl_TexCoord[1]=vec4(gl_MultiTexCoord0.x+offset, gl_MultiTexCoord0.y-offset, gl_MultiTexCoord0.zw);'+#13+#10+'   gl_TexCoord[2]=vec4(gl_MultiTexCoord0.x-offset, gl_MultiTexCoord0.y+offset, gl_MultiTexCoord0.zw);'+#13+#10+'   gl_TexCoord[3]=vec4(gl_MultiTexCoord0.x-offset, gl_MultiTexCoord0.y-offset, gl_MultiTexCoord0.zw);'+#13+#10+'   gl_TexCoord[4]=vec4(gl_MultiTexCoord0.x+offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.zw);'+#13+#10+'   gl_TexCoord[5]=vec4(gl_MultiTexCoord0.x-offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.zw);'+#13+#10+'   gl_TexCoord[6]=vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y+offset, gl_MultiTexCoord0.zw);'+#13+#10+'   gl_TexCoord[7]=vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y-offset, gl_MultiTexCoord0.zw);'+#13+#10+'   gl_Position=ftransform();'+#13+#10+'}';
end;
end.

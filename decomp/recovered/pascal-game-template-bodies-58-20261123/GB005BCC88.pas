unit GB005BCC88;
interface
type
TV005BCC88 = class;
TV005BCC88 = class(TObject)
  Pad0: array[0..91] of Byte;
  F60: AnsiString;
  procedure sub_005BCC88(var A: AnsiString);
end;
implementation
procedure TV005BCC88.sub_005BCC88(var A: AnsiString);
begin
  if Length(F60) > 0 then begin
A := F60;
Exit;
end;
  A := 'uniform sampler2D texUnit0;'+#13+#10+'void main()'+#13+#10+'{'+#13+#10+'   vec4 tex0=texture2D(texUnit0, gl_TexCoord[0].xy);'+#13+#10+'   vec4 tex1=texture2D(texUnit0, gl_TexCoord[1].xy);'+#13+#10+'   vec4 tex2=texture2D(texUnit0, gl_TexCoord[2].xy);'+#13+#10+'   vec4 tex3=texture2D(texUnit0, gl_TexCoord[3].xy);'+#13+#10+'   vec4 tex4=texture2D(texUnit0, gl_TexCoord[4].xy);'+#13+#10+'   vec4 tex5=texture2D(texUnit0, gl_TexCoord[5].xy);'+#13+#10+'   vec4 tex6=texture2D(texUnit0, gl_TexCoord[6].xy);'+#13+#10+'   vec4 tex7=texture2D(texUnit0, gl_TexCoord[7].xy);'+#13+#10+'   vec3 color=vec3(tex0+tex1+tex2+tex3+tex4+tex5+tex6+tex7)/8.0;'+#13+#10+'   gl_FragColor=vec4(color.rgb, 1.0);'+#13+#10+'}';
end;
end.

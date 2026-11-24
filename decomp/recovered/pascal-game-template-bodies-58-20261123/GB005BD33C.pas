unit GB005BD33C;
interface
type
TV005BD33C = class;
TV005BD33C = class(TObject)
  Pad0: array[0..119] of Byte;
  F7C: AnsiString;
  procedure sub_005BD33C(var A: AnsiString);
end;
implementation
procedure TV005BD33C.sub_005BD33C(var A: AnsiString);
begin
  if Length(F7C) > 0 then begin
A := F7C;
Exit;
end;
  A := 'uniform sampler2D texUnit0;'+#13+#10+'uniform vec4 filterColor;'+#13+#10+'uniform float filterStart;'+#13+#10+'uniform float filterEnd;'+#13+#10+'uniform float smoothStart;'+#13+#10+'uniform float smoothEnd;'+#13+#10+'void main()'+#13+#10+'{'+#13+#10+'   vec4 color=texture2D(texUnit0, gl_TexCoord[0].xy);'+#13+#10+'   float c=(color.r*filterColor.r+color.g*filterColor.g+color.b*filterColor.b);'+#13+#10+'   color.xyz*=1.0-smoothstep(filterStart, filterEnd, c);'+#13+#10+'   c=(color.r+color.g+color.b);'+#13+#10+'   color.xyz*=smoothstep(smoothStart, smoothEnd, c);'+#13+#10+'   gl_FragColor=vec4(color.xyz, 1.0);'+#13+#10+'}';
end;
end.

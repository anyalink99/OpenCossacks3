unit GB008551D8;
interface
type
TV008551D8 = class;
TW008551D8_1 = class;
TV008551D8 = class(TObject)
  Pad0: array[0..375] of Byte;
  F17C: AnsiString;
  procedure sub_008551D8(var A: AnsiString);
end;
TW008551D8_1 = class(TObject)

end;
function dep_004056C0(const P0: AnsiString): Integer;
implementation
function dep_004056C0(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TV008551D8.sub_008551D8(var A: AnsiString);
begin
  if dep_004056C0(F17C) = 0 then begin
F17C := 'uniform sampler2D waveMap;'+#13+#10+'//#ifndef __GLSL_CG_DATA_TYPES'+#13+#10+'uniform sampler2D reflectionMap;'+#13+#10+'//#else'+#13+#10+'//uniform sampler2DRect reflectionMap;'+#13+#10+'//#endif'+#13+#10+#13+#10+'uniform vec4 deepColor;'+#13+#10+'uniform vec4 shallowColor;'+#13+#10+'uniform float reflectionAmount;'+#13+#10+'uniform float waterAmount;'+#13+#10+'uniform float fresnelPower;'+#13+#10+'uniform float fresnelBias;'+#13+#10+'uniform float hdrMultiplier;'+#13+#10+'uniform float distFactor;'+#13+#10+'uniform float bumpFactor;'+#13+#10+'uniform int fogEnabled;'+#13+#10+#13+#10+'varying vec3 eyeVector;'+#13+#10+'varying float alphaDepth;'+#13+#10+'varying float fogFragCoord;'+#13+#10+#13+#10+'void main()'+#13+#10+'{'+#13+#10+'    vec3 t0 = texture2D(waveMap, gl_TexCoord[1].xz).xyz;'+#13+#10+'    vec3 t1 = texture2D(waveMap, gl_TexCoord[2].xz).xyz;'+#13+#10+'    vec3 t = normalize(t0+t1-vec3(1.0, 1.0, 0.0));'+#13+#10+#13+#10+'   float fDist = distFactor/length(eyeVector);'+#13+#10+#13+#10+'    float facing = 1.0+eyeVector.y*fDist*(0.1-t.y*bumpFactor);'+#13+#10+'    float fresnel = clamp(fresnelBias+pow(facing, fresnelPower), 0.0, 1.0);'+#13+#10+#13+#10+'    vec2 waveJitter = t.xy*fDist;'+#13+#10+'    waveJitter.y = abs(waveJitter.y);'+#13+#10+#13+#10+'//#ifndef __GLSL_CG_DATA_TYPES'+#13+#10+'    vec3 reflecUV = gl_TexCoord[0].xyw;'+#13+#10+'    reflecUV.xy -= waveJitter*reflecUV.z;'+#13+#10+'    vec4 reflecColor = texture2DProj(reflectionMap, reflecUV);'+#13+#10+'//#else'+#13+#10+'//    vec3 reflecUV = gl_TexCoord[0].xyw;'+#13+#10+'//    reflecUV.xy -= waveJitter*250.0*reflecUV.z;'+#13+#10+'//    vec4 reflecColor = texture2DRectProj(reflectionMap, reflecUV);'+#13+#10+'//#endif'+#13+#10+#13+#10+'    reflecColor.rgb *= (reflecColor.r +'+#13+#10+'                        reflecColor.g +'+#13+#10+'                        reflecColor.b)*hdrMultiplier;'+#13+#10+#13+#10+'    vec4 waterColor = mix(shallowColor, deepColor, facing)*waterAmount;'+#13+#10+'    reflecColor = mix(waterColor, reflecColor, fresnel)*reflectionAmount;'+#13+#10+#13+#10+'    gl_FragColor = waterColor+reflecColor;'+#13+#10+'    gl_FragColor.a = alphaDepth;'+#13+#10+#13+#10+'    float fog = 1.0;'+#13+#10+'    if (fogEnabled == 1)'+#13+#10+'    fog = clamp((gl_Fog.end-fogFragCoord)*gl_Fog.scale, 0.0, 1.0);'+#13+#10+'    else'+#13+#10+'    if (fogEnabled == 2)'+#13+#10+'    fog = clamp(exp2(-gl_Fog.density*fogFragCoord*1.442695), 0.0, 1.0);'+#13+#10+'    else'+#13+#10+'    if (fogEnabled == 3)'+#13+#10+'    fog = clamp(exp2(-pow(gl_Fog.density*fogFragCoord, 2.0)*1.442695), 0.0, 1.0);'+#13+#10+#13+#10+'    gl_FragColor = vec4(mix( vec3(gl_Fog.color), vec3(gl_FragColor), fog), gl_FragColor.a);'+#13+#10+'}';
end;
  A := F17C;
end;
end.

unit GB00854AC0;
interface
type
TV00854AC0 = class;
TW00854AC0_1 = class;
TV00854AC0 = class(TObject)
  Pad0: array[0..371] of Byte;
  F178: AnsiString;
  procedure sub_00854AC0(var A: AnsiString);
end;
TW00854AC0_1 = class(TObject)

end;
function dep_004056C0(const P0: AnsiString): Integer;
implementation
function dep_004056C0(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TV00854AC0.sub_00854AC0(var A: AnsiString);
begin
  if dep_004056C0(F178) = 0 then begin
F178 := 'uniform vec4 eyePosition;'+#13+#10+'uniform float time;'+#13+#10+'uniform float waveFreq;'+#13+#10+'uniform float waveAmp;'+#13+#10+'uniform float texScaleS; //0.01'+#13+#10+'uniform float texScaleT; //0.02'+#13+#10+'uniform vec2 waveDir0; //vec2(-1.0, 0.0)'+#13+#10+'uniform vec2 waveDir1; //vec2(-0.7, 0.7)'+#13+#10+'uniform int fogEnabled;'+#13+#10+#13+#10+'varying vec3 eyeVector;'+#13+#10+'varying float alphaDepth;'+#13+#10+'varying float fogFragCoord;'+#13+#10+#13+#10+'// wave functions'+#13+#10+'struct Wave {'+#13+#10+'  float freq;  // 2*PI / wavelength'+#13+#10+'  float amp;   // amplitude'+#13+#10+'  float phase; // speed*2*PI / wavelength'+#13+#10+'  vec2 dir;'+#13+#10+'};'+#13+#10+#13+#10+'void main()'+#13+#10+'{'+#13+#10+'    #define NWAVES 2'+#13+#10+'    Wave wave[NWAVES];'+#13+#10+#13+#10+'    wave[0].freq  = waveFreq;'+#13+#10+'    wave[0].amp   = waveAmp;'+#13+#10+'    wave[0].phase = 0.5;'+#13+#10+'    wave[0].dir   = waveDir0;'+#13+#10+#13+#10+'    wave[1].freq  = 3.0*waveFreq;'+#13+#10+'    wave[1].amp   = 0.33*waveAmp;'+#13+#10+'    wave[1].phase = 1.7;'+#13+#10+'    wave[1].dir   = waveDir1;'+#13+#10+#13+#10+'    vec4 P = gl_Vertex;'+#13+#10+#13+#10+'    // sum waves'+#13+#10+'    float ddx = 0.0, ddy = 0.0;'+#13+#10+'    float deriv;'+#13+#10+'    float angle;'+#13+#10+#13+#10+'    // wave synthesis using two sine waves at different frequencies and phase shift'+#13+#10+'    for(int i = 0; i<NWAVES; ++i)'+#13+#10+'    {'+#13+#10+'     angle = dot(wave[i].dir, P.xz)*wave[i].freq+time*wave[i].phase;'+#13+#10+'     P.y += wave[i].amp*sin( angle );'+#13+#10+'     // calculate derivate of wave function'+#13+#10+'     deriv = wave[i].freq*wave[i].amp*cos(angle);'+#13+#10+'     ddx += deriv*wave[i].dir.x;'+#13+#10+'     ddy += deriv*wave[i].dir.y;'+#13+#10+'    }'+#13+#10+#13+#10+'    gl_TexCoord[0] = gl_TextureMatrix[0]*P;'+#13+#10+'    gl_TexCoord[1] = P*texScaleS+time*0.02;'+#13+#10+'    gl_TexCoord[2] = P*texScaleT+time*0.02;'+#13+#10+#13+#10+'    eyeVector = P.xyz-eyePosition.xyz;'+#13+#10+'    gl_Position = gl_ModelViewProjectionMatrix*P;'+#13+#10+#13+#10+'#vendor_ifdef ATI'+#13+#10+'    fogFragCoord = abs(gl_Position.z);'+#13+#10+'#vendor_else'+#13+#10+'    fogFragCoord = length(gl_Position);'+#13+#10+'#vendor_endif'+#13+#10+#13+#10+'    alphaDepth = gl_Color.r;'+#13+#10+#13+#10+'}';
end;
  A := F178;
end;
end.

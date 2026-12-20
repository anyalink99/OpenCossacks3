unit XPHDRToneMapShader;
{$I oc3.inc}

{ The HDR tone-map post-processing shader of the native unit XPHDRToneMapShader (RTTI unit name):
  TXPHDRToneMapShader (VMT 0x5BD8DC, parent OSWTexture.TOSWShader, InstanceSize 0x25C; overrides slots 11 Create,
  15 DoApply 0x5D0774 and 16 DoUnApply 0x5D0D04). Ported from the disassembly of decomp/game-g/cossacks.exe and this
  repository's decomp/ recovery. The 40 built-in GLSL sources are the image's string literals, copied byte for byte
  (20 vertex programs, 20 fragment programs; program K = vertex source K + fragment source K).
  Program slots (FPrograms[K], +4C + 4K): K = base + (Contrast ? 1 : 0) + (Gamma ? 2 : 0), base 0 without DOF,
  4 DOF, 8 DOF+SSAO, 12 DOF+FXAA, 16 DOF+SSAO+FXAA (names of the definition file keys, see XPHDR 0x5D3260).
  FFeatures bits: 1 contrast, 2 gamma, 4 SSAO, 8 FXAA. }

interface

uses
  Classes, OSWVectorTypes, OSWContext, OSWTexture;

const
  ToneProgramCount = 20;

type
  TXPHDRToneMapShader = class(TOSWShader)
  public
    FEnabled: Boolean;                                         { 48 }
    FPrograms: array[0..ToneProgramCount - 1] of TOSWProgramHandle; { 4C }
    { 9C: file names, [0..19] vertex programs (ToneVP .. ToneDOFContGammaSSAOFXAAVP), [20..39] fragment programs }
    FFiles: array[0..2 * ToneProgramCount - 1] of String;      { 9C }
    { 13C: sources loaded from FFiles (empty = built-in source) }
    FSources: array[0..2 * ToneProgramCount - 1] of String;    { 13C }
    FBlurOpacity: Single;                                      { 1DC }
    FHDRIntencity: Single;                                     { 1E0 }
    FMulColor: TVector;                                        { 1E4 }
    FBrightMax: Single;                                        { 1F4 }
    FFocalLength: Single;                                      { 1F8 }
    FFocalDNear: Single;                                       { 1FC }
    FFocalDFar: Single;                                        { 200 }
    FBright: Single;                                           { 204 }
    FSaturate: Single;                                         { 208 }
    FContrast: Single;                                         { 20C }
    FAvgLumR: Single;                                          { 210 }
    FAvgLumG: Single;                                          { 214 }
    FAvgLumB: Single;                                          { 218 }
    FAfterBlur: Single;                                        { 21C }
    FVignetteInner: Single;                                    { 220 }
    FVignetteOuter: Single;                                    { 224 }
    FVignetteAdjust: Single;                                   { 228 }
    FGammaFade: Single;                                        { 22C }
    FGammaTexture: TOSWLibMaterial;                            { 230 colour curve material }
    FSSAODepthMul: Single;                                     { 234 }
    FSSAODepthTolerance: Single;                               { 238 }
    FSSAOCap: Single;                                          { 23C }
    FSSAOMultiplier: Single;                                   { 240 }
    FSSAORange: Single;                                        { 244 }
    FSSAOToneHDRIntMul: Single;                                { 248 }
    FSSAOColor: TAffineVector;                                 { 24C }
    FDOFEnabled: Boolean;                                      { 258 }
    FFeatures: Byte;                                           { 259 }
  public
    constructor Create(AOwner: TComponent); override;          { 0x5BDC1C }
    destructor Destroy; override;                              { 0x5BE17C }
    procedure DoApply(var rci: TRenderContextInfo; Sender: TObject); override;   { slot 15, 0x5D0774 }
    function DoUnApply(var rci: TRenderContextInfo): Boolean; override;         { slot 16, 0x5D0D04 }
    { 0x5BE1A8 + ... (20 routines): vertex source K (FSources[K] or the built-in one) }
    procedure GetVertexSource(K: Integer; var Source: String);
    { 0x5BF568 + ... (20 routines): fragment source K (FSources[20 + K] or the built-in one) }
    procedure GetFragmentSource(K: Integer; var Source: String);
    procedure Sub_005CF578(var Prog: TOSWProgramHandle; const VP, FP: String);   { build one program }
    procedure Sub_005CF6A4(var Prog: TOSWProgramHandle);                         { free one program }
    procedure BuildProgram(K: Integer);   { 0x5CF6BC, 0x5CF734, ... 0x5CFFBC (20 routines) }
    procedure FreeProgram(K: Integer);    { 0x5CF728, 0x5CF7A0, ... 0x5D002C (20 routines) }
    procedure Sub_005D0038;                                    { build all programs }
    procedure Sub_005D00CC;                                    { free all programs }
    function Sub_005D0160: TOSWProgramHandle;                  { current program }
    function Sub_005D031C: TOSWProgramHandle;                  { current program, building all when missing }
    function Sub_005D0610: Boolean;                            { GetSupport }
    function Sub_005D0634: Boolean;                            { GetEnable }
    function Sub_005D0650: Boolean;                            { DOF enabled }
    procedure Sub_005D0670(Value: Boolean);                    { set DOF }
    function Sub_005D0684: Boolean;                            { contrast enabled }
    procedure Sub_005D06A4(Value: Boolean);
    function Sub_005D06C0: Boolean;                            { gamma enabled }
    procedure Sub_005D06E0(Value: Boolean);
    function Sub_005D06FC: Boolean;                            { SSAO enabled }
    procedure Sub_005D071C(Value: Boolean);
    function Sub_005D0738: Boolean;                            { FXAA enabled }
    procedure Sub_005D0758(Value: Boolean);
    procedure Sub_005D0D1C;                                    { reload the sources from FFiles }
  end;

const
  { 0x8F7920: default SSAO colour }
  G008F7920: TAffineVector = (0, 0.1, 0.2);

implementation

uses
  OSWGeometry, OSWOpenGL, OSWScene, OSWUtils, ValueReader;

const
  { 0x5BE1A8, source slot 0, 161 bytes }
  ToneSrc0 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BE288, source slot 1, 161 bytes }
  ToneSrc1 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BE368, source slot 2, 161 bytes }
  ToneSrc2 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BE448, source slot 3, 161 bytes }
  ToneSrc3 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BE528, source slot 4, 199 bytes }
  ToneSrc4 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_TexCoord[3]=gl_MultiTexCoord3;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BE62C, source slot 5, 199 bytes }
  ToneSrc5 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_TexCoord[3]=gl_MultiTexCoord3;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BE730, source slot 6, 199 bytes }
  ToneSrc6 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_TexCoord[3]=gl_MultiTexCoord3;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BE834, source slot 7, 199 bytes }
  ToneSrc7 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_TexCoord[3]=gl_MultiTexCoord3;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BE938, source slot 8, 199 bytes }
  ToneSrc8 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_TexCoord[3]=gl_MultiTexCoord3;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BEA3C, source slot 9, 199 bytes }
  ToneSrc9 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_TexCoord[3]=gl_MultiTexCoord3;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BEB40, source slot 10, 199 bytes }
  ToneSrc10 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_TexCoord[3]=gl_MultiTexCoord3;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BEC44, source slot 11, 199 bytes }
  ToneSrc11 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_TexCoord[3]=gl_MultiTexCoord3;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BED48, source slot 12, 199 bytes }
  ToneSrc12 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_TexCoord[3]=gl_MultiTexCoord3;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BEE4C, source slot 13, 199 bytes }
  ToneSrc13 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_TexCoord[3]=gl_MultiTexCoord3;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BEF50, source slot 14, 199 bytes }
  ToneSrc14 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_TexCoord[3]=gl_MultiTexCoord3;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BF054, source slot 15, 199 bytes }
  ToneSrc15 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_TexCoord[3]=gl_MultiTexCoord3;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BF158, source slot 16, 199 bytes }
  ToneSrc16 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_TexCoord[3]=gl_MultiTexCoord3;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BF25C, source slot 17, 199 bytes }
  ToneSrc17 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_TexCoord[3]=gl_MultiTexCoord3;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BF360, source slot 18, 199 bytes }
  ToneSrc18 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_TexCoord[3]=gl_MultiTexCoord3;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BF464, source slot 19, 199 bytes }
  ToneSrc19 =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_TexCoord[3]=gl_MultiTexCoord3;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  { 0x5BF568, source slot 20, 543 bytes }
  ToneSrc20 =
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd+color2*mulColor;'#13#10 +
    '   gl_FragColor=color0;'#13#10 +
    '}';

  { 0x5BF7C4, source slot 21, 1586 bytes }
  ToneSrc21 =
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform float bright;'#13#10 +
    'uniform float saturate;'#13#10 +
    'uniform float contrast;'#13#10 +
    'uniform float avgLumR;'#13#10 +
    'uniform float avgLumG;'#13#10 +
    'uniform float avgLumB;'#13#10 +
    'uniform float afterBlur;'#13#10 +
    'uniform float vignetteInner;'#13#10 +
    'uniform float vignetteOuter;'#13#10 +
    'uniform float vignetteAdjust;'#13#10 +
    'float vignette(vec2 pos, float inner, float outer)'#13#10 +
    '{'#13#10 +
    '   float r=length(pos);'#13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);'#13#10 +
    '   return r;'#13#10 +
    '}'#13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)'#13#10 +
    '{'#13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);'#13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);'#13#10 +
    '   vec3 brtcolor=color*brt;'#13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));'#13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);'#13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);'#13#10 +
    '   return concolor;'#13#10 +
    '}'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;'#13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);'#13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));'#13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;'#13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);'#13#10 +
    '   gl_FragColor=color0;'#13#10 +
    '}';

  { 0x5BFE34, source slot 22, 906 bytes }
  ToneSrc22 =
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform sampler2D colorCurveSampler;'#13#10 +
    'uniform float fade;'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd+color2*mulColor;'#13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;'#13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;'#13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;'#13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);'#13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);'#13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);'#13#10 +
    '}';

  { 0x5C01FC, source slot 23, 1949 bytes }
  ToneSrc23 =
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform float bright;'#13#10 +
    'uniform float saturate;'#13#10 +
    'uniform float contrast;'#13#10 +
    'uniform float avgLumR;'#13#10 +
    'uniform float avgLumG;'#13#10 +
    'uniform float avgLumB;'#13#10 +
    'uniform float afterBlur;'#13#10 +
    'uniform float vignetteInner;'#13#10 +
    'uniform float vignetteOuter;'#13#10 +
    'uniform float vignetteAdjust;'#13#10 +
    'uniform sampler2D colorCurveSampler;'#13#10 +
    'uniform float fade;'#13#10 +
    'float vignette(vec2 pos, float inner, float outer)'#13#10 +
    '{'#13#10 +
    '   float r=length(pos);'#13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);'#13#10 +
    '   return r;'#13#10 +
    '}'#13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)'#13#10 +
    '{'#13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);'#13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);'#13#10 +
    '   vec3 brtcolor=color*brt;'#13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));'#13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);'#13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);'#13#10 +
    '   return concolor;'#13#10 +
    '}'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;'#13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);'#13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));'#13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;'#13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);'#13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;'#13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;'#13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;'#13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);'#13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);'#13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);'#13#10 +
    '}';

  { 0x5C09D8, source slot 24, 996 bytes }
  ToneSrc24 =
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform sampler2D texUnit3;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform float focalLength;'#13#10 +
    'uniform float focalDNear;'#13#10 +
    'uniform float focalDFar;'#13#10 +
    'float getDepth(vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));'#13#10 +
    '}'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);'#13#10 +
    '   if (depth>=focalLength)'#13#10 +
    '   {'#13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);'#13#10 +
    '      color0=mix(color0, color1, bluramount);'#13#10 +
    '   }'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd+color2*mulColor;'#13#10 +
    '   gl_FragColor=color0;'#13#10 +
    '}';

  { 0x5C0DFC, source slot 25, 2039 bytes }
  ToneSrc25 =
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform sampler2D texUnit3;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform float focalLength;'#13#10 +
    'uniform float focalDNear;'#13#10 +
    'uniform float focalDFar;'#13#10 +
    'uniform float bright;'#13#10 +
    'uniform float saturate;'#13#10 +
    'uniform float contrast;'#13#10 +
    'uniform float avgLumR;'#13#10 +
    'uniform float avgLumG;'#13#10 +
    'uniform float avgLumB;'#13#10 +
    'uniform float afterBlur;'#13#10 +
    'uniform float vignetteInner;'#13#10 +
    'uniform float vignetteOuter;'#13#10 +
    'uniform float vignetteAdjust;'#13#10 +
    'float vignette(vec2 pos, float inner, float outer)'#13#10 +
    '{'#13#10 +
    '   float r=length(pos);'#13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);'#13#10 +
    '   return r;'#13#10 +
    '}'#13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)'#13#10 +
    '{'#13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);'#13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);'#13#10 +
    '   vec3 brtcolor=color*brt;'#13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));'#13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);'#13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);'#13#10 +
    '   return concolor;'#13#10 +
    '}'#13#10 +
    'float getDepth(vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));'#13#10 +
    '}'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);'#13#10 +
    '   if (depth>=focalLength)'#13#10 +
    '   {'#13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);'#13#10 +
    '      color0=mix(color0, color1, bluramount);'#13#10 +
    '   }'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;'#13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);'#13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));'#13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;'#13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);'#13#10 +
    '   gl_FragColor=color0;'#13#10 +
    '}';

  { 0x5C1630, source slot 26, 1359 bytes }
  ToneSrc26 =
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform sampler2D texUnit3;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform float focalLength;'#13#10 +
    'uniform float focalDNear;'#13#10 +
    'uniform float focalDFar;'#13#10 +
    'uniform sampler2D colorCurveSampler;'#13#10 +
    'uniform float fade;'#13#10 +
    'float getDepth(vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));'#13#10 +
    '}'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);'#13#10 +
    '   if (depth>=focalLength)'#13#10 +
    '   {'#13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);'#13#10 +
    '      color0=mix(color0, color1, bluramount);'#13#10 +
    '   }'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd+color2*mulColor;'#13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;'#13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;'#13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;'#13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);'#13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);'#13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);'#13#10 +
    '}';

  { 0x5C1BBC, source slot 27, 2402 bytes }
  ToneSrc27 =
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform sampler2D texUnit3;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform float focalLength;'#13#10 +
    'uniform float focalDNear;'#13#10 +
    'uniform float focalDFar;'#13#10 +
    'uniform float bright;'#13#10 +
    'uniform float saturate;'#13#10 +
    'uniform float contrast;'#13#10 +
    'uniform float avgLumR;'#13#10 +
    'uniform float avgLumG;'#13#10 +
    'uniform float avgLumB;'#13#10 +
    'uniform float afterBlur;'#13#10 +
    'uniform float vignetteInner;'#13#10 +
    'uniform float vignetteOuter;'#13#10 +
    'uniform float vignetteAdjust;'#13#10 +
    'uniform sampler2D colorCurveSampler;'#13#10 +
    'uniform float fade;'#13#10 +
    'float vignette(vec2 pos, float inner, float outer)'#13#10 +
    '{'#13#10 +
    '   float r=length(pos);'#13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);'#13#10 +
    '   return r;'#13#10 +
    '}'#13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)'#13#10 +
    '{'#13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);'#13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);'#13#10 +
    '   vec3 brtcolor=color*brt;'#13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));'#13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);'#13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);'#13#10 +
    '   return concolor;'#13#10 +
    '}'#13#10 +
    'float getDepth(vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));'#13#10 +
    '}'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);'#13#10 +
    '   if (depth>=focalLength)'#13#10 +
    '   {'#13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);'#13#10 +
    '      color0=mix(color0, color1, bluramount);'#13#10 +
    '   }'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;'#13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);'#13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));'#13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;'#13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);'#13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;'#13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;'#13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;'#13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);'#13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);'#13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);'#13#10 +
    '}';

  { 0x5C255C, source slot 28, 2846 bytes }
  ToneSrc28 =
    '#define PI 3.14159265'#13#10 +
    '#define SAMPLES 3'#13#10 +
    '#define RINGS 3'#13#10 +
    '#vendor_ifdef ATI'#13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.0'#13#10 +
    '#vendor_else'#13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.2'#13#10 +
    '#vendor_endif'#13#10 +
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform sampler2D texUnit3;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform float focalLength;'#13#10 +
    'uniform float focalDNear;'#13#10 +
    'uniform float focalDFar;'#13#10 +
    'uniform vec2 viewPort;'#13#10 +
    'uniform vec2 ssaoNearFar;'#13#10 +
    'uniform float ssaoCap;'#13#10 +
    'uniform float ssaoMultiplier;'#13#10 +
    'uniform float ssaoRange;'#13#10 +
    'uniform float ssaoDepthTolerance;'#13#10 +
    'uniform vec3 ssaoColor;'#13#10 +
    'float getDepth(vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));'#13#10 +
    '}'#13#10 +
    'vec2 ssaoRand(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));'#13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));'#13#10 +
    '   return vec2(noisex, noisey)*0.007;'#13#10 +
    '}'#13#10 +
    'float ssaoDepth(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNearFar.x));'#13#10 +
    '}'#13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)'#13#10 +
    '{'#13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));'#13#10 +
    '   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;'#13#10 +
    '}'#13#10 +
    'float ssao()'#13#10 +
    '{'#13#10 +
    '   float depth=ssaoDepth(gl_TexCoord[3].st);'#13#10 +
    '   float aspect=viewPort.x/viewPort.y;'#13#10 +
    '   vec2 noise=ssaoRand(gl_TexCoord[3].st);'#13#10 +
    '   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));'#13#10 +
    '   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));'#13#10 +
    '   float pw, ph, ao, s, d;'#13#10 +
    '   for (int i=-RINGS; i<RINGS; i+=1)'#13#10 +
    '   {'#13#10 +
    '      for (int j=-SAMPLES; j<SAMPLES; j+=1)'#13#10 +
    '      {'#13#10 +
    '         float step=PI*2.0/float(SAMPLES*i);'#13#10 +
    '         pw=(cos(float(j)*step)*float(i));'#13#10 +
    '         ph=(sin(float(j)*step)*float(i))*aspect;'#13#10 +
    '         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));'#13#10 +
    '         ao+=ssaoCompareDepths(depth, d);'#13#10 +
    '         s+=1.0;'#13#10 +
    '      }'#13#10 +
    '   }'#13#10 +
    '   ao/=s;'#13#10 +
    '   ao=1.0-ao;'#13#10 +
    '   return ao;'#13#10 +
    '}'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);'#13#10 +
    '   if (depth>=focalLength)'#13#10 +
    '   {'#13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);'#13#10 +
    '      color0=mix(color0, color1, bluramount);'#13#10 +
    '   }'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd+color2*mulColor;'#13#10 +
    '   float ao=ssao();'#13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;'#13#10 +
    '   gl_FragColor=color0;'#13#10 +
    '}';

  { 0x5C30B8, source slot 29, 3889 bytes }
  ToneSrc29 =
    '#define PI 3.14159265'#13#10 +
    '#define SAMPLES 3'#13#10 +
    '#define RINGS 3'#13#10 +
    '#vendor_ifdef ATI'#13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.0'#13#10 +
    '#vendor_else'#13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.2'#13#10 +
    '#vendor_endif'#13#10 +
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform sampler2D texUnit3;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform float focalLength;'#13#10 +
    'uniform float focalDNear;'#13#10 +
    'uniform float focalDFar;'#13#10 +
    'uniform vec2 viewPort;'#13#10 +
    'uniform float bright;'#13#10 +
    'uniform float saturate;'#13#10 +
    'uniform float contrast;'#13#10 +
    'uniform float avgLumR;'#13#10 +
    'uniform float avgLumG;'#13#10 +
    'uniform float avgLumB;'#13#10 +
    'uniform float afterBlur;'#13#10 +
    'uniform float vignetteInner;'#13#10 +
    'uniform float vignetteOuter;'#13#10 +
    'uniform float vignetteAdjust;'#13#10 +
    'uniform vec2 ssaoNearFar;'#13#10 +
    'uniform float ssaoCap;'#13#10 +
    'uniform float ssaoMultiplier;'#13#10 +
    'uniform float ssaoRange;'#13#10 +
    'uniform float ssaoDepthTolerance;'#13#10 +
    'uniform vec3 ssaoColor;'#13#10 +
    'float vignette(vec2 pos, float inner, float outer)'#13#10 +
    '{'#13#10 +
    '   float r=length(pos);'#13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);'#13#10 +
    '   return r;'#13#10 +
    '}'#13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)'#13#10 +
    '{'#13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);'#13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);'#13#10 +
    '   vec3 brtcolor=color*brt;'#13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));'#13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);'#13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);'#13#10 +
    '   return concolor;'#13#10 +
    '}'#13#10 +
    'float getDepth(vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));'#13#10 +
    '}'#13#10 +
    'vec2 ssaoRand(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));'#13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));'#13#10 +
    '   return vec2(noisex, noisey)*0.007;'#13#10 +
    '}'#13#10 +
    'float ssaoDepth(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNearFar.x));'#13#10 +
    '}'#13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)'#13#10 +
    '{'#13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));'#13#10 +
    '   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;'#13#10 +
    '}'#13#10 +
    'float ssao()'#13#10 +
    '{'#13#10 +
    '   float depth=ssaoDepth(gl_TexCoord[3].st);'#13#10 +
    '   float aspect=viewPort.x/viewPort.y;'#13#10 +
    '   vec2 noise=ssaoRand(gl_TexCoord[3].st);'#13#10 +
    '   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));'#13#10 +
    '   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));'#13#10 +
    '   float pw, ph, ao, s, d;'#13#10 +
    '   for (int i=-RINGS; i<RINGS; i+=1)'#13#10 +
    '   {'#13#10 +
    '      for (int j=-SAMPLES; j<SAMPLES; j+=1)'#13#10 +
    '      {'#13#10 +
    '         float step=PI*2.0/float(SAMPLES*i);'#13#10 +
    '         pw=(cos(float(j)*step)*float(i));'#13#10 +
    '         ph=(sin(float(j)*step)*float(i))*aspect;'#13#10 +
    '         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));'#13#10 +
    '         ao+=ssaoCompareDepths(depth, d);'#13#10 +
    '         s+=1.0;'#13#10 +
    '      }'#13#10 +
    '   }'#13#10 +
    '   ao/=s;'#13#10 +
    '   ao=1.0-ao;'#13#10 +
    '   return ao;'#13#10 +
    '}'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);'#13#10 +
    '   if (depth>=focalLength)'#13#10 +
    '   {'#13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);'#13#10 +
    '      color0=mix(color0, color1, bluramount);'#13#10 +
    '   }'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;'#13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);'#13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));'#13#10 +
    '   float ao=ssao();'#13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;'#13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;'#13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);'#13#10 +
    '   gl_FragColor=color0;'#13#10 +
    '}';

  { 0x5C4028, source slot 30, 3209 bytes }
  ToneSrc30 =
    '#define PI 3.14159265'#13#10 +
    '#define SAMPLES 3'#13#10 +
    '#define RINGS 3'#13#10 +
    '#vendor_ifdef ATI'#13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.0'#13#10 +
    '#vendor_else'#13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.2'#13#10 +
    '#vendor_endif'#13#10 +
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform sampler2D texUnit3;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform float focalLength;'#13#10 +
    'uniform float focalDNear;'#13#10 +
    'uniform float focalDFar;'#13#10 +
    'uniform vec2 viewPort;'#13#10 +
    'uniform sampler2D colorCurveSampler;'#13#10 +
    'uniform float fade;'#13#10 +
    'uniform vec2 ssaoNearFar;'#13#10 +
    'uniform float ssaoCap;'#13#10 +
    'uniform float ssaoMultiplier;'#13#10 +
    'uniform float ssaoRange;'#13#10 +
    'uniform float ssaoDepthTolerance;'#13#10 +
    'uniform vec3 ssaoColor;'#13#10 +
    'float getDepth(vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));'#13#10 +
    '}'#13#10 +
    'vec2 ssaoRand(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));'#13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));'#13#10 +
    '   return vec2(noisex, noisey)*0.007;'#13#10 +
    '}'#13#10 +
    'float ssaoDepth(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNearFar.x));'#13#10 +
    '}'#13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)'#13#10 +
    '{'#13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));'#13#10 +
    '   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;'#13#10 +
    '}'#13#10 +
    'float ssao()'#13#10 +
    '{'#13#10 +
    '   float depth=ssaoDepth(gl_TexCoord[3].st);'#13#10 +
    '   float aspect=viewPort.x/viewPort.y;'#13#10 +
    '   vec2 noise=ssaoRand(gl_TexCoord[3].st);'#13#10 +
    '   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));'#13#10 +
    '   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));'#13#10 +
    '   float pw, ph, ao, s, d;'#13#10 +
    '   for (int i=-RINGS; i<RINGS; i+=1)'#13#10 +
    '   {'#13#10 +
    '      for (int j=-SAMPLES; j<SAMPLES; j+=1)'#13#10 +
    '      {'#13#10 +
    '         float step=PI*2.0/float(SAMPLES*i);'#13#10 +
    '         pw=(cos(float(j)*step)*float(i));'#13#10 +
    '         ph=(sin(float(j)*step)*float(i))*aspect;'#13#10 +
    '         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));'#13#10 +
    '         ao+=ssaoCompareDepths(depth, d);'#13#10 +
    '         s+=1.0;'#13#10 +
    '      }'#13#10 +
    '   }'#13#10 +
    '   ao/=s;'#13#10 +
    '   ao=1.0-ao;'#13#10 +
    '   return ao;'#13#10 +
    '}'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);'#13#10 +
    '   if (depth>=focalLength)'#13#10 +
    '   {'#13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);'#13#10 +
    '      color0=mix(color0, color1, bluramount);'#13#10 +
    '   }'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd+color2*mulColor;'#13#10 +
    '   float ao=ssao();'#13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;'#13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;'#13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;'#13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;'#13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);'#13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);'#13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);'#13#10 +
    '}';

  { 0x5C4CF0, source slot 31, 4252 bytes }
  ToneSrc31 =
    '#define PI 3.14159265'#13#10 +
    '#define SAMPLES 3'#13#10 +
    '#define RINGS 3'#13#10 +
    '#vendor_ifdef ATI'#13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.0'#13#10 +
    '#vendor_else'#13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.2'#13#10 +
    '#vendor_endif'#13#10 +
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform sampler2D texUnit3;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform float focalLength;'#13#10 +
    'uniform float focalDNear;'#13#10 +
    'uniform float focalDFar;'#13#10 +
    'uniform vec2 viewPort;'#13#10 +
    'uniform float bright;'#13#10 +
    'uniform float saturate;'#13#10 +
    'uniform float contrast;'#13#10 +
    'uniform float avgLumR;'#13#10 +
    'uniform float avgLumG;'#13#10 +
    'uniform float avgLumB;'#13#10 +
    'uniform float afterBlur;'#13#10 +
    'uniform float vignetteInner;'#13#10 +
    'uniform float vignetteOuter;'#13#10 +
    'uniform float vignetteAdjust;'#13#10 +
    'uniform sampler2D colorCurveSampler;'#13#10 +
    'uniform float fade;'#13#10 +
    'uniform vec2 ssaoNearFar;'#13#10 +
    'uniform float ssaoCap;'#13#10 +
    'uniform float ssaoMultiplier;'#13#10 +
    'uniform float ssaoRange;'#13#10 +
    'uniform float ssaoDepthTolerance;'#13#10 +
    'uniform vec3 ssaoColor;'#13#10 +
    'float vignette(vec2 pos, float inner, float outer)'#13#10 +
    '{'#13#10 +
    '   float r=length(pos);'#13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);'#13#10 +
    '   return r;'#13#10 +
    '}'#13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)'#13#10 +
    '{'#13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);'#13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);'#13#10 +
    '   vec3 brtcolor=color*brt;'#13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));'#13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);'#13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);'#13#10 +
    '   return concolor;'#13#10 +
    '}'#13#10 +
    'float getDepth(vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));'#13#10 +
    '}'#13#10 +
    'vec2 ssaoRand(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));'#13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));'#13#10 +
    '   return vec2(noisex, noisey)*0.007;'#13#10 +
    '}'#13#10 +
    'float ssaoDepth(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNearFar.x));'#13#10 +
    '}'#13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)'#13#10 +
    '{'#13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));'#13#10 +
    '   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;'#13#10 +
    '}'#13#10 +
    'float ssao()'#13#10 +
    '{'#13#10 +
    '   float depth=ssaoDepth(gl_TexCoord[3].st);'#13#10 +
    '   float aspect=viewPort.x/viewPort.y;'#13#10 +
    '   vec2 noise=ssaoRand(gl_TexCoord[3].st);'#13#10 +
    '   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));'#13#10 +
    '   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));'#13#10 +
    '   float pw, ph, ao, s, d;'#13#10 +
    '   for (int i=-RINGS; i<RINGS; i+=1)'#13#10 +
    '   {'#13#10 +
    '      for (int j=-SAMPLES; j<SAMPLES; j+=1)'#13#10 +
    '      {'#13#10 +
    '         float step=PI*2.0/float(SAMPLES*i);'#13#10 +
    '         pw=(cos(float(j)*step)*float(i));'#13#10 +
    '         ph=(sin(float(j)*step)*float(i))*aspect;'#13#10 +
    '         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));'#13#10 +
    '         ao+=ssaoCompareDepths(depth, d);'#13#10 +
    '         s+=1.0;'#13#10 +
    '      }'#13#10 +
    '   }'#13#10 +
    '   ao/=s;'#13#10 +
    '   ao=1.0-ao;'#13#10 +
    '   return ao;'#13#10 +
    '}'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);'#13#10 +
    '   if (depth>=focalLength)'#13#10 +
    '   {'#13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);'#13#10 +
    '      color0=mix(color0, color1, bluramount);'#13#10 +
    '   }'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;'#13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);'#13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));'#13#10 +
    '   float ao=ssao();'#13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;'#13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;'#13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);'#13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;'#13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;'#13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;'#13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);'#13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);'#13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);'#13#10 +
    '}';

  { 0x5C5DCC, source slot 32, 3175 bytes }
  ToneSrc32 =
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform sampler2D texUnit3;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform float focalLength;'#13#10 +
    'uniform float focalDNear;'#13#10 +
    'uniform float focalDFar;'#13#10 +
    'uniform vec2 viewPort;'#13#10 +
    'float getDepth(vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));'#13#10 +
    '}'#13#10 +
    'vec4 fxaa(in sampler2D buf, in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   const float FXAA_SUBPIX_SHIFT=0.0;'#13#10 +
    '   const float FXAA_EDGE_SENS=1.0/64.0;'#13#10 +
    '   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);'#13#10 +
    '   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));'#13#10 +
    '   vec2 c_nw=coord_zw;'#13#10 +
    '   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);'#13#10 +
    '   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);'#13#10 +
    '   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);'#13#10 +
    '   float d_nw=getDepth(c_nw);'#13#10 +
    '   float d_ne=getDepth(c_ne);'#13#10 +
    '   float d_sw=getDepth(c_sw);'#13#10 +
    '   float d_se=getDepth(c_se);'#13#10 +
    '   float d_m =getDepth(coord);'#13#10 +
    '   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;'#13#10 +
    '   float d_diff=d_m-d_av;'#13#10 +
    '   if (d_diff<FXAA_EDGE_SENS)'#13#10 +
    '   {'#13#10 +
    '      return texture2D(buf, coord);'#13#10 +
    '   }'#13#10 +
    '   const float FXAA_SPAN_MAX   = 8.0;'#13#10 +
    '   const float FXAA_REDUCE_MUL = 0.0;'#13#10 +
    '   const float FXAA_REDUCE_MIN = 1.0/128.0;'#13#10 +
    '   vec3  luma=vec3(0.299, 0.587, 0.114);'#13#10 +
    '   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);'#13#10 +
    '   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);'#13#10 +
    '   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);'#13#10 +
    '   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);'#13#10 +
    '   float luma_m =dot(texture2D(buf, coord).xyz, luma);'#13#10 +
    '   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));'#13#10 +
    '   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));'#13#10 +
    '   vec2 dir;'#13#10 +
    '   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));'#13#10 +
    '   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));'#13#10 +
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);'#13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);'#13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirmin))/viewPort;'#13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(2.0/3.0-0.5)).xyz);'#13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);'#13#10 +
    '   float luma_b=dot(rgb_b, luma);'#13#10 +
    '   if((luma_b<lumamin)||(luma_b>lumamax))'#13#10 +
    '   {'#13#10 +
    '      return vec4(rgb_a, 1.0);'#13#10 +
    '   }'#13#10 +
    '   else'#13#10 +
    '   {'#13#10 +
    '      return vec4(rgb_b, 1.0);'#13#10 +
    '   }'#13#10 +
    '}'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);'#13#10 +
    '   if (depth>=focalLength)'#13#10 +
    '   {'#13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);'#13#10 +
    '      color0=mix(color0, color1, bluramount);'#13#10 +
    '   }'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd+color2*mulColor;'#13#10 +
    '   gl_FragColor=color0;'#13#10 +
    '}';

  { 0x5C6A70, source slot 33, 4218 bytes }
  ToneSrc33 =
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform sampler2D texUnit3;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform float focalLength;'#13#10 +
    'uniform float focalDNear;'#13#10 +
    'uniform float focalDFar;'#13#10 +
    'uniform vec2 viewPort;'#13#10 +
    'uniform float bright;'#13#10 +
    'uniform float saturate;'#13#10 +
    'uniform float contrast;'#13#10 +
    'uniform float avgLumR;'#13#10 +
    'uniform float avgLumG;'#13#10 +
    'uniform float avgLumB;'#13#10 +
    'uniform float afterBlur;'#13#10 +
    'uniform float vignetteInner;'#13#10 +
    'uniform float vignetteOuter;'#13#10 +
    'uniform float vignetteAdjust;'#13#10 +
    'float vignette(vec2 pos, float inner, float outer)'#13#10 +
    '{'#13#10 +
    '   float r=length(pos);'#13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);'#13#10 +
    '   return r;'#13#10 +
    '}'#13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)'#13#10 +
    '{'#13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);'#13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);'#13#10 +
    '   vec3 brtcolor=color*brt;'#13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));'#13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);'#13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);'#13#10 +
    '   return concolor;'#13#10 +
    '}'#13#10 +
    'float getDepth(vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));'#13#10 +
    '}'#13#10 +
    'vec4 fxaa(in sampler2D buf, in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   const float FXAA_SUBPIX_SHIFT=0.0;'#13#10 +
    '   const float FXAA_EDGE_SENS=1.0/64.0;'#13#10 +
    '   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);'#13#10 +
    '   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));'#13#10 +
    '   vec2 c_nw=coord_zw;'#13#10 +
    '   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);'#13#10 +
    '   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);'#13#10 +
    '   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);'#13#10 +
    '   float d_nw=getDepth(c_nw);'#13#10 +
    '   float d_ne=getDepth(c_ne);'#13#10 +
    '   float d_sw=getDepth(c_sw);'#13#10 +
    '   float d_se=getDepth(c_se);'#13#10 +
    '   float d_m =getDepth(coord);'#13#10 +
    '   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;'#13#10 +
    '   float d_diff=d_m-d_av;'#13#10 +
    '   if (d_diff<FXAA_EDGE_SENS)'#13#10 +
    '   {'#13#10 +
    '      return texture2D(buf, coord);'#13#10 +
    '   }'#13#10 +
    '   const float FXAA_SPAN_MAX   = 8.0;'#13#10 +
    '   const float FXAA_REDUCE_MUL = 0.0;'#13#10 +
    '   const float FXAA_REDUCE_MIN = 1.0/128.0;'#13#10 +
    '   vec3  luma=vec3(0.299, 0.587, 0.114);'#13#10 +
    '   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);'#13#10 +
    '   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);'#13#10 +
    '   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);'#13#10 +
    '   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);'#13#10 +
    '   float luma_m =dot(texture2D(buf, coord).xyz, luma);'#13#10 +
    '   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));'#13#10 +
    '   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));'#13#10 +
    '   vec2 dir;'#13#10 +
    '   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));'#13#10 +
    '   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));'#13#10 +
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);'#13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);'#13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirmin))/viewPort;'#13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(2.0/3.0-0.5)).xyz);'#13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);'#13#10 +
    '   float luma_b=dot(rgb_b, luma);'#13#10 +
    '   if((luma_b<lumamin)||(luma_b>lumamax))'#13#10 +
    '   {'#13#10 +
    '      return vec4(rgb_a, 1.0);'#13#10 +
    '   }'#13#10 +
    '   else'#13#10 +
    '   {'#13#10 +
    '      return vec4(rgb_b, 1.0);'#13#10 +
    '   }'#13#10 +
    '}'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);'#13#10 +
    '   if (depth>=focalLength)'#13#10 +
    '   {'#13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);'#13#10 +
    '      color0=mix(color0, color1, bluramount);'#13#10 +
    '   }'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;'#13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);'#13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));'#13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;'#13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);'#13#10 +
    '   gl_FragColor=color0;'#13#10 +
    '}';

  { 0x5C7B28, source slot 34, 3538 bytes }
  ToneSrc34 =
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform sampler2D texUnit3;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform float focalLength;'#13#10 +
    'uniform float focalDNear;'#13#10 +
    'uniform float focalDFar;'#13#10 +
    'uniform vec2 viewPort;'#13#10 +
    'uniform sampler2D colorCurveSampler;'#13#10 +
    'uniform float fade;'#13#10 +
    'float getDepth(vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));'#13#10 +
    '}'#13#10 +
    'vec4 fxaa(in sampler2D buf, in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   const float FXAA_SUBPIX_SHIFT=0.0;'#13#10 +
    '   const float FXAA_EDGE_SENS=1.0/64.0;'#13#10 +
    '   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);'#13#10 +
    '   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));'#13#10 +
    '   vec2 c_nw=coord_zw;'#13#10 +
    '   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);'#13#10 +
    '   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);'#13#10 +
    '   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);'#13#10 +
    '   float d_nw=getDepth(c_nw);'#13#10 +
    '   float d_ne=getDepth(c_ne);'#13#10 +
    '   float d_sw=getDepth(c_sw);'#13#10 +
    '   float d_se=getDepth(c_se);'#13#10 +
    '   float d_m =getDepth(coord);'#13#10 +
    '   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;'#13#10 +
    '   float d_diff=d_m-d_av;'#13#10 +
    '   if (d_diff<FXAA_EDGE_SENS)'#13#10 +
    '   {'#13#10 +
    '      return texture2D(buf, coord);'#13#10 +
    '   }'#13#10 +
    '   const float FXAA_SPAN_MAX   = 8.0;'#13#10 +
    '   const float FXAA_REDUCE_MUL = 0.0;'#13#10 +
    '   const float FXAA_REDUCE_MIN = 1.0/128.0;'#13#10 +
    '   vec3  luma=vec3(0.299, 0.587, 0.114);'#13#10 +
    '   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);'#13#10 +
    '   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);'#13#10 +
    '   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);'#13#10 +
    '   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);'#13#10 +
    '   float luma_m =dot(texture2D(buf, coord).xyz, luma);'#13#10 +
    '   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));'#13#10 +
    '   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));'#13#10 +
    '   vec2 dir;'#13#10 +
    '   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));'#13#10 +
    '   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));'#13#10 +
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);'#13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);'#13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirmin))/viewPort;'#13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(2.0/3.0-0.5)).xyz);'#13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);'#13#10 +
    '   float luma_b=dot(rgb_b, luma);'#13#10 +
    '   if((luma_b<lumamin)||(luma_b>lumamax))'#13#10 +
    '   {'#13#10 +
    '      return vec4(rgb_a, 1.0);'#13#10 +
    '   }'#13#10 +
    '   else'#13#10 +
    '   {'#13#10 +
    '      return vec4(rgb_b, 1.0);'#13#10 +
    '   }'#13#10 +
    '}'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);'#13#10 +
    '   if (depth>=focalLength)'#13#10 +
    '   {'#13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);'#13#10 +
    '      color0=mix(color0, color1, bluramount);'#13#10 +
    '   }'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd+color2*mulColor;'#13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;'#13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;'#13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;'#13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);'#13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);'#13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);'#13#10 +
    '}';

  { 0x5C8938, source slot 35, 4581 bytes }
  ToneSrc35 =
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform sampler2D texUnit3;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform float focalLength;'#13#10 +
    'uniform float focalDNear;'#13#10 +
    'uniform float focalDFar;'#13#10 +
    'uniform vec2 viewPort;'#13#10 +
    'uniform float bright;'#13#10 +
    'uniform float saturate;'#13#10 +
    'uniform float contrast;'#13#10 +
    'uniform float avgLumR;'#13#10 +
    'uniform float avgLumG;'#13#10 +
    'uniform float avgLumB;'#13#10 +
    'uniform float afterBlur;'#13#10 +
    'uniform float vignetteInner;'#13#10 +
    'uniform float vignetteOuter;'#13#10 +
    'uniform float vignetteAdjust;'#13#10 +
    'uniform sampler2D colorCurveSampler;'#13#10 +
    'uniform float fade;'#13#10 +
    'float vignette(vec2 pos, float inner, float outer)'#13#10 +
    '{'#13#10 +
    '   float r=length(pos);'#13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);'#13#10 +
    '   return r;'#13#10 +
    '}'#13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)'#13#10 +
    '{'#13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);'#13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);'#13#10 +
    '   vec3 brtcolor=color*brt;'#13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));'#13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);'#13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);'#13#10 +
    '   return concolor;'#13#10 +
    '}'#13#10 +
    'float getDepth(vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));'#13#10 +
    '}'#13#10 +
    'vec4 fxaa(in sampler2D buf, in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   const float FXAA_SUBPIX_SHIFT=0.0;'#13#10 +
    '   const float FXAA_EDGE_SENS=1.0/64.0;'#13#10 +
    '   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);'#13#10 +
    '   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));'#13#10 +
    '   vec2 c_nw=coord_zw;'#13#10 +
    '   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);'#13#10 +
    '   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);'#13#10 +
    '   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);'#13#10 +
    '   float d_nw=getDepth(c_nw);'#13#10 +
    '   float d_ne=getDepth(c_ne);'#13#10 +
    '   float d_sw=getDepth(c_sw);'#13#10 +
    '   float d_se=getDepth(c_se);'#13#10 +
    '   float d_m =getDepth(coord);'#13#10 +
    '   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;'#13#10 +
    '   float d_diff=d_m-d_av;'#13#10 +
    '   if (d_diff<FXAA_EDGE_SENS)'#13#10 +
    '   {'#13#10 +
    '      return texture2D(buf, coord);'#13#10 +
    '   }'#13#10 +
    '   const float FXAA_SPAN_MAX   = 8.0;'#13#10 +
    '   const float FXAA_REDUCE_MUL = 0.0;'#13#10 +
    '   const float FXAA_REDUCE_MIN = 1.0/128.0;'#13#10 +
    '   vec3  luma=vec3(0.299, 0.587, 0.114);'#13#10 +
    '   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);'#13#10 +
    '   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);'#13#10 +
    '   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);'#13#10 +
    '   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);'#13#10 +
    '   float luma_m =dot(texture2D(buf, coord).xyz, luma);'#13#10 +
    '   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));'#13#10 +
    '   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));'#13#10 +
    '   vec2 dir;'#13#10 +
    '   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));'#13#10 +
    '   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));'#13#10 +
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);'#13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);'#13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirmin))/viewPort;'#13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(2.0/3.0-0.5)).xyz);'#13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);'#13#10 +
    '   float luma_b=dot(rgb_b, luma);'#13#10 +
    '   if((luma_b<lumamin)||(luma_b>lumamax))'#13#10 +
    '   {'#13#10 +
    '      return vec4(rgb_a, 1.0);'#13#10 +
    '   }'#13#10 +
    '   else'#13#10 +
    '   {'#13#10 +
    '      return vec4(rgb_b, 1.0);'#13#10 +
    '   }'#13#10 +
    '}'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);'#13#10 +
    '   if (depth>=focalLength)'#13#10 +
    '   {'#13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);'#13#10 +
    '      color0=mix(color0, color1, bluramount);'#13#10 +
    '   }'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;'#13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);'#13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));'#13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;'#13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);'#13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;'#13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;'#13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;'#13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);'#13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);'#13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);'#13#10 +
    '}';

  { 0x5C9B5C, source slot 36, 5001 bytes }
  ToneSrc36 =
    '#define PI 3.14159265'#13#10 +
    '#define SAMPLES 3'#13#10 +
    '#define RINGS 3'#13#10 +
    '#vendor_ifdef ATI'#13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.0'#13#10 +
    '#vendor_else'#13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.2'#13#10 +
    '#vendor_endif'#13#10 +
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform sampler2D texUnit3;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform float focalLength;'#13#10 +
    'uniform float focalDNear;'#13#10 +
    'uniform float focalDFar;'#13#10 +
    'uniform vec2 viewPort;'#13#10 +
    'uniform vec2 ssaoNearFar;'#13#10 +
    'uniform float ssaoCap;'#13#10 +
    'uniform float ssaoMultiplier;'#13#10 +
    'uniform float ssaoRange;'#13#10 +
    'uniform float ssaoDepthTolerance;'#13#10 +
    'uniform vec3 ssaoColor;'#13#10 +
    'float getDepth(vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));'#13#10 +
    '}'#13#10 +
    'vec2 ssaoRand(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));'#13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));'#13#10 +
    '   return vec2(noisex, noisey)*0.007;'#13#10 +
    '}'#13#10 +
    'float ssaoDepth(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNearFar.x));'#13#10 +
    '}'#13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)'#13#10 +
    '{'#13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));'#13#10 +
    '   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;'#13#10 +
    '}'#13#10 +
    'float ssao()'#13#10 +
    '{'#13#10 +
    '   float depth=ssaoDepth(gl_TexCoord[3].st);'#13#10 +
    '   float aspect=viewPort.x/viewPort.y;'#13#10 +
    '   vec2 noise=ssaoRand(gl_TexCoord[3].st);'#13#10 +
    '   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));'#13#10 +
    '   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));'#13#10 +
    '   float pw, ph, ao, s, d;'#13#10 +
    '   for (int i=-RINGS; i<RINGS; i+=1)'#13#10 +
    '   {'#13#10 +
    '      for (int j=-SAMPLES; j<SAMPLES; j+=1)'#13#10 +
    '      {'#13#10 +
    '         float step=PI*2.0/float(SAMPLES*i);'#13#10 +
    '         pw=(cos(float(j)*step)*float(i));'#13#10 +
    '         ph=(sin(float(j)*step)*float(i))*aspect;'#13#10 +
    '         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));'#13#10 +
    '         ao+=ssaoCompareDepths(depth, d);'#13#10 +
    '         s+=1.0;'#13#10 +
    '      }'#13#10 +
    '   }'#13#10 +
    '   ao/=s;'#13#10 +
    '   ao=1.0-ao;'#13#10 +
    '   return ao;'#13#10 +
    '}'#13#10 +
    'vec4 fxaa(in sampler2D buf, in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   const float FXAA_SUBPIX_SHIFT=0.0;'#13#10 +
    '   const float FXAA_EDGE_SENS=1.0/64.0;'#13#10 +
    '   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);'#13#10 +
    '   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));'#13#10 +
    '   vec2 c_nw=coord_zw;'#13#10 +
    '   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);'#13#10 +
    '   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);'#13#10 +
    '   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);'#13#10 +
    '   float d_nw=getDepth(c_nw);'#13#10 +
    '   float d_ne=getDepth(c_ne);'#13#10 +
    '   float d_sw=getDepth(c_sw);'#13#10 +
    '   float d_se=getDepth(c_se);'#13#10 +
    '   float d_m =getDepth(coord);'#13#10 +
    '   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;'#13#10 +
    '   float d_diff=d_m-d_av;'#13#10 +
    '   if (d_diff<FXAA_EDGE_SENS)'#13#10 +
    '   {'#13#10 +
    '      return texture2D(buf, coord);'#13#10 +
    '   }'#13#10 +
    '   const float FXAA_SPAN_MAX   = 8.0;'#13#10 +
    '   const float FXAA_REDUCE_MUL = 0.0;'#13#10 +
    '   const float FXAA_REDUCE_MIN = 1.0/128.0;'#13#10 +
    '   vec3  luma=vec3(0.299, 0.587, 0.114);'#13#10 +
    '   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);'#13#10 +
    '   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);'#13#10 +
    '   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);'#13#10 +
    '   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);'#13#10 +
    '   float luma_m =dot(texture2D(buf, coord).xyz, luma);'#13#10 +
    '   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));'#13#10 +
    '   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));'#13#10 +
    '   vec2 dir;'#13#10 +
    '   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));'#13#10 +
    '   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));'#13#10 +
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);'#13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);'#13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirmin))/viewPort;'#13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(2.0/3.0-0.5)).xyz);'#13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);'#13#10 +
    '   float luma_b=dot(rgb_b, luma);'#13#10 +
    '   if((luma_b<lumamin)||(luma_b>lumamax))'#13#10 +
    '   {'#13#10 +
    '      return vec4(rgb_a, 1.0);'#13#10 +
    '   }'#13#10 +
    '   else'#13#10 +
    '   {'#13#10 +
    '      return vec4(rgb_b, 1.0);'#13#10 +
    '   }'#13#10 +
    '}'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   float ao=ssao();'#13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);'#13#10 +
    '   if (depth>=focalLength)'#13#10 +
    '   {'#13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);'#13#10 +
    '      color0=mix(color0, color1, bluramount);'#13#10 +
    '   }'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd+color2*mulColor;'#13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;'#13#10 +
    '   gl_FragColor=color0;'#13#10 +
    '}';

  { 0x5CAF24, source slot 37, 6044 bytes }
  ToneSrc37 =
    '#define PI 3.14159265'#13#10 +
    '#define SAMPLES 3'#13#10 +
    '#define RINGS 3'#13#10 +
    '#vendor_ifdef ATI'#13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.0'#13#10 +
    '#vendor_else'#13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.2'#13#10 +
    '#vendor_endif'#13#10 +
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform sampler2D texUnit3;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform float focalLength;'#13#10 +
    'uniform float focalDNear;'#13#10 +
    'uniform float focalDFar;'#13#10 +
    'uniform vec2 viewPort;'#13#10 +
    'uniform float bright;'#13#10 +
    'uniform float saturate;'#13#10 +
    'uniform float contrast;'#13#10 +
    'uniform float avgLumR;'#13#10 +
    'uniform float avgLumG;'#13#10 +
    'uniform float avgLumB;'#13#10 +
    'uniform float afterBlur;'#13#10 +
    'uniform float vignetteInner;'#13#10 +
    'uniform float vignetteOuter;'#13#10 +
    'uniform float vignetteAdjust;'#13#10 +
    'uniform vec2 ssaoNearFar;'#13#10 +
    'uniform float ssaoCap;'#13#10 +
    'uniform float ssaoMultiplier;'#13#10 +
    'uniform float ssaoRange;'#13#10 +
    'uniform float ssaoDepthTolerance;'#13#10 +
    'uniform vec3 ssaoColor;'#13#10 +
    'float vignette(vec2 pos, float inner, float outer)'#13#10 +
    '{'#13#10 +
    '   float r=length(pos);'#13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);'#13#10 +
    '   return r;'#13#10 +
    '}'#13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)'#13#10 +
    '{'#13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);'#13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);'#13#10 +
    '   vec3 brtcolor=color*brt;'#13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));'#13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);'#13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);'#13#10 +
    '   return concolor;'#13#10 +
    '}'#13#10 +
    'float getDepth(vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));'#13#10 +
    '}'#13#10 +
    'vec2 ssaoRand(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));'#13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));'#13#10 +
    '   return vec2(noisex, noisey)*0.007;'#13#10 +
    '}'#13#10 +
    'float ssaoDepth(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNearFar.x));'#13#10 +
    '}'#13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)'#13#10 +
    '{'#13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));'#13#10 +
    '   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;'#13#10 +
    '}'#13#10 +
    'float ssao()'#13#10 +
    '{'#13#10 +
    '   float depth=ssaoDepth(gl_TexCoord[3].st);'#13#10 +
    '   float aspect=viewPort.x/viewPort.y;'#13#10 +
    '   vec2 noise=ssaoRand(gl_TexCoord[3].st);'#13#10 +
    '   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));'#13#10 +
    '   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));'#13#10 +
    '   float pw, ph, ao, s, d;'#13#10 +
    '   for (int i=-RINGS; i<RINGS; i+=1)'#13#10 +
    '   {'#13#10 +
    '      for (int j=-SAMPLES; j<SAMPLES; j+=1)'#13#10 +
    '      {'#13#10 +
    '         float step=PI*2.0/float(SAMPLES*i);'#13#10 +
    '         pw=(cos(float(j)*step)*float(i));'#13#10 +
    '         ph=(sin(float(j)*step)*float(i))*aspect;'#13#10 +
    '         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));'#13#10 +
    '         ao+=ssaoCompareDepths(depth, d);'#13#10 +
    '         s+=1.0;'#13#10 +
    '      }'#13#10 +
    '   }'#13#10 +
    '   ao/=s;'#13#10 +
    '   ao=1.0-ao;'#13#10 +
    '   return ao;'#13#10 +
    '}'#13#10 +
    'vec4 fxaa(in sampler2D buf, in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   const float FXAA_SUBPIX_SHIFT=0.0;'#13#10 +
    '   const float FXAA_EDGE_SENS=1.0/64.0;'#13#10 +
    '   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);'#13#10 +
    '   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));'#13#10 +
    '   vec2 c_nw=coord_zw;'#13#10 +
    '   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);'#13#10 +
    '   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);'#13#10 +
    '   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);'#13#10 +
    '   float d_nw=getDepth(c_nw);'#13#10 +
    '   float d_ne=getDepth(c_ne);'#13#10 +
    '   float d_sw=getDepth(c_sw);'#13#10 +
    '   float d_se=getDepth(c_se);'#13#10 +
    '   float d_m =getDepth(coord);'#13#10 +
    '   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;'#13#10 +
    '   float d_diff=d_m-d_av;'#13#10 +
    '   if (d_diff<FXAA_EDGE_SENS)'#13#10 +
    '   {'#13#10 +
    '      return texture2D(buf, coord);'#13#10 +
    '   }'#13#10 +
    '   const float FXAA_SPAN_MAX   = 8.0;'#13#10 +
    '   const float FXAA_REDUCE_MUL = 0.0;'#13#10 +
    '   const float FXAA_REDUCE_MIN = 1.0/128.0;'#13#10 +
    '   vec3  luma=vec3(0.299, 0.587, 0.114);'#13#10 +
    '   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);'#13#10 +
    '   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);'#13#10 +
    '   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);'#13#10 +
    '   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);'#13#10 +
    '   float luma_m =dot(texture2D(buf, coord).xyz, luma);'#13#10 +
    '   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));'#13#10 +
    '   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));'#13#10 +
    '   vec2 dir;'#13#10 +
    '   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));'#13#10 +
    '   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));'#13#10 +
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);'#13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);'#13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirmin))/viewPort;'#13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(2.0/3.0-0.5)).xyz);'#13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);'#13#10 +
    '   float luma_b=dot(rgb_b, luma);'#13#10 +
    '   if((luma_b<lumamin)||(luma_b>lumamax))'#13#10 +
    '   {'#13#10 +
    '      return vec4(rgb_a, 1.0);'#13#10 +
    '   }'#13#10 +
    '   else'#13#10 +
    '   {'#13#10 +
    '      return vec4(rgb_b, 1.0);'#13#10 +
    '   }'#13#10 +
    '}'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   float ao=ssao();'#13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);'#13#10 +
    '   if (depth>=focalLength)'#13#10 +
    '   {'#13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);'#13#10 +
    '      color0=mix(color0, color1, bluramount);'#13#10 +
    '   }'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;'#13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);'#13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));'#13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;'#13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;'#13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);'#13#10 +
    '   gl_FragColor=color0;'#13#10 +
    '}';

  { 0x5CC700, source slot 38, 5364 bytes }
  ToneSrc38 =
    '#define PI 3.14159265'#13#10 +
    '#define SAMPLES 3'#13#10 +
    '#define RINGS 3'#13#10 +
    '#vendor_ifdef ATI'#13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.0'#13#10 +
    '#vendor_else'#13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.2'#13#10 +
    '#vendor_endif'#13#10 +
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform sampler2D texUnit3;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform float focalLength;'#13#10 +
    'uniform float focalDNear;'#13#10 +
    'uniform float focalDFar;'#13#10 +
    'uniform vec2 viewPort;'#13#10 +
    'uniform sampler2D colorCurveSampler;'#13#10 +
    'uniform float fade;'#13#10 +
    'uniform vec2 ssaoNearFar;'#13#10 +
    'uniform float ssaoCap;'#13#10 +
    'uniform float ssaoMultiplier;'#13#10 +
    'uniform float ssaoRange;'#13#10 +
    'uniform float ssaoDepthTolerance;'#13#10 +
    'uniform vec3 ssaoColor;'#13#10 +
    'float getDepth(vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));'#13#10 +
    '}'#13#10 +
    'vec2 ssaoRand(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));'#13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));'#13#10 +
    '   return vec2(noisex, noisey)*0.007;'#13#10 +
    '}'#13#10 +
    'float ssaoDepth(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNearFar.x));'#13#10 +
    '}'#13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)'#13#10 +
    '{'#13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));'#13#10 +
    '   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;'#13#10 +
    '}'#13#10 +
    'float ssao()'#13#10 +
    '{'#13#10 +
    '   float depth=ssaoDepth(gl_TexCoord[3].st);'#13#10 +
    '   float aspect=viewPort.x/viewPort.y;'#13#10 +
    '   vec2 noise=ssaoRand(gl_TexCoord[3].st);'#13#10 +
    '   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));'#13#10 +
    '   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));'#13#10 +
    '   float pw, ph, ao, s, d;'#13#10 +
    '   for (int i=-RINGS; i<RINGS; i+=1)'#13#10 +
    '   {'#13#10 +
    '      for (int j=-SAMPLES; j<SAMPLES; j+=1)'#13#10 +
    '      {'#13#10 +
    '         float step=PI*2.0/float(SAMPLES*i);'#13#10 +
    '         pw=(cos(float(j)*step)*float(i));'#13#10 +
    '         ph=(sin(float(j)*step)*float(i))*aspect;'#13#10 +
    '         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));'#13#10 +
    '         ao+=ssaoCompareDepths(depth, d);'#13#10 +
    '         s+=1.0;'#13#10 +
    '      }'#13#10 +
    '   }'#13#10 +
    '   ao/=s;'#13#10 +
    '   ao=1.0-ao;'#13#10 +
    '   return ao;'#13#10 +
    '}'#13#10 +
    'vec4 fxaa(in sampler2D buf, in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   const float FXAA_SUBPIX_SHIFT=0.0;'#13#10 +
    '   const float FXAA_EDGE_SENS=1.0/64.0;'#13#10 +
    '   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);'#13#10 +
    '   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));'#13#10 +
    '   vec2 c_nw=coord_zw;'#13#10 +
    '   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);'#13#10 +
    '   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);'#13#10 +
    '   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);'#13#10 +
    '   float d_nw=getDepth(c_nw);'#13#10 +
    '   float d_ne=getDepth(c_ne);'#13#10 +
    '   float d_sw=getDepth(c_sw);'#13#10 +
    '   float d_se=getDepth(c_se);'#13#10 +
    '   float d_m =getDepth(coord);'#13#10 +
    '   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;'#13#10 +
    '   float d_diff=d_m-d_av;'#13#10 +
    '   if (d_diff<FXAA_EDGE_SENS)'#13#10 +
    '   {'#13#10 +
    '      return texture2D(buf, coord);'#13#10 +
    '   }'#13#10 +
    '   const float FXAA_SPAN_MAX   = 8.0;'#13#10 +
    '   const float FXAA_REDUCE_MUL = 0.0;'#13#10 +
    '   const float FXAA_REDUCE_MIN = 1.0/128.0;'#13#10 +
    '   vec3  luma=vec3(0.299, 0.587, 0.114);'#13#10 +
    '   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);'#13#10 +
    '   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);'#13#10 +
    '   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);'#13#10 +
    '   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);'#13#10 +
    '   float luma_m =dot(texture2D(buf, coord).xyz, luma);'#13#10 +
    '   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));'#13#10 +
    '   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));'#13#10 +
    '   vec2 dir;'#13#10 +
    '   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));'#13#10 +
    '   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));'#13#10 +
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);'#13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);'#13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirmin))/viewPort;'#13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(2.0/3.0-0.5)).xyz);'#13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);'#13#10 +
    '   float luma_b=dot(rgb_b, luma);'#13#10 +
    '   if((luma_b<lumamin)||(luma_b>lumamax))'#13#10 +
    '   {'#13#10 +
    '      return vec4(rgb_a, 1.0);'#13#10 +
    '   }'#13#10 +
    '   else'#13#10 +
    '   {'#13#10 +
    '      return vec4(rgb_b, 1.0);'#13#10 +
    '   }'#13#10 +
    '}'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   float ao=ssao();'#13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);'#13#10 +
    '   if (depth>=focalLength)'#13#10 +
    '   {'#13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);'#13#10 +
    '      color0=mix(color0, color1, bluramount);'#13#10 +
    '   }'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd+color2*mulColor;'#13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;'#13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;'#13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;'#13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;'#13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);'#13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);'#13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);'#13#10 +
    '}';

  { 0x5CDC34, source slot 39, 6407 bytes }
  ToneSrc39 =
    '#define PI 3.14159265'#13#10 +
    '#define SAMPLES 3'#13#10 +
    '#define RINGS 3'#13#10 +
    '#vendor_ifdef ATI'#13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.0'#13#10 +
    '#vendor_else'#13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.2'#13#10 +
    '#vendor_endif'#13#10 +
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform sampler2D texUnit1;'#13#10 +
    'uniform sampler2D texUnit2;'#13#10 +
    'uniform sampler2D texUnit3;'#13#10 +
    'uniform float blurOpacity;'#13#10 +
    'uniform float hdrIntencity;'#13#10 +
    'uniform vec4 mulColor;'#13#10 +
    'uniform float brightMax;'#13#10 +
    'uniform float focalLength;'#13#10 +
    'uniform float focalDNear;'#13#10 +
    'uniform float focalDFar;'#13#10 +
    'uniform vec2 viewPort;'#13#10 +
    'uniform float bright;'#13#10 +
    'uniform float saturate;'#13#10 +
    'uniform float contrast;'#13#10 +
    'uniform float avgLumR;'#13#10 +
    'uniform float avgLumG;'#13#10 +
    'uniform float avgLumB;'#13#10 +
    'uniform float afterBlur;'#13#10 +
    'uniform float vignetteInner;'#13#10 +
    'uniform float vignetteOuter;'#13#10 +
    'uniform float vignetteAdjust;'#13#10 +
    'uniform sampler2D colorCurveSampler;'#13#10 +
    'uniform float fade;'#13#10 +
    'uniform vec2 ssaoNearFar;'#13#10 +
    'uniform float ssaoCap;'#13#10 +
    'uniform float ssaoMultiplier;'#13#10 +
    'uniform float ssaoRange;'#13#10 +
    'uniform float ssaoDepthTolerance;'#13#10 +
    'uniform vec3 ssaoColor;'#13#10 +
    'float vignette(vec2 pos, float inner, float outer)'#13#10 +
    '{'#13#10 +
    '   float r=length(pos);'#13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);'#13#10 +
    '   return r;'#13#10 +
    '}'#13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)'#13#10 +
    '{'#13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);'#13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);'#13#10 +
    '   vec3 brtcolor=color*brt;'#13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));'#13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);'#13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);'#13#10 +
    '   return concolor;'#13#10 +
    '}'#13#10 +
    'float getDepth(vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));'#13#10 +
    '}'#13#10 +
    'vec2 ssaoRand(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));'#13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));'#13#10 +
    '   return vec2(noisex, noisey)*0.007;'#13#10 +
    '}'#13#10 +
    'float ssaoDepth(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNearFar.x));'#13#10 +
    '}'#13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)'#13#10 +
    '{'#13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));'#13#10 +
    '   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;'#13#10 +
    '}'#13#10 +
    'float ssao()'#13#10 +
    '{'#13#10 +
    '   float depth=ssaoDepth(gl_TexCoord[3].st);'#13#10 +
    '   float aspect=viewPort.x/viewPort.y;'#13#10 +
    '   vec2 noise=ssaoRand(gl_TexCoord[3].st);'#13#10 +
    '   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));'#13#10 +
    '   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));'#13#10 +
    '   float pw, ph, ao, s, d;'#13#10 +
    '   for (int i=-RINGS; i<RINGS; i+=1)'#13#10 +
    '   {'#13#10 +
    '      for (int j=-SAMPLES; j<SAMPLES; j+=1)'#13#10 +
    '      {'#13#10 +
    '         float step=PI*2.0/float(SAMPLES*i);'#13#10 +
    '         pw=(cos(float(j)*step)*float(i));'#13#10 +
    '         ph=(sin(float(j)*step)*float(i))*aspect;'#13#10 +
    '         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));'#13#10 +
    '         ao+=ssaoCompareDepths(depth, d);'#13#10 +
    '         s+=1.0;'#13#10 +
    '      }'#13#10 +
    '   }'#13#10 +
    '   ao/=s;'#13#10 +
    '   ao=1.0-ao;'#13#10 +
    '   return ao;'#13#10 +
    '}'#13#10 +
    'vec4 fxaa(in sampler2D buf, in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   const float FXAA_SUBPIX_SHIFT=0.0;'#13#10 +
    '   const float FXAA_EDGE_SENS=1.0/64.0;'#13#10 +
    '   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);'#13#10 +
    '   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));'#13#10 +
    '   vec2 c_nw=coord_zw;'#13#10 +
    '   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);'#13#10 +
    '   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);'#13#10 +
    '   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);'#13#10 +
    '   float d_nw=getDepth(c_nw);'#13#10 +
    '   float d_ne=getDepth(c_ne);'#13#10 +
    '   float d_sw=getDepth(c_sw);'#13#10 +
    '   float d_se=getDepth(c_se);'#13#10 +
    '   float d_m =getDepth(coord);'#13#10 +
    '   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;'#13#10 +
    '   float d_diff=d_m-d_av;'#13#10 +
    '   if (d_diff<FXAA_EDGE_SENS)'#13#10 +
    '   {'#13#10 +
    '      return texture2D(buf, coord);'#13#10 +
    '   }'#13#10 +
    '   const float FXAA_SPAN_MAX   = 8.0;'#13#10 +
    '   const float FXAA_REDUCE_MUL = 0.0;'#13#10 +
    '   const float FXAA_REDUCE_MIN = 1.0/128.0;'#13#10 +
    '   vec3  luma=vec3(0.299, 0.587, 0.114);'#13#10 +
    '   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);'#13#10 +
    '   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);'#13#10 +
    '   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);'#13#10 +
    '   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);'#13#10 +
    '   float luma_m =dot(texture2D(buf, coord).xyz, luma);'#13#10 +
    '   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));'#13#10 +
    '   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));'#13#10 +
    '   vec2 dir;'#13#10 +
    '   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));'#13#10 +
    '   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));'#13#10 +
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);'#13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);'#13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirmin))/viewPort;'#13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(2.0/3.0-0.5)).xyz);'#13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);'#13#10 +
    '   float luma_b=dot(rgb_b, luma);'#13#10 +
    '   if((luma_b<lumamin)||(luma_b>lumamax))'#13#10 +
    '   {'#13#10 +
    '      return vec4(rgb_a, 1.0);'#13#10 +
    '   }'#13#10 +
    '   else'#13#10 +
    '   {'#13#10 +
    '      return vec4(rgb_b, 1.0);'#13#10 +
    '   }'#13#10 +
    '}'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);'#13#10 +
    '   float ao=ssao();'#13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);'#13#10 +
    '   if (depth>=focalLength)'#13#10 +
    '   {'#13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);'#13#10 +
    '      color0=mix(color0, color1, bluramount);'#13#10 +
    '   }'#13#10 +
    '   color0+=color1*blurOpacity;'#13#10 +
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);'#13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;'#13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);'#13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));'#13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;'#13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;'#13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);'#13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;'#13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;'#13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;'#13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);'#13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);'#13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);'#13#10 +
    '}';

  ToneBuiltIn: array[0..2 * ToneProgramCount - 1] of String = (
    ToneSrc0,
    ToneSrc1,
    ToneSrc2,
    ToneSrc3,
    ToneSrc4,
    ToneSrc5,
    ToneSrc6,
    ToneSrc7,
    ToneSrc8,
    ToneSrc9,
    ToneSrc10,
    ToneSrc11,
    ToneSrc12,
    ToneSrc13,
    ToneSrc14,
    ToneSrc15,
    ToneSrc16,
    ToneSrc17,
    ToneSrc18,
    ToneSrc19,
    ToneSrc20,
    ToneSrc21,
    ToneSrc22,
    ToneSrc23,
    ToneSrc24,
    ToneSrc25,
    ToneSrc26,
    ToneSrc27,
    ToneSrc28,
    ToneSrc29,
    ToneSrc30,
    ToneSrc31,
    ToneSrc32,
    ToneSrc33,
    ToneSrc34,
    ToneSrc35,
    ToneSrc36,
    ToneSrc37,
    ToneSrc38,
    ToneSrc39);

{ 0x5BDC1C }
constructor TXPHDRToneMapShader.Create(AOwner: TComponent);
var
  I: Integer;
begin
  inherited Create(AOwner);
  FShaderStyle := ssReplace;
  FEnabled := True;
  for I := 0 to ToneProgramCount - 1 do
    FPrograms[I] := nil;
  for I := 0 to 2 * ToneProgramCount - 1 do
    FFiles[I] := '';
  for I := 0 to 2 * ToneProgramCount - 1 do
    FSources[I] := '';
  FBlurOpacity := 0.4;
  FHDRIntencity := 0.7;
  FMulColor := XYZWHmgVector;
  FBrightMax := 0.7;
  FFocalLength := 128;
  FFocalDNear := 256;
  FFocalDFar := 256;
  FBright := 1;
  FSaturate := 1;
  FContrast := 1;
  FAvgLumR := 0.5;
  FAvgLumG := 0.5;
  FAvgLumB := 0.5;
  FAfterBlur := 0;
  FVignetteInner := 2;
  FVignetteOuter := 2;
  FVignetteAdjust := 1;
  FGammaFade := 1;
  FGammaTexture := nil;
  FSSAODepthMul := 0.25;
  FSSAODepthTolerance := 0;
  FSSAOCap := 1;
  FSSAOMultiplier := 500;
  FSSAORange := 20;
  FSSAOToneHDRIntMul := 1.2;
  FSSAOColor := G008F7920;
  FDOFEnabled := True;
  FFeatures := 0;
end;

{ 0x5BE17C }
destructor TXPHDRToneMapShader.Destroy;
begin
  Sub_005D00CC;
  inherited Destroy;
end;

procedure TXPHDRToneMapShader.GetVertexSource(K: Integer; var Source: String);
begin
  if Length(FSources[K]) > 0 then
    Source := FSources[K]
  else
    Source := ToneBuiltIn[K];
end;

procedure TXPHDRToneMapShader.GetFragmentSource(K: Integer; var Source: String);
begin
  if Length(FSources[ToneProgramCount + K]) > 0 then
    Source := FSources[ToneProgramCount + K]
  else
    Source := ToneBuiltIn[ToneProgramCount + K];
end;

{ 0x5CF578 }
procedure TXPHDRToneMapShader.Sub_005CF578(var Prog: TOSWProgramHandle; const VP, FP: String);
var
  Failed: Boolean;
  V, F: String;
begin
  if Prog <> nil then
    Exit;
  Prog := TOSWProgramHandle.CreateAndAllocate(True);
  V := VP;
  F := FP;
  ValueReader.Sub_00848410(V);
  ValueReader.Sub_00848410(F);
  Failed := False;
  try
    Prog.Sub_004C0C9C(TOSWVertexShaderHandle, V, False);
  except
    Failed := True;
  end;
  try
    if not Failed then
      Prog.Sub_004C0C9C(TOSWFragmentShaderHandle, F, False);
  except
    Failed := True;
  end;
  if not Prog.Sub_004C0EB4 or not Prog.Sub_004C0EE8 or Failed then
    ClearGLError;
end;

{ 0x5CF6A4 }
procedure TXPHDRToneMapShader.Sub_005CF6A4(var Prog: TOSWProgramHandle);
begin
  if Prog <> nil then
    Prog.Destroy;
  Prog := nil;
end;

procedure TXPHDRToneMapShader.BuildProgram(K: Integer);
var
  FP, VP: String;
begin
  if FPrograms[K] = nil then
  begin
    GetFragmentSource(K, FP);
    GetVertexSource(K, VP);
    Sub_005CF578(FPrograms[K], VP, FP);
  end;
end;

procedure TXPHDRToneMapShader.FreeProgram(K: Integer);
begin
  Sub_005CF6A4(FPrograms[K]);
end;

{ 0x5D0038 }
procedure TXPHDRToneMapShader.Sub_005D0038;
var
  K: Integer;
begin
  for K := 0 to ToneProgramCount - 1 do
    BuildProgram(K);
end;

{ 0x5D00CC }
procedure TXPHDRToneMapShader.Sub_005D00CC;
var
  K: Integer;
begin
  for K := 0 to ToneProgramCount - 1 do
    FreeProgram(K);
end;

{ Program index of the current feature set (the selection of 0x5D0160 / 0x5D031C) }
function ToneProgramIndex(S: TXPHDRToneMapShader): Integer;
var
  Base: Integer;
begin
  if S.FDOFEnabled then
  begin
    if ((S.FFeatures and 4) <> 0) and ((S.FFeatures and 8) <> 0) then
      Base := 16
    else if (S.FFeatures and 4) <> 0 then
      Base := 8
    else if (S.FFeatures and 8) <> 0 then
      Base := 12
    else
      Base := 4;
  end
  else
    Base := 0;
  if ((S.FFeatures and 1) <> 0) and ((S.FFeatures and 2) <> 0) then
    Result := Base + 3
  else if (S.FFeatures and 1) <> 0 then
    Result := Base + 1
  else if (S.FFeatures and 2) <> 0 then
    Result := Base + 2
  else
    Result := Base;
end;

{ 0x5D0160 }
function TXPHDRToneMapShader.Sub_005D0160: TOSWProgramHandle;
begin
  Result := FPrograms[ToneProgramIndex(Self)];
end;

{ 0x5D031C }
function TXPHDRToneMapShader.Sub_005D031C: TOSWProgramHandle;
var
  K: Integer;
begin
  K := ToneProgramIndex(Self);
  if FPrograms[K] = nil then
    Sub_005D0038;
  Result := FPrograms[K];
end;

{ 0x5D0610 }
function TXPHDRToneMapShader.Sub_005D0610: Boolean;
begin
  Result := GL_ARB_shader_objects and GL_ARB_fragment_shader and GL_ARB_vertex_shader;
end;

{ 0x5D0634 }
function TXPHDRToneMapShader.Sub_005D0634: Boolean;
begin
  Result := Sub_005D0610 and FEnabled;
end;

{ 0x5D0650 }
function TXPHDRToneMapShader.Sub_005D0650: Boolean;
begin
  Result := Sub_005D0610 and FDOFEnabled;
end;

{ 0x5D0670 }
procedure TXPHDRToneMapShader.Sub_005D0670(Value: Boolean);
begin
  if Value then
    FDOFEnabled := True
  else
    FDOFEnabled := False;
end;

{ 0x5D0684 }
function TXPHDRToneMapShader.Sub_005D0684: Boolean;
begin
  Result := Sub_005D0610 and ((FFeatures and 1) <> 0);
end;

{ 0x5D06A4 }
procedure TXPHDRToneMapShader.Sub_005D06A4(Value: Boolean);
begin
  if Value then
    FFeatures := FFeatures or 1
  else
    FFeatures := FFeatures and $FE;
end;

{ 0x5D06C0 }
function TXPHDRToneMapShader.Sub_005D06C0: Boolean;
begin
  Result := Sub_005D0610 and ((FFeatures and 2) <> 0);
end;

{ 0x5D06E0 }
procedure TXPHDRToneMapShader.Sub_005D06E0(Value: Boolean);
begin
  if Value then
    FFeatures := FFeatures or 2
  else
    FFeatures := FFeatures and $FD;
end;

{ 0x5D06FC }
function TXPHDRToneMapShader.Sub_005D06FC: Boolean;
begin
  Result := Sub_005D0610 and ((FFeatures and 4) <> 0);
end;

{ 0x5D071C }
procedure TXPHDRToneMapShader.Sub_005D071C(Value: Boolean);
begin
  if Value then
    FFeatures := FFeatures or 4
  else
    FFeatures := FFeatures and $FB;
end;

{ 0x5D0738 }
function TXPHDRToneMapShader.Sub_005D0738: Boolean;
begin
  Result := Sub_005D0610 and ((FFeatures and 8) <> 0);
end;

{ 0x5D0758 }
procedure TXPHDRToneMapShader.Sub_005D0758(Value: Boolean);
begin
  if Value then
    FFeatures := FFeatures or 8
  else
    FFeatures := FFeatures and $F7;
end;

{ 0x5D0774: slot 15 }
procedure TXPHDRToneMapShader.DoApply(var rci: TRenderContextInfo; Sender: TObject);
var
  P: TOSWProgramHandle;
  Scene: TOSWScene;
  V2: TOSWUniformVector2;
begin
  if not Sub_005D0634 then
    Exit;
  P := Sub_005D031C;
  P.Sub_004C0F5C;
  P.Sub_004C0FB8('texUnit0', 0);
  P.Sub_004C0FB8('texUnit1', 1);
  P.Sub_004C0FB8('texUnit2', 2);
  P.Sub_004C0F90('blurOpacity', FBlurOpacity);
  P.Sub_004C0F90('hdrIntencity', FHDRIntencity);
  P.Sub_004C102C('mulColor', FMulColor);
  P.Sub_004C0F90('brightMax', FBrightMax);
  if (FFeatures and 1) <> 0 then
  begin
    P.Sub_004C0F90('bright', FBright);
    P.Sub_004C0F90('saturate', FSaturate);
    P.Sub_004C0F90('contrast', FContrast);
    P.Sub_004C0F90('avgLumR', FAvgLumR);
    P.Sub_004C0F90('avgLumG', FAvgLumG);
    P.Sub_004C0F90('avgLumB', FAvgLumB);
    P.Sub_004C0F90('afterBlur', FAfterBlur);
    P.Sub_004C0F90('vignetteInner', FVignetteInner);
    P.Sub_004C0F90('vignetteOuter', FVignetteOuter);
    P.Sub_004C0F90('vignetteAdjust', FVignetteAdjust);
  end;
  if FDOFEnabled then
  begin
    P.Sub_004C0FB8('texUnit3', 3);
    P.Sub_004C0F90('focalLength', FFocalLength);
    P.Sub_004C0F90('focalDNear', FFocalDNear);
    P.Sub_004C0F90('focalDFar', FFocalDFar);
    if Sub_005D06FC then
    begin
      Scene := TOSWScene(rci.scene);
      if (Scene <> nil) and (Scene.FCurrentGLCamera <> nil) then
      begin
        V2[0] := Scene.FCurrentGLCamera.Sub_004CE9D0;
        V2[1] := TOSWScene(rci.scene).FCurrentGLCamera.Sub_004CE9B4 * FSSAODepthMul;
      end
      else
      begin
        V2[0] := 0;
        V2[1] := rci.rcci.farClippingDistance * FSSAODepthMul;
      end;
      P.Sub_004C0FDC('ssaoNearFar', V2);
      P.Sub_004C0F90('ssaoCap', FSSAOCap);
      P.Sub_004C0F90('ssaoMultiplier', FSSAOMultiplier);
      P.Sub_004C0F90('ssaoRange', FSSAORange);
      P.Sub_004C0F90('ssaoDepthTolerance', FSSAODepthTolerance);
      P.Sub_004C1004('ssaoColor', FSSAOColor);
      P.Sub_004C0F90('hdrIntencity', FHDRIntencity * FSSAOToneHDRIntMul);
    end;
    if Sub_005D0738 or Sub_005D06FC then
    begin
      V2[0] := rci.viewPortSize.cx;
      V2[1] := rci.viewPortSize.cy;
      P.Sub_004C0FDC('viewPort', V2);
    end;
  end;
  if (FFeatures and 2) <> 0 then
  begin
    P.Sub_004C0FB8('colorCurveSampler', 4);
    P.Sub_004C0F90('fade', FGammaFade);
  end;
end;

{ 0x5D0D04: slot 16 }
function TXPHDRToneMapShader.DoUnApply(var rci: TRenderContextInfo): Boolean;
begin
  Result := False;
  Sub_005D0160.Sub_004C0F6C;
end;

{ 0x5D0D1C }
procedure TXPHDRToneMapShader.Sub_005D0D1C;
var
  I: Integer;
begin
  for I := 0 to 2 * ToneProgramCount - 1 do
    FSources[I] := OSWUtils.Sub_0089A764(FFiles[I]);
end;

initialization
  { 0x5D1228: unit init counter only }

finalization
  { 0x5D11F8: nothing }

end.

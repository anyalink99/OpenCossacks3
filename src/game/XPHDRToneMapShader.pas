unit XPHDRToneMapShader;

interface

uses OSWVectorTypes, Classes, OSWState, OSWTexture, OSWContext, OSWOpenGL, OSWXOpenGL, OSWGeometry, OSWScene;

type
  TToneVariant = (
    tvTone, tvToneCont, tvToneGamma, tvToneContGamma, tvToneDOF, tvToneDOFCont, tvToneDOFGamma,
    tvToneDOFContGamma, tvToneDOFSSAO, tvToneDOFContSSAO, tvToneDOFGammaSSAO, tvToneDOFContGammaSSAO,
    tvToneDOFFXAA, tvToneDOFContFXAA, tvToneDOFGammaFXAA, tvToneDOFContGammaFXAA, tvToneDOFSSAOFXAA,
    tvToneDOFContSSAOFXAA, tvToneDOFGammaSSAOFXAA, tvToneDOFContGammaSSAOFXAA); // @size $01
  TXToneMapMode = (tphdrmTone, tphdrmToneDof); // @size $01
  TXToneMapEffect = (tphdreContrast, tphdreGamma, tphdreSSAO, tphdreFXAA); // @size $01
  TXToneMapEffects = set of TXToneMapEffect; // @size $01

  TToneUniformLocations = record
    ProgramHandle: Integer;
    TexUnit0: Integer;
    TexUnit1: Integer;
    TexUnit2: Integer;
    TexUnit3: Integer;
    BlurOpacity: Integer;
    HdrIntencity: Integer;
    MulColor: Integer;
    BrightMax: Integer;
    Bright: Integer;
    Saturate: Integer;
    Contrast: Integer;
    AvgLumR: Integer;
    AvgLumG: Integer;
    AvgLumB: Integer;
    AfterBlur: Integer;
    VignetteInner: Integer;
    VignetteOuter: Integer;
    VignetteAdjust: Integer;
    FocalLength: Integer;
    FocalDNear: Integer;
    FocalDFar: Integer;
    SsaoNearFar: Integer;
    SsaoCap: Integer;
    SsaoMultiplier: Integer;
    SsaoRange: Integer;
    SsaoDepthTolerance: Integer;
    SsaoColor: Integer;
    ViewPort: Integer;
    ColorCurveSampler: Integer;
    Fade: Integer;
  end;

  TXPHDRToneMapShader = class(TOSWShader) // @size $25C
  public
    FEnabled: Boolean; // @offset $48
    FPrograms: array[TToneVariant] of TOSWProgramHandle; // @offset $4C
    FToneVertexFile: AnsiString; // @offset $9C
    FToneContVertexFile: AnsiString; // @offset $A0
    FToneGammaVertexFile: AnsiString; // @offset $A4
    FToneContGammaVertexFile: AnsiString; // @offset $A8
    FToneDOFVertexFile: AnsiString; // @offset $AC
    FToneDOFContVertexFile: AnsiString; // @offset $B0
    FToneDOFGammaVertexFile: AnsiString; // @offset $B4
    FToneDOFContGammaVertexFile: AnsiString; // @offset $B8
    FToneDOFSSAOVertexFile: AnsiString; // @offset $BC
    FToneDOFContSSAOVertexFile: AnsiString; // @offset $C0
    FToneDOFGammaSSAOVertexFile: AnsiString; // @offset $C4
    FToneDOFContGammaSSAOVertexFile: AnsiString; // @offset $C8
    FToneDOFFXAAVertexFile: AnsiString; // @offset $CC
    FToneDOFContFXAAVertexFile: AnsiString; // @offset $D0
    FToneDOFGammaFXAAVertexFile: AnsiString; // @offset $D4
    FToneDOFContGammaFXAAVertexFile: AnsiString; // @offset $D8
    FToneDOFSSAOFXAAVertexFile: AnsiString; // @offset $DC
    FToneDOFContSSAOFXAAVertexFile: AnsiString; // @offset $E0
    FToneDOFGammaSSAOFXAAVertexFile: AnsiString; // @offset $E4
    FToneDOFContGammaSSAOFXAAVertexFile: AnsiString; // @offset $E8
    FToneFragmentFile: AnsiString; // @offset $EC
    FToneContFragmentFile: AnsiString; // @offset $F0
    FToneGammaFragmentFile: AnsiString; // @offset $F4
    FToneContGammaFragmentFile: AnsiString; // @offset $F8
    FToneDOFFragmentFile: AnsiString; // @offset $FC
    FToneDOFContFragmentFile: AnsiString; // @offset $100
    FToneDOFGammaFragmentFile: AnsiString; // @offset $104
    FToneDOFContGammaFragmentFile: AnsiString; // @offset $108
    FToneDOFSSAOFragmentFile: AnsiString; // @offset $10C
    FToneDOFContSSAOFragmentFile: AnsiString; // @offset $110
    FToneDOFGammaSSAOFragmentFile: AnsiString; // @offset $114
    FToneDOFContGammaSSAOFragmentFile: AnsiString; // @offset $118
    FToneDOFFXAAFragmentFile: AnsiString; // @offset $11C
    FToneDOFContFXAAFragmentFile: AnsiString; // @offset $120
    FToneDOFGammaFXAAFragmentFile: AnsiString; // @offset $124
    FToneDOFContGammaFXAAFragmentFile: AnsiString; // @offset $128
    FToneDOFSSAOFXAAFragmentFile: AnsiString; // @offset $12C
    FToneDOFContSSAOFXAAFragmentFile: AnsiString; // @offset $130
    FToneDOFGammaSSAOFXAAFragmentFile: AnsiString; // @offset $134
    FToneDOFContGammaSSAOFXAAFragmentFile: AnsiString; // @offset $138
    FToneVertexSource: AnsiString; // @offset $13C
    FToneContVertexSource: AnsiString; // @offset $140
    FToneGammaVertexSource: AnsiString; // @offset $144
    FToneContGammaVertexSource: AnsiString; // @offset $148
    FToneDOFVertexSource: AnsiString; // @offset $14C
    FToneDOFContVertexSource: AnsiString; // @offset $150
    FToneDOFGammaVertexSource: AnsiString; // @offset $154
    FToneDOFContGammaVertexSource: AnsiString; // @offset $158
    FToneDOFSSAOVertexSource: AnsiString; // @offset $15C
    FToneDOFContSSAOVertexSource: AnsiString; // @offset $160
    FToneDOFGammaSSAOVertexSource: AnsiString; // @offset $164
    FToneDOFContGammaSSAOVertexSource: AnsiString; // @offset $168
    FToneDOFFXAAVertexSource: AnsiString; // @offset $16C
    FToneDOFContFXAAVertexSource: AnsiString; // @offset $170
    FToneDOFGammaFXAAVertexSource: AnsiString; // @offset $174
    FToneDOFContGammaFXAAVertexSource: AnsiString; // @offset $178
    FToneDOFSSAOFXAAVertexSource: AnsiString; // @offset $17C
    FToneDOFContSSAOFXAAVertexSource: AnsiString; // @offset $180
    FToneDOFGammaSSAOFXAAVertexSource: AnsiString; // @offset $184
    FToneDOFContGammaSSAOFXAAVertexSource: AnsiString; // @offset $188
    FToneFragmentSource: AnsiString; // @offset $18C
    FToneContFragmentSource: AnsiString; // @offset $190
    FToneGammaFragmentSource: AnsiString; // @offset $194
    FToneContGammaFragmentSource: AnsiString; // @offset $198
    FToneDOFFragmentSource: AnsiString; // @offset $19C
    FToneDOFContFragmentSource: AnsiString; // @offset $1A0
    FToneDOFGammaFragmentSource: AnsiString; // @offset $1A4
    FToneDOFContGammaFragmentSource: AnsiString; // @offset $1A8
    FToneDOFSSAOFragmentSource: AnsiString; // @offset $1AC
    FToneDOFContSSAOFragmentSource: AnsiString; // @offset $1B0
    FToneDOFGammaSSAOFragmentSource: AnsiString; // @offset $1B4
    FToneDOFContGammaSSAOFragmentSource: AnsiString; // @offset $1B8
    FToneDOFFXAAFragmentSource: AnsiString; // @offset $1BC
    FToneDOFContFXAAFragmentSource: AnsiString; // @offset $1C0
    FToneDOFGammaFXAAFragmentSource: AnsiString; // @offset $1C4
    FToneDOFContGammaFXAAFragmentSource: AnsiString; // @offset $1C8
    FToneDOFSSAOFXAAFragmentSource: AnsiString; // @offset $1CC
    FToneDOFContSSAOFXAAFragmentSource: AnsiString; // @offset $1D0
    FToneDOFGammaSSAOFXAAFragmentSource: AnsiString; // @offset $1D4
    FToneDOFContGammaSSAOFXAAFragmentSource: AnsiString; // @offset $1D8
    FBlurOpacity: Single; // @offset $1DC
    FHDRIntensity: Single; // @offset $1E0
    FMulColor: TVector4f; // @offset $1E4
    FBrightMax: Single; // @offset $1F4
    FFocalLength: Single; // @offset $1F8
    FFocalDNear: Single; // @offset $1FC
    FFocalDFar: Single; // @offset $200
    FBright: Single; // @offset $204
    FSaturate: Single; // @offset $208
    FContrast: Single; // @offset $20C
    FAvgLumR: Single; // @offset $210
    FAvgLumG: Single; // @offset $214
    FAvgLumB: Single; // @offset $218
    FAfterBlur: Single; // @offset $21C
    FVignetteInner: Single; // @offset $220
    FVignetteOuter: Single; // @offset $224
    FVignetteAdjust: Single; // @offset $228
    FGammaFade: Single; // @offset $22C
    FGammaTexture: TOSWLibMaterial; // @offset $230
    FSSAODepthMul: Single; // @offset $234
    FSSAODepthTolerance: Single; // @offset $238
    FSSAOCap: Single; // @offset $23C
    FSSAOMultiplier: Single; // @offset $240
    FSSAORange: Single; // @offset $244
    FSSAOToneHDRIntMul: Single; // @offset $248
    FSSAOColor: TVector3f; // @offset $24C
    FToneMapMode: TXToneMapMode; // @offset $258
    FFeatures: TXToneMapEffects; // @offset $259
    function GenerateCurrentVP: AnsiString; // @unbound
    function GenerateCurrentFP: AnsiString; // @unbound
    function GenerateVPTone: AnsiString; // @addr $5BE1A8
    function GenerateFPTone: AnsiString; // @addr $5BF568
    procedure CreateToneProgram; // @addr $5CF6BC
    procedure DestroyToneProgram; // @addr $5CF728
    function GenerateVPToneCont: AnsiString; // @addr $5BE288
    function GenerateFPToneCont: AnsiString; // @addr $5BF7C4
    procedure CreateToneContProgram; // @addr $5CF734
    procedure DestroyToneContProgram; // @addr $5CF7A0
    function GenerateVPToneGamma: AnsiString; // @addr $5BE368
    function GenerateFPToneGamma: AnsiString; // @addr $5BFE34
    procedure CreateToneGammaProgram; // @addr $5CF7AC
    procedure DestroyToneGammaProgram; // @addr $5CF818
    function GenerateVPToneContGamma: AnsiString; // @addr $5BE448
    function GenerateFPToneContGamma: AnsiString; // @addr $5C01FC
    procedure CreateToneContGammaProgram; // @addr $5CF824
    procedure DestroyToneContGammaProgram; // @addr $5CF890
    function GenerateVPToneDOF: AnsiString; // @addr $5BE528
    function GenerateFPToneDOF: AnsiString; // @addr $5C09D8
    procedure CreateToneDOFProgram; // @addr $5CF89C
    procedure DestroyToneDOFProgram; // @addr $5CF908
    function GenerateVPToneDOFCont: AnsiString; // @addr $5BE62C
    function GenerateFPToneDOFCont: AnsiString; // @addr $5C0DFC
    procedure CreateToneDOFContProgram; // @addr $5CF914
    procedure DestroyToneDOFContProgram; // @addr $5CF980
    function GenerateVPToneDOFGamma: AnsiString; // @addr $5BE730
    function GenerateFPToneDOFGamma: AnsiString; // @addr $5C1630
    procedure CreateToneDOFGammaProgram; // @addr $5CF98C
    procedure DestroyToneDOFGammaProgram; // @addr $5CF9F8
    function GenerateVPToneDOFContGamma: AnsiString; // @addr $5BE834
    function GenerateFPToneDOFContGamma: AnsiString; // @addr $5C1BBC
    procedure CreateToneDOFContGammaProgram; // @addr $5CFA04
    procedure DestroyToneDOFContGammaProgram; // @addr $5CFA70
    function GenerateVPToneDOFSSAO: AnsiString; // @addr $5BE938
    function GenerateFPToneDOFSSAO: AnsiString; // @addr $5C255C
    procedure CreateToneDOFSSAOProgram; // @addr $5CFA7C
    procedure DestroyToneDOFSSAOProgram; // @addr $5CFAE8
    function GenerateVPToneDOFContSSAO: AnsiString; // @addr $5BEA3C
    function GenerateFPToneDOFContSSAO: AnsiString; // @addr $5C30B8
    procedure CreateToneDOFContSSAOProgram; // @addr $5CFAF4
    procedure DestroyToneDOFContSSAOProgram; // @addr $5CFB60
    function GenerateVPToneDOFGammaSSAO: AnsiString; // @addr $5BEB40
    function GenerateFPToneDOFGammaSSAO: AnsiString; // @addr $5C4028
    procedure CreateToneDOFGammaSSAOProgram; // @addr $5CFB6C
    procedure DestroyToneDOFGammaSSAOProgram; // @addr $5CFBD8
    function GenerateVPToneDOFContGammaSSAO: AnsiString; // @addr $5BEC44
    function GenerateFPToneDOFContGammaSSAO: AnsiString; // @addr $5C4CF0
    procedure CreateToneDOFContGammaSSAOProgram; // @addr $5CFBE4
    procedure DestroyToneDOFContGammaSSAOProgram; // @addr $5CFC50
    function GenerateVPToneDOFFXAA: AnsiString; // @addr $5BED48
    function GenerateFPToneDOFFXAA: AnsiString; // @addr $5C5DCC
    procedure CreateToneDOFFXAAProgram; // @addr $5CFC5C
    procedure DestroyToneDOFFXAAProgram; // @addr $5CFCC8
    function GenerateVPToneDOFContFXAA: AnsiString; // @addr $5BEE4C
    function GenerateFPToneDOFContFXAA: AnsiString; // @addr $5C6A70
    procedure CreateToneDOFContFXAAProgram; // @addr $5CFCD4
    procedure DestroyToneDOFContFXAAProgram; // @addr $5CFD44
    function GenerateVPToneDOFGammaFXAA: AnsiString; // @addr $5BEF50
    function GenerateFPToneDOFGammaFXAA: AnsiString; // @addr $5C7B28
    procedure CreateToneDOFGammaFXAAProgram; // @addr $5CFD50
    procedure DestroyToneDOFGammaFXAAProgram; // @addr $5CFDC0
    function GenerateVPToneDOFContGammaFXAA: AnsiString; // @addr $5BF054
    function GenerateFPToneDOFContGammaFXAA: AnsiString; // @addr $5C8938
    procedure CreateToneDOFContGammaFXAAProgram; // @addr $5CFDCC
    procedure DestroyToneDOFContGammaFXAAProgram; // @addr $5CFE3C
    function GenerateVPToneDOFSSAOFXAA: AnsiString; // @addr $5BF158
    function GenerateFPToneDOFSSAOFXAA: AnsiString; // @addr $5C9B5C
    procedure CreateToneDOFSSAOFXAAProgram; // @addr $5CFE48
    procedure DestroyToneDOFSSAOFXAAProgram; // @addr $5CFEB8
    function GenerateVPToneDOFContSSAOFXAA: AnsiString; // @addr $5BF25C
    function GenerateFPToneDOFContSSAOFXAA: AnsiString; // @addr $5CAF24
    procedure CreateToneDOFContSSAOFXAAProgram; // @addr $5CFEC4
    procedure DestroyToneDOFContSSAOFXAAProgram; // @addr $5CFF34
    function GenerateVPToneDOFGammaSSAOFXAA: AnsiString; // @addr $5BF360
    function GenerateFPToneDOFGammaSSAOFXAA: AnsiString; // @addr $5CC700
    procedure CreateToneDOFGammaSSAOFXAAProgram; // @addr $5CFF40
    procedure DestroyToneDOFGammaSSAOFXAAProgram; // @addr $5CFFB0
    function GenerateVPToneDOFContGammaSSAOFXAA: AnsiString; // @addr $5BF464
    function GenerateFPToneDOFContGammaSSAOFXAA: AnsiString; // @addr $5CDC34
    procedure CreateToneDOFContGammaSSAOFXAAProgram; // @addr $5CFFBC
    procedure DestroyToneDOFContGammaSSAOFXAAProgram; // @addr $5D002C
    procedure CreateProgram(var ProgramHandle: TOSWProgramHandle; const VertexSource, FragmentSource: AnsiString); // @addr $5CF578
    procedure DestroyProgram(var ProgramHandle: TOSWProgramHandle); // @addr $5CF6A4
    procedure CreatePrograms; // @addr $5D0038
    procedure DestroyPrograms; // @addr $5D00CC
    destructor Destroy; override; // @addr $5BE17C
    procedure LoadProgramsFromFiles; // @addr $5D0D1C
    function GetSupport: Boolean; // @addr $5D0610
    function GetEnable: Boolean; // @addr $5D0634
    function GetDOFEnable: Boolean; // @addr $5D0650
    procedure SetDOFEnable(Value: Boolean); // @addr $5D0670
    function GetContrEnable: Boolean; // @addr $5D0684
    procedure SetContEnable(Value: Boolean); // @addr $5D06A4
    function GetGammaEnable: Boolean; // @addr $5D06C0
    procedure SetGammaEnable(Value: Boolean); // @addr $5D06E0
    function GetSSAOEnable: Boolean; // @addr $5D06FC
    procedure SetSSAOEnable(Value: Boolean); // @addr $5D071C
    function GetFXAAEnable: Boolean; // @addr $5D0738
    procedure SetFXAAEnable(Value: Boolean); // @addr $5D0758
    function GetProgCurrent: TOSWProgramHandle; // @addr $5D0160
    function GetOrCreateProgCurr: TOSWProgramHandle; // @addr $5D031C
    constructor Create(AOwner: TComponent); override; // @addr $5BDC1C @slot $2C
    function DoUnApply(var Context: TRenderContextInfo): Boolean; override; // @addr $5D0D04 @slot $40
    procedure DoApply(var Context: TRenderContextInfo; Sender: TObject); override; // @addr $5D0774 @slot $3C
    procedure PushUniform; override;
    procedure PopUniform; override;
    function GetAttribLocation(const Name: AnsiString): Integer; override;
    function GetUniformLocation(const Name: AnsiString): Integer; override;
  private
    FUniformLocations: array[TToneVariant] of TToneUniformLocations;
    FActiveProgram: TOSWProgramHandle;
    function GetCurrentVariant: TToneVariant;
    procedure CacheUniformLocations(Variant: TToneVariant; Handle: TOSWProgramHandle);
  end;

const
  cDefSSAOColor: TVector3f = (0, 0.1, 0.2); // @addr $8F7920 @indirect $8FCB74

implementation

uses XMisc, OSWUtils;

const
  DefaultToneVertex =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  DefaultToneFragment =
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

  DefaultToneContFragment =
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

  DefaultToneGammaFragment =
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

  DefaultToneContGammaFragment =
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

  DefaultToneDOFVertex =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;'#13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;'#13#10 +
    '   gl_TexCoord[3]=gl_MultiTexCoord3;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  DefaultToneDOFFragment =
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
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDF' + 'ar-1.0));'#13#10 +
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

  DefaultToneDOFContFragment =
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
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDF' + 'ar-1.0));'#13#10 +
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

  DefaultToneDOFGammaFragment =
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
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDF' + 'ar-1.0));'#13#10 +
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

  DefaultToneDOFContGammaFragment =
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
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDF' + 'ar-1.0));'#13#10 +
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

  DefaultToneDOFSSAOFragment =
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
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDF' + 'ar-1.0));'#13#10 +
    '}'#13#10 +
    'vec2 ssaoRand(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));'#13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));'#13#10 +
    '   return vec2(noisex, noisey)*0.007;'#13#10 +
    '}'#13#10 +
    'float ssaoDepth(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar' + '.y-ssaoNearFar.x));'#13#10 +
    '}'#13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)'#13#10 +
    '{'#13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.' + '0, 1.0));'#13#10 +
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
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0' + ');'#13#10 +
    '   color0*=yd+color2*mulColor;'#13#10 +
    '   float ao=ssao();'#13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;'#13#10 +
    '   gl_FragColor=color0;'#13#10 +
    '}';

  DefaultToneDOFContSSAOFragment =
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
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDF' + 'ar-1.0));'#13#10 +
    '}'#13#10 +
    'vec2 ssaoRand(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));'#13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));'#13#10 +
    '   return vec2(noisex, noisey)*0.007;'#13#10 +
    '}'#13#10 +
    'float ssaoDepth(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar' + '.y-ssaoNearFar.x));'#13#10 +
    '}'#13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)'#13#10 +
    '{'#13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.' + '0, 1.0));'#13#10 +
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
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0' + ');'#13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;'#13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);'#13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));'#13#10 +
    '   float ao=ssao();'#13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;'#13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;'#13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);'#13#10 +
    '   gl_FragColor=color0;'#13#10 +
    '}';

  DefaultToneDOFGammaSSAOFragment =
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
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDF' + 'ar-1.0));'#13#10 +
    '}'#13#10 +
    'vec2 ssaoRand(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));'#13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));'#13#10 +
    '   return vec2(noisex, noisey)*0.007;'#13#10 +
    '}'#13#10 +
    'float ssaoDepth(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar' + '.y-ssaoNearFar.x));'#13#10 +
    '}'#13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)'#13#10 +
    '{'#13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.' + '0, 1.0));'#13#10 +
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
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0' + ');'#13#10 +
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

  DefaultToneDOFContGammaSSAOFragment =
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
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDF' + 'ar-1.0));'#13#10 +
    '}'#13#10 +
    'vec2 ssaoRand(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));'#13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));'#13#10 +
    '   return vec2(noisex, noisey)*0.007;'#13#10 +
    '}'#13#10 +
    'float ssaoDepth(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar' + '.y-ssaoNearFar.x));'#13#10 +
    '}'#13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)'#13#10 +
    '{'#13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.' + '0, 1.0));'#13#10 +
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
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0' + ');'#13#10 +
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

  DefaultToneDOFFXAAFragment =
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
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDF' + 'ar-1.0));'#13#10 +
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
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDU' + 'CE_MIN);'#13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);'#13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), d' + 'ir*rcpdirmin))/viewPort;'#13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coo' + 'rd.xy+dir*(2.0/3.0-0.5)).xyz);'#13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+te' + 'xture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);'#13#10 +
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

  DefaultToneDOFContFXAAFragment =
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
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDF' + 'ar-1.0));'#13#10 +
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
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDU' + 'CE_MIN);'#13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);'#13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), d' + 'ir*rcpdirmin))/viewPort;'#13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coo' + 'rd.xy+dir*(2.0/3.0-0.5)).xyz);'#13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+te' + 'xture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);'#13#10 +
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

  DefaultToneDOFGammaFXAAFragment =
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
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDF' + 'ar-1.0));'#13#10 +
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
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDU' + 'CE_MIN);'#13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);'#13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), d' + 'ir*rcpdirmin))/viewPort;'#13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coo' + 'rd.xy+dir*(2.0/3.0-0.5)).xyz);'#13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+te' + 'xture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);'#13#10 +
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

  DefaultToneDOFContGammaFXAAFragment =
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
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDF' + 'ar-1.0));'#13#10 +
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
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDU' + 'CE_MIN);'#13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);'#13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), d' + 'ir*rcpdirmin))/viewPort;'#13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coo' + 'rd.xy+dir*(2.0/3.0-0.5)).xyz);'#13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+te' + 'xture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);'#13#10 +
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

  DefaultToneDOFSSAOFXAAFragment =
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
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDF' + 'ar-1.0));'#13#10 +
    '}'#13#10 +
    'vec2 ssaoRand(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));'#13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));'#13#10 +
    '   return vec2(noisex, noisey)*0.007;'#13#10 +
    '}'#13#10 +
    'float ssaoDepth(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar' + '.y-ssaoNearFar.x));'#13#10 +
    '}'#13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)'#13#10 +
    '{'#13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.' + '0, 1.0));'#13#10 +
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
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDU' + 'CE_MIN);'#13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);'#13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), d' + 'ir*rcpdirmin))/viewPort;'#13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coo' + 'rd.xy+dir*(2.0/3.0-0.5)).xyz);'#13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+te' + 'xture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);'#13#10 +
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
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0' + ');'#13#10 +
    '   color0*=yd+color2*mulColor;'#13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;'#13#10 +
    '   gl_FragColor=color0;'#13#10 +
    '}';

  DefaultToneDOFContSSAOFXAAFragment =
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
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDF' + 'ar-1.0));'#13#10 +
    '}'#13#10 +
    'vec2 ssaoRand(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));'#13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));'#13#10 +
    '   return vec2(noisex, noisey)*0.007;'#13#10 +
    '}'#13#10 +
    'float ssaoDepth(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar' + '.y-ssaoNearFar.x));'#13#10 +
    '}'#13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)'#13#10 +
    '{'#13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.' + '0, 1.0));'#13#10 +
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
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDU' + 'CE_MIN);'#13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);'#13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), d' + 'ir*rcpdirmin))/viewPort;'#13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coo' + 'rd.xy+dir*(2.0/3.0-0.5)).xyz);'#13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+te' + 'xture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);'#13#10 +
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
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0' + ');'#13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;'#13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);'#13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));'#13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;'#13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;'#13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);'#13#10 +
    '   gl_FragColor=color0;'#13#10 +
    '}';

  DefaultToneDOFGammaSSAOFXAAFragment =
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
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDF' + 'ar-1.0));'#13#10 +
    '}'#13#10 +
    'vec2 ssaoRand(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));'#13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));'#13#10 +
    '   return vec2(noisex, noisey)*0.007;'#13#10 +
    '}'#13#10 +
    'float ssaoDepth(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar' + '.y-ssaoNearFar.x));'#13#10 +
    '}'#13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)'#13#10 +
    '{'#13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.' + '0, 1.0));'#13#10 +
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
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDU' + 'CE_MIN);'#13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);'#13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), d' + 'ir*rcpdirmin))/viewPort;'#13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coo' + 'rd.xy+dir*(2.0/3.0-0.5)).xyz);'#13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+te' + 'xture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);'#13#10 +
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
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0' + ');'#13#10 +
    '   color0*=yd+color2*mulColor;'#13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;'#13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;'#13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;'#13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;'#13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);'#13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);'#13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);'#13#10 +
    '}';

  DefaultToneDOFContGammaSSAOFXAAFragment =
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
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDF' + 'ar-1.0));'#13#10 +
    '}'#13#10 +
    'vec2 ssaoRand(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));'#13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));'#13#10 +
    '   return vec2(noisex, noisey)*0.007;'#13#10 +
    '}'#13#10 +
    'float ssaoDepth(in vec2 coord)'#13#10 +
    '{'#13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar' + '.y-ssaoNearFar.x));'#13#10 +
    '}'#13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)'#13#10 +
    '{'#13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.' + '0, 1.0));'#13#10 +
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
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDU' + 'CE_MIN);'#13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);'#13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), d' + 'ir*rcpdirmin))/viewPort;'#13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coo' + 'rd.xy+dir*(2.0/3.0-0.5)).xyz);'#13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+te' + 'xture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);'#13#10 +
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
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0' + ');'#13#10 +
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

{ @routine $5BDC1C TXPHDRToneMapShader_Create }
constructor TXPHDRToneMapShader.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FShaderStyle := ssReplace;
  FEnabled := True;
  FPrograms[tvTone] := nil;
  FPrograms[tvToneCont] := nil;
  FPrograms[tvToneGamma] := nil;
  FPrograms[tvToneContGamma] := nil;
  FPrograms[tvToneDOF] := nil;
  FPrograms[tvToneDOFCont] := nil;
  FPrograms[tvToneDOFGamma] := nil;
  FPrograms[tvToneDOFContGamma] := nil;
  FPrograms[tvToneDOFSSAO] := nil;
  FPrograms[tvToneDOFContSSAO] := nil;
  FPrograms[tvToneDOFGammaSSAO] := nil;
  FPrograms[tvToneDOFContGammaSSAO] := nil;
  FPrograms[tvToneDOFFXAA] := nil;
  FPrograms[tvToneDOFContFXAA] := nil;
  FPrograms[tvToneDOFGammaFXAA] := nil;
  FPrograms[tvToneDOFContGammaFXAA] := nil;
  FPrograms[tvToneDOFSSAOFXAA] := nil;
  FPrograms[tvToneDOFContSSAOFXAA] := nil;
  FPrograms[tvToneDOFGammaSSAOFXAA] := nil;
  FPrograms[tvToneDOFContGammaSSAOFXAA] := nil;
  FToneVertexFile := '';
  FToneContVertexFile := '';
  FToneGammaVertexFile := '';
  FToneContGammaVertexFile := '';
  FToneDOFVertexFile := '';
  FToneDOFContVertexFile := '';
  FToneDOFGammaVertexFile := '';
  FToneDOFContGammaVertexFile := '';
  FToneDOFSSAOVertexFile := '';
  FToneDOFContSSAOVertexFile := '';
  FToneDOFGammaSSAOVertexFile := '';
  FToneDOFContGammaSSAOVertexFile := '';
  FToneDOFFXAAVertexFile := '';
  FToneDOFContFXAAVertexFile := '';
  FToneDOFGammaFXAAVertexFile := '';
  FToneDOFContGammaFXAAVertexFile := '';
  FToneDOFSSAOFXAAVertexFile := '';
  FToneDOFContSSAOFXAAVertexFile := '';
  FToneDOFGammaSSAOFXAAVertexFile := '';
  FToneDOFContGammaSSAOFXAAVertexFile := '';
  FToneFragmentFile := '';
  FToneContFragmentFile := '';
  FToneGammaFragmentFile := '';
  FToneContGammaFragmentFile := '';
  FToneDOFFragmentFile := '';
  FToneDOFContFragmentFile := '';
  FToneDOFGammaFragmentFile := '';
  FToneDOFContGammaFragmentFile := '';
  FToneDOFSSAOFragmentFile := '';
  FToneDOFContSSAOFragmentFile := '';
  FToneDOFGammaSSAOFragmentFile := '';
  FToneDOFContGammaSSAOFragmentFile := '';
  FToneDOFFXAAFragmentFile := '';
  FToneDOFContFXAAFragmentFile := '';
  FToneDOFGammaFXAAFragmentFile := '';
  FToneDOFContGammaFXAAFragmentFile := '';
  FToneDOFSSAOFXAAFragmentFile := '';
  FToneDOFContSSAOFXAAFragmentFile := '';
  FToneDOFGammaSSAOFXAAFragmentFile := '';
  FToneDOFContGammaSSAOFXAAFragmentFile := '';
  FToneVertexSource := '';
  FToneContVertexSource := '';
  FToneGammaVertexSource := '';
  FToneContGammaVertexSource := '';
  FToneDOFVertexSource := '';
  FToneDOFContVertexSource := '';
  FToneDOFGammaVertexSource := '';
  FToneDOFContGammaVertexSource := '';
  FToneDOFSSAOVertexSource := '';
  FToneDOFContSSAOVertexSource := '';
  FToneDOFGammaSSAOVertexSource := '';
  FToneDOFContGammaSSAOVertexSource := '';
  FToneDOFFXAAVertexSource := '';
  FToneDOFContFXAAVertexSource := '';
  FToneDOFGammaFXAAVertexSource := '';
  FToneDOFContGammaFXAAVertexSource := '';
  FToneDOFSSAOFXAAVertexSource := '';
  FToneDOFContSSAOFXAAVertexSource := '';
  FToneDOFGammaSSAOFXAAVertexSource := '';
  FToneDOFContGammaSSAOFXAAVertexSource := '';
  FToneFragmentSource := '';
  FToneContFragmentSource := '';
  FToneGammaFragmentSource := '';
  FToneContGammaFragmentSource := '';
  FToneDOFFragmentSource := '';
  FToneDOFContFragmentSource := '';
  FToneDOFGammaFragmentSource := '';
  FToneDOFContGammaFragmentSource := '';
  FToneDOFSSAOFragmentSource := '';
  FToneDOFContSSAOFragmentSource := '';
  FToneDOFGammaSSAOFragmentSource := '';
  FToneDOFContGammaSSAOFragmentSource := '';
  FToneDOFFXAAFragmentSource := '';
  FToneDOFContFXAAFragmentSource := '';
  FToneDOFGammaFXAAFragmentSource := '';
  FToneDOFContGammaFXAAFragmentSource := '';
  FToneDOFSSAOFXAAFragmentSource := '';
  FToneDOFContSSAOFXAAFragmentSource := '';
  FToneDOFGammaSSAOFXAAFragmentSource := '';
  FToneDOFContGammaSSAOFXAAFragmentSource := '';
  FBlurOpacity := 0.4;
  FHDRIntensity := 0.7;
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
  FSSAOColor := cDefSSAOColor;
  FToneMapMode := tphdrmToneDof;
  FFeatures := [];
  FillChar(FUniformLocations, SizeOf(FUniformLocations), 0);
  FActiveProgram := nil;
end;
{ @end $5BDC1C }

{ @routine $5BE17C TXPHDRToneMapShader_Destroy }
destructor TXPHDRToneMapShader.Destroy;
begin
  DestroyPrograms;
  inherited Destroy;
end;
{ @end $5BE17C }

{ @routine $5BE1A8 TXPHDRToneMapShader_GenerateVPTone }
function TXPHDRToneMapShader.GenerateVPTone: AnsiString;
begin
  if Length(FToneVertexSource) > 0 then
    Result := FToneVertexSource
  else
    Result := DefaultToneVertex;
end;
{ @end $5BE1A8 }

{ @routine $5BE288 TXPHDRToneMapShader_GenerateVPToneCont }
function TXPHDRToneMapShader.GenerateVPToneCont: AnsiString;
begin
  if Length(FToneContVertexSource) > 0 then
    Result := FToneContVertexSource
  else
    Result := DefaultToneVertex;
end;
{ @end $5BE288 }

{ @routine $5BE368 TXPHDRToneMapShader_GenerateVPToneGamma }
function TXPHDRToneMapShader.GenerateVPToneGamma: AnsiString;
begin
  if Length(FToneGammaVertexSource) > 0 then
    Result := FToneGammaVertexSource
  else
    Result := DefaultToneVertex;
end;
{ @end $5BE368 }

{ @routine $5BE448 TXPHDRToneMapShader_GenerateVPToneContGamma }
function TXPHDRToneMapShader.GenerateVPToneContGamma: AnsiString;
begin
  if Length(FToneContGammaVertexSource) > 0 then
    Result := FToneContGammaVertexSource
  else
    Result := DefaultToneVertex;
end;
{ @end $5BE448 }

{ @routine $5BE528 TXPHDRToneMapShader_GenerateVPToneDOF }
function TXPHDRToneMapShader.GenerateVPToneDOF: AnsiString;
begin
  if Length(FToneDOFVertexSource) > 0 then
    Result := FToneDOFVertexSource
  else
    Result := DefaultToneDOFVertex;
end;
{ @end $5BE528 }

{ @routine $5BE62C TXPHDRToneMapShader_GenerateVPToneDOFCont }
function TXPHDRToneMapShader.GenerateVPToneDOFCont: AnsiString;
begin
  if Length(FToneDOFContVertexSource) > 0 then
    Result := FToneDOFContVertexSource
  else
    Result := DefaultToneDOFVertex;
end;
{ @end $5BE62C }

{ @routine $5BE730 TXPHDRToneMapShader_GenerateVPToneDOFGamma }
function TXPHDRToneMapShader.GenerateVPToneDOFGamma: AnsiString;
begin
  if Length(FToneDOFGammaVertexSource) > 0 then
    Result := FToneDOFGammaVertexSource
  else
    Result := DefaultToneDOFVertex;
end;
{ @end $5BE730 }

{ @routine $5BE834 TXPHDRToneMapShader_GenerateVPToneDOFContGamma }
function TXPHDRToneMapShader.GenerateVPToneDOFContGamma: AnsiString;
begin
  if Length(FToneDOFContGammaVertexSource) > 0 then
    Result := FToneDOFContGammaVertexSource
  else
    Result := DefaultToneDOFVertex;
end;
{ @end $5BE834 }

{ @routine $5BE938 TXPHDRToneMapShader_GenerateVPToneDOFSSAO }
function TXPHDRToneMapShader.GenerateVPToneDOFSSAO: AnsiString;
begin
  if Length(FToneDOFSSAOVertexSource) > 0 then
    Result := FToneDOFSSAOVertexSource
  else
    Result := DefaultToneDOFVertex;
end;
{ @end $5BE938 }

{ @routine $5BEA3C TXPHDRToneMapShader_GenerateVPToneDOFContSSAO }
function TXPHDRToneMapShader.GenerateVPToneDOFContSSAO: AnsiString;
begin
  if Length(FToneDOFContSSAOVertexSource) > 0 then
    Result := FToneDOFContSSAOVertexSource
  else
    Result := DefaultToneDOFVertex;
end;
{ @end $5BEA3C }

{ @routine $5BEB40 TXPHDRToneMapShader_GenerateVPToneDOFGammaSSAO }
function TXPHDRToneMapShader.GenerateVPToneDOFGammaSSAO: AnsiString;
begin
  if Length(FToneDOFGammaSSAOVertexSource) > 0 then
    Result := FToneDOFGammaSSAOVertexSource
  else
    Result := DefaultToneDOFVertex;
end;
{ @end $5BEB40 }

{ @routine $5BEC44 TXPHDRToneMapShader_GenerateVPToneDOFContGammaSSAO }
function TXPHDRToneMapShader.GenerateVPToneDOFContGammaSSAO: AnsiString;
begin
  if Length(FToneDOFContGammaSSAOVertexSource) > 0 then
    Result := FToneDOFContGammaSSAOVertexSource
  else
    Result := DefaultToneDOFVertex;
end;
{ @end $5BEC44 }

{ @routine $5BED48 TXPHDRToneMapShader_GenerateVPToneDOFFXAA }
function TXPHDRToneMapShader.GenerateVPToneDOFFXAA: AnsiString;
begin
  if Length(FToneDOFFXAAVertexSource) > 0 then
    Result := FToneDOFFXAAVertexSource
  else
    Result := DefaultToneDOFVertex;
end;
{ @end $5BED48 }

{ @routine $5BEE4C TXPHDRToneMapShader_GenerateVPToneDOFContFXAA }
function TXPHDRToneMapShader.GenerateVPToneDOFContFXAA: AnsiString;
begin
  if Length(FToneDOFContFXAAVertexSource) > 0 then
    Result := FToneDOFContFXAAVertexSource
  else
    Result := DefaultToneDOFVertex;
end;
{ @end $5BEE4C }

{ @routine $5BEF50 TXPHDRToneMapShader_GenerateVPToneDOFGammaFXAA }
function TXPHDRToneMapShader.GenerateVPToneDOFGammaFXAA: AnsiString;
begin
  if Length(FToneDOFGammaFXAAVertexSource) > 0 then
    Result := FToneDOFGammaFXAAVertexSource
  else
    Result := DefaultToneDOFVertex;
end;
{ @end $5BEF50 }

{ @routine $5BF054 TXPHDRToneMapShader_GenerateVPToneDOFContGammaFXAA }
function TXPHDRToneMapShader.GenerateVPToneDOFContGammaFXAA: AnsiString;
begin
  if Length(FToneDOFContGammaFXAAVertexSource) > 0 then
    Result := FToneDOFContGammaFXAAVertexSource
  else
    Result := DefaultToneDOFVertex;
end;
{ @end $5BF054 }

{ @routine $5BF158 TXPHDRToneMapShader_GenerateVPToneDOFSSAOFXAA }
function TXPHDRToneMapShader.GenerateVPToneDOFSSAOFXAA: AnsiString;
begin
  if Length(FToneDOFSSAOFXAAVertexSource) > 0 then
    Result := FToneDOFSSAOFXAAVertexSource
  else
    Result := DefaultToneDOFVertex;
end;
{ @end $5BF158 }

{ @routine $5BF25C TXPHDRToneMapShader_GenerateVPToneDOFContSSAOFXAA }
function TXPHDRToneMapShader.GenerateVPToneDOFContSSAOFXAA: AnsiString;
begin
  if Length(FToneDOFContSSAOFXAAVertexSource) > 0 then
    Result := FToneDOFContSSAOFXAAVertexSource
  else
    Result := DefaultToneDOFVertex;
end;
{ @end $5BF25C }

{ @routine $5BF360 TXPHDRToneMapShader_GenerateVPToneDOFGammaSSAOFXAA }
function TXPHDRToneMapShader.GenerateVPToneDOFGammaSSAOFXAA: AnsiString;
begin
  if Length(FToneDOFGammaSSAOFXAAVertexSource) > 0 then
    Result := FToneDOFGammaSSAOFXAAVertexSource
  else
    Result := DefaultToneDOFVertex;
end;
{ @end $5BF360 }

{ @routine $5BF464 TXPHDRToneMapShader_GenerateVPToneDOFContGammaSSAOFXAA }
function TXPHDRToneMapShader.GenerateVPToneDOFContGammaSSAOFXAA: AnsiString;
begin
  if Length(FToneDOFContGammaSSAOFXAAVertexSource) > 0 then
    Result := FToneDOFContGammaSSAOFXAAVertexSource
  else
    Result := DefaultToneDOFVertex;
end;
{ @end $5BF464 }

{ @routine $5BF568 TXPHDRToneMapShader_GenerateFPTone }
function TXPHDRToneMapShader.GenerateFPTone: AnsiString;
begin
  if Length(FToneFragmentSource) > 0 then
    Result := FToneFragmentSource
  else
    Result := DefaultToneFragment;
end;
{ @end $5BF568 }

{ @routine $5BF7C4 TXPHDRToneMapShader_GenerateFPToneCont }
function TXPHDRToneMapShader.GenerateFPToneCont: AnsiString;
begin
  if Length(FToneContFragmentSource) > 0 then
    Result := FToneContFragmentSource
  else
    Result := DefaultToneContFragment;
end;
{ @end $5BF7C4 }

{ @routine $5BFE34 TXPHDRToneMapShader_GenerateFPToneGamma }
function TXPHDRToneMapShader.GenerateFPToneGamma: AnsiString;
begin
  if Length(FToneGammaFragmentSource) > 0 then
    Result := FToneGammaFragmentSource
  else
    Result := DefaultToneGammaFragment;
end;
{ @end $5BFE34 }

{ @routine $5C01FC TXPHDRToneMapShader_GenerateFPToneContGamma }
function TXPHDRToneMapShader.GenerateFPToneContGamma: AnsiString;
begin
  if Length(FToneContGammaFragmentSource) > 0 then
    Result := FToneContGammaFragmentSource
  else
    Result := DefaultToneContGammaFragment;
end;
{ @end $5C01FC }

{ @routine $5C09D8 TXPHDRToneMapShader_GenerateFPToneDOF }
function TXPHDRToneMapShader.GenerateFPToneDOF: AnsiString;
begin
  if Length(FToneDOFFragmentSource) > 0 then
    Result := FToneDOFFragmentSource
  else
    Result := DefaultToneDOFFragment;
end;
{ @end $5C09D8 }

{ @routine $5C0DFC TXPHDRToneMapShader_GenerateFPToneDOFCont }
function TXPHDRToneMapShader.GenerateFPToneDOFCont: AnsiString;
begin
  if Length(FToneDOFContFragmentSource) > 0 then
    Result := FToneDOFContFragmentSource
  else
    Result := DefaultToneDOFContFragment;
end;
{ @end $5C0DFC }

{ @routine $5C1630 TXPHDRToneMapShader_GenerateFPToneDOFGamma }
function TXPHDRToneMapShader.GenerateFPToneDOFGamma: AnsiString;
begin
  if Length(FToneDOFGammaFragmentSource) > 0 then
    Result := FToneDOFGammaFragmentSource
  else
    Result := DefaultToneDOFGammaFragment;
end;
{ @end $5C1630 }

{ @routine $5C1BBC TXPHDRToneMapShader_GenerateFPToneDOFContGamma }
function TXPHDRToneMapShader.GenerateFPToneDOFContGamma: AnsiString;
begin
  if Length(FToneDOFContGammaFragmentSource) > 0 then
    Result := FToneDOFContGammaFragmentSource
  else
    Result := DefaultToneDOFContGammaFragment;
end;
{ @end $5C1BBC }

{ @routine $5C255C TXPHDRToneMapShader_GenerateFPToneDOFSSAO }
function TXPHDRToneMapShader.GenerateFPToneDOFSSAO: AnsiString;
begin
  if Length(FToneDOFSSAOFragmentSource) > 0 then
    Result := FToneDOFSSAOFragmentSource
  else
    Result := DefaultToneDOFSSAOFragment;
end;
{ @end $5C255C }

{ @routine $5C30B8 TXPHDRToneMapShader_GenerateFPToneDOFContSSAO }
function TXPHDRToneMapShader.GenerateFPToneDOFContSSAO: AnsiString;
begin
  if Length(FToneDOFContSSAOFragmentSource) > 0 then
    Result := FToneDOFContSSAOFragmentSource
  else
    Result := DefaultToneDOFContSSAOFragment;
end;
{ @end $5C30B8 }

{ @routine $5C4028 TXPHDRToneMapShader_GenerateFPToneDOFGammaSSAO }
function TXPHDRToneMapShader.GenerateFPToneDOFGammaSSAO: AnsiString;
begin
  if Length(FToneDOFGammaSSAOFragmentSource) > 0 then
    Result := FToneDOFGammaSSAOFragmentSource
  else
    Result := DefaultToneDOFGammaSSAOFragment;
end;
{ @end $5C4028 }

{ @routine $5C4CF0 TXPHDRToneMapShader_GenerateFPToneDOFContGammaSSAO }
function TXPHDRToneMapShader.GenerateFPToneDOFContGammaSSAO: AnsiString;
begin
  if Length(FToneDOFContGammaSSAOFragmentSource) > 0 then
    Result := FToneDOFContGammaSSAOFragmentSource
  else
    Result := DefaultToneDOFContGammaSSAOFragment;
end;
{ @end $5C4CF0 }

{ @routine $5C5DCC TXPHDRToneMapShader_GenerateFPToneDOFFXAA }
function TXPHDRToneMapShader.GenerateFPToneDOFFXAA: AnsiString;
begin
  if Length(FToneDOFFXAAFragmentSource) > 0 then
    Result := FToneDOFFXAAFragmentSource
  else
    Result := DefaultToneDOFFXAAFragment;
end;
{ @end $5C5DCC }

{ @routine $5C6A70 TXPHDRToneMapShader_GenerateFPToneDOFContFXAA }
function TXPHDRToneMapShader.GenerateFPToneDOFContFXAA: AnsiString;
begin
  if Length(FToneDOFContFXAAFragmentSource) > 0 then
    Result := FToneDOFContFXAAFragmentSource
  else
    Result := DefaultToneDOFContFXAAFragment;
end;
{ @end $5C6A70 }

{ @routine $5C7B28 TXPHDRToneMapShader_GenerateFPToneDOFGammaFXAA }
function TXPHDRToneMapShader.GenerateFPToneDOFGammaFXAA: AnsiString;
begin
  if Length(FToneDOFGammaFXAAFragmentSource) > 0 then
    Result := FToneDOFGammaFXAAFragmentSource
  else
    Result := DefaultToneDOFGammaFXAAFragment;
end;
{ @end $5C7B28 }

{ @routine $5C8938 TXPHDRToneMapShader_GenerateFPToneDOFContGammaFXAA }
function TXPHDRToneMapShader.GenerateFPToneDOFContGammaFXAA: AnsiString;
begin
  if Length(FToneDOFContGammaFXAAFragmentSource) > 0 then
    Result := FToneDOFContGammaFXAAFragmentSource
  else
    Result := DefaultToneDOFContGammaFXAAFragment;
end;
{ @end $5C8938 }

{ @routine $5C9B5C TXPHDRToneMapShader_GenerateFPToneDOFSSAOFXAA }
function TXPHDRToneMapShader.GenerateFPToneDOFSSAOFXAA: AnsiString;
begin
  if Length(FToneDOFSSAOFXAAFragmentSource) > 0 then
    Result := FToneDOFSSAOFXAAFragmentSource
  else
    Result := DefaultToneDOFSSAOFXAAFragment;
end;
{ @end $5C9B5C }

{ @routine $5CAF24 TXPHDRToneMapShader_GenerateFPToneDOFContSSAOFXAA }
function TXPHDRToneMapShader.GenerateFPToneDOFContSSAOFXAA: AnsiString;
begin
  if Length(FToneDOFContSSAOFXAAFragmentSource) > 0 then
    Result := FToneDOFContSSAOFXAAFragmentSource
  else
    Result := DefaultToneDOFContSSAOFXAAFragment;
end;
{ @end $5CAF24 }

{ @routine $5CC700 TXPHDRToneMapShader_GenerateFPToneDOFGammaSSAOFXAA }
function TXPHDRToneMapShader.GenerateFPToneDOFGammaSSAOFXAA: AnsiString;
begin
  if Length(FToneDOFGammaSSAOFXAAFragmentSource) > 0 then
    Result := FToneDOFGammaSSAOFXAAFragmentSource
  else
    Result := DefaultToneDOFGammaSSAOFXAAFragment;
end;
{ @end $5CC700 }

{ @routine $5CDC34 TXPHDRToneMapShader_GenerateFPToneDOFContGammaSSAOFXAA }
function TXPHDRToneMapShader.GenerateFPToneDOFContGammaSSAOFXAA: AnsiString;
begin
  if Length(FToneDOFContGammaSSAOFXAAFragmentSource) > 0 then
    Result := FToneDOFContGammaSSAOFXAAFragmentSource
  else
    Result := DefaultToneDOFContGammaSSAOFXAAFragment;
end;
{ @end $5CDC34 }

function TXPHDRToneMapShader.GenerateCurrentVP: AnsiString;
begin
  if FToneMapMode = tphdrmToneDof then
  begin
    if (tphdreSSAO in FFeatures) and (tphdreFXAA in FFeatures) then
      if (tphdreContrast in FFeatures) and (tphdreGamma in FFeatures) then
        Result := GenerateVPToneDOFContGammaSSAOFXAA
      else if tphdreContrast in FFeatures then
        Result := GenerateVPToneDOFContSSAOFXAA
      else if tphdreGamma in FFeatures then
        Result := GenerateVPToneDOFGammaSSAOFXAA
      else
        Result := GenerateVPToneDOFSSAOFXAA
    else if tphdreSSAO in FFeatures then
      if (tphdreContrast in FFeatures) and (tphdreGamma in FFeatures) then
        Result := GenerateVPToneDOFContGammaSSAO
      else if tphdreContrast in FFeatures then
        Result := GenerateVPToneDOFContSSAO
      else if tphdreGamma in FFeatures then
        Result := GenerateVPToneDOFGammaSSAO
      else
        Result := GenerateVPToneDOFSSAO
    else if tphdreFXAA in FFeatures then
      if (tphdreContrast in FFeatures) and (tphdreGamma in FFeatures) then
        Result := GenerateVPToneDOFContGammaFXAA
      else if tphdreContrast in FFeatures then
        Result := GenerateVPToneDOFContFXAA
      else if tphdreGamma in FFeatures then
        Result := GenerateVPToneDOFGammaFXAA
      else
        Result := GenerateVPToneDOFFXAA
    else
      if (tphdreContrast in FFeatures) and (tphdreGamma in FFeatures) then
        Result := GenerateVPToneDOFContGamma
      else if tphdreContrast in FFeatures then
        Result := GenerateVPToneDOFCont
      else if tphdreGamma in FFeatures then
        Result := GenerateVPToneDOFGamma
      else
        Result := GenerateVPToneDOF;
  end
  else
  begin
    if (tphdreContrast in FFeatures) and (tphdreGamma in FFeatures) then
      Result := GenerateVPToneContGamma
    else if tphdreContrast in FFeatures then
      Result := GenerateVPToneCont
    else if tphdreGamma in FFeatures then
      Result := GenerateVPToneGamma
    else
      Result := GenerateVPTone;
  end;
end;

function TXPHDRToneMapShader.GenerateCurrentFP: AnsiString;
begin
  if FToneMapMode = tphdrmToneDof then
  begin
    if (tphdreSSAO in FFeatures) and (tphdreFXAA in FFeatures) then
      if (tphdreContrast in FFeatures) and (tphdreGamma in FFeatures) then
        Result := GenerateFPToneDOFContGammaSSAOFXAA
      else if tphdreContrast in FFeatures then
        Result := GenerateFPToneDOFContSSAOFXAA
      else if tphdreGamma in FFeatures then
        Result := GenerateFPToneDOFGammaSSAOFXAA
      else
        Result := GenerateFPToneDOFSSAOFXAA
    else if tphdreSSAO in FFeatures then
      if (tphdreContrast in FFeatures) and (tphdreGamma in FFeatures) then
        Result := GenerateFPToneDOFContGammaSSAO
      else if tphdreContrast in FFeatures then
        Result := GenerateFPToneDOFContSSAO
      else if tphdreGamma in FFeatures then
        Result := GenerateFPToneDOFGammaSSAO
      else
        Result := GenerateFPToneDOFSSAO
    else if tphdreFXAA in FFeatures then
      if (tphdreContrast in FFeatures) and (tphdreGamma in FFeatures) then
        Result := GenerateFPToneDOFContGammaFXAA
      else if tphdreContrast in FFeatures then
        Result := GenerateFPToneDOFContFXAA
      else if tphdreGamma in FFeatures then
        Result := GenerateFPToneDOFGammaFXAA
      else
        Result := GenerateFPToneDOFFXAA
    else
      if (tphdreContrast in FFeatures) and (tphdreGamma in FFeatures) then
        Result := GenerateFPToneDOFContGamma
      else if tphdreContrast in FFeatures then
        Result := GenerateFPToneDOFCont
      else if tphdreGamma in FFeatures then
        Result := GenerateFPToneDOFGamma
      else
        Result := GenerateFPToneDOF;
  end
  else
  begin
    if (tphdreContrast in FFeatures) and (tphdreGamma in FFeatures) then
      Result := GenerateFPToneContGamma
    else if tphdreContrast in FFeatures then
      Result := GenerateFPToneCont
    else if tphdreGamma in FFeatures then
      Result := GenerateFPToneGamma
    else
      Result := GenerateFPTone;
  end;
end;

{ @routine $5CF578 TXPHDRToneMapShader_CreateProgram }
procedure TXPHDRToneMapShader.CreateProgram(var ProgramHandle: TOSWProgramHandle; const VertexSource, FragmentSource: AnsiString);
var
  VertexText, FragmentText: AnsiString;
  Failed: Boolean;
begin
  if ProgramHandle = nil then
  begin
    ProgramHandle := TOSWProgramHandle.CreateAndAllocate(True);
    VertexText := VertexSource;
    FragmentText := FragmentSource;
    ParseVendorGLSLProgram(VertexText);
    ParseVendorGLSLProgram(FragmentText);
    Failed := False;
    try
      ProgramHandle.AddShader(TOSWVertexShaderHandle, VertexText, False);
    except
      Failed := True;
    end;
    try
      if not Failed then
        ProgramHandle.AddShader(TOSWFragmentShaderHandle, FragmentText, False);
    except
      Failed := True;
    end;
    if not ProgramHandle.LinkProgram or not ProgramHandle.ValidateProgram or Failed then
      ClearGLError;
  end;
end;
{ @end $5CF578 }

{ @routine $5CF6A4 TXPHDRToneMapShader_DestroyProgram }
procedure TXPHDRToneMapShader.DestroyProgram(var ProgramHandle: TOSWProgramHandle);
var
  V: TToneVariant;
begin
  if Assigned(ProgramHandle) then
  begin
    if FActiveProgram = ProgramHandle then
      FActiveProgram := nil;
    for V := Low(TToneVariant) to High(TToneVariant) do
      if FPrograms[V] = ProgramHandle then
        FUniformLocations[V].ProgramHandle := 0;
    ProgramHandle.Destroy;
  end;
  ProgramHandle := nil;
end;
{ @end $5CF6A4 }

{ @routine $5CF6BC TXPHDRToneMapShader_CreateToneProgram }
procedure TXPHDRToneMapShader.CreateToneProgram;
begin
  if FPrograms[tvTone] = nil then
    CreateProgram(FPrograms[tvTone], GenerateVPTone, GenerateFPTone);
end;
{ @end $5CF6BC }

{ @routine $5CF728 TXPHDRToneMapShader_DestroyToneProgram }
procedure TXPHDRToneMapShader.DestroyToneProgram;
begin
  DestroyProgram(FPrograms[tvTone]);
end;
{ @end $5CF728 }

{ @routine $5CF734 TXPHDRToneMapShader_CreateToneContProgram }
procedure TXPHDRToneMapShader.CreateToneContProgram;
begin
  if FPrograms[tvToneCont] = nil then
    CreateProgram(FPrograms[tvToneCont], GenerateVPToneCont, GenerateFPToneCont);
end;
{ @end $5CF734 }

{ @routine $5CF7A0 TXPHDRToneMapShader_DestroyToneContProgram }
procedure TXPHDRToneMapShader.DestroyToneContProgram;
begin
  DestroyProgram(FPrograms[tvToneCont]);
end;
{ @end $5CF7A0 }

{ @routine $5CF7AC TXPHDRToneMapShader_CreateToneGammaProgram }
procedure TXPHDRToneMapShader.CreateToneGammaProgram;
begin
  if FPrograms[tvToneGamma] = nil then
    CreateProgram(FPrograms[tvToneGamma], GenerateVPToneGamma, GenerateFPToneGamma);
end;
{ @end $5CF7AC }

{ @routine $5CF818 TXPHDRToneMapShader_DestroyToneGammaProgram }
procedure TXPHDRToneMapShader.DestroyToneGammaProgram;
begin
  DestroyProgram(FPrograms[tvToneGamma]);
end;
{ @end $5CF818 }

{ @routine $5CF824 TXPHDRToneMapShader_CreateToneContGammaProgram }
procedure TXPHDRToneMapShader.CreateToneContGammaProgram;
begin
  if FPrograms[tvToneContGamma] = nil then
    CreateProgram(FPrograms[tvToneContGamma], GenerateVPToneContGamma, GenerateFPToneContGamma);
end;
{ @end $5CF824 }

{ @routine $5CF890 TXPHDRToneMapShader_DestroyToneContGammaProgram }
procedure TXPHDRToneMapShader.DestroyToneContGammaProgram;
begin
  DestroyProgram(FPrograms[tvToneContGamma]);
end;
{ @end $5CF890 }

{ @routine $5CF89C TXPHDRToneMapShader_CreateToneDOFProgram }
procedure TXPHDRToneMapShader.CreateToneDOFProgram;
begin
  if FPrograms[tvToneDOF] = nil then
    CreateProgram(FPrograms[tvToneDOF], GenerateVPToneDOF, GenerateFPToneDOF);
end;
{ @end $5CF89C }

{ @routine $5CF908 TXPHDRToneMapShader_DestroyToneDOFProgram }
procedure TXPHDRToneMapShader.DestroyToneDOFProgram;
begin
  DestroyProgram(FPrograms[tvToneDOF]);
end;
{ @end $5CF908 }

{ @routine $5CF914 TXPHDRToneMapShader_CreateToneDOFContProgram }
procedure TXPHDRToneMapShader.CreateToneDOFContProgram;
begin
  if FPrograms[tvToneDOFCont] = nil then
    CreateProgram(FPrograms[tvToneDOFCont], GenerateVPToneDOFCont, GenerateFPToneDOFCont);
end;
{ @end $5CF914 }

{ @routine $5CF980 TXPHDRToneMapShader_DestroyToneDOFContProgram }
procedure TXPHDRToneMapShader.DestroyToneDOFContProgram;
begin
  DestroyProgram(FPrograms[tvToneDOFCont]);
end;
{ @end $5CF980 }

{ @routine $5CF98C TXPHDRToneMapShader_CreateToneDOFGammaProgram }
procedure TXPHDRToneMapShader.CreateToneDOFGammaProgram;
begin
  if FPrograms[tvToneDOFGamma] = nil then
    CreateProgram(FPrograms[tvToneDOFGamma], GenerateVPToneDOFGamma, GenerateFPToneDOFGamma);
end;
{ @end $5CF98C }

{ @routine $5CF9F8 TXPHDRToneMapShader_DestroyToneDOFGammaProgram }
procedure TXPHDRToneMapShader.DestroyToneDOFGammaProgram;
begin
  DestroyProgram(FPrograms[tvToneDOFGamma]);
end;
{ @end $5CF9F8 }

{ @routine $5CFA04 TXPHDRToneMapShader_CreateToneDOFContGammaProgram }
procedure TXPHDRToneMapShader.CreateToneDOFContGammaProgram;
begin
  if FPrograms[tvToneDOFContGamma] = nil then
    CreateProgram(FPrograms[tvToneDOFContGamma], GenerateVPToneDOFContGamma, GenerateFPToneDOFContGamma);
end;
{ @end $5CFA04 }

{ @routine $5CFA70 TXPHDRToneMapShader_DestroyToneDOFContGammaProgram }
procedure TXPHDRToneMapShader.DestroyToneDOFContGammaProgram;
begin
  DestroyProgram(FPrograms[tvToneDOFContGamma]);
end;
{ @end $5CFA70 }

{ @routine $5CFA7C TXPHDRToneMapShader_CreateToneDOFSSAOProgram }
procedure TXPHDRToneMapShader.CreateToneDOFSSAOProgram;
begin
  if FPrograms[tvToneDOFSSAO] = nil then
    CreateProgram(FPrograms[tvToneDOFSSAO], GenerateVPToneDOFSSAO, GenerateFPToneDOFSSAO);
end;
{ @end $5CFA7C }

{ @routine $5CFAE8 TXPHDRToneMapShader_DestroyToneDOFSSAOProgram }
procedure TXPHDRToneMapShader.DestroyToneDOFSSAOProgram;
begin
  DestroyProgram(FPrograms[tvToneDOFSSAO]);
end;
{ @end $5CFAE8 }

{ @routine $5CFAF4 TXPHDRToneMapShader_CreateToneDOFContSSAOProgram }
procedure TXPHDRToneMapShader.CreateToneDOFContSSAOProgram;
begin
  if FPrograms[tvToneDOFContSSAO] = nil then
    CreateProgram(FPrograms[tvToneDOFContSSAO], GenerateVPToneDOFContSSAO, GenerateFPToneDOFContSSAO);
end;
{ @end $5CFAF4 }

{ @routine $5CFB60 TXPHDRToneMapShader_DestroyToneDOFContSSAOProgram }
procedure TXPHDRToneMapShader.DestroyToneDOFContSSAOProgram;
begin
  DestroyProgram(FPrograms[tvToneDOFContSSAO]);
end;
{ @end $5CFB60 }

{ @routine $5CFB6C TXPHDRToneMapShader_CreateToneDOFGammaSSAOProgram }
procedure TXPHDRToneMapShader.CreateToneDOFGammaSSAOProgram;
begin
  if FPrograms[tvToneDOFGammaSSAO] = nil then
    CreateProgram(FPrograms[tvToneDOFGammaSSAO], GenerateVPToneDOFGammaSSAO, GenerateFPToneDOFGammaSSAO);
end;
{ @end $5CFB6C }

{ @routine $5CFBD8 TXPHDRToneMapShader_DestroyToneDOFGammaSSAOProgram }
procedure TXPHDRToneMapShader.DestroyToneDOFGammaSSAOProgram;
begin
  DestroyProgram(FPrograms[tvToneDOFGammaSSAO]);
end;
{ @end $5CFBD8 }

{ @routine $5CFBE4 TXPHDRToneMapShader_CreateToneDOFContGammaSSAOProgram }
procedure TXPHDRToneMapShader.CreateToneDOFContGammaSSAOProgram;
begin
  if FPrograms[tvToneDOFContGammaSSAO] = nil then
    CreateProgram(FPrograms[tvToneDOFContGammaSSAO], GenerateVPToneDOFContGammaSSAO, GenerateFPToneDOFContGammaSSAO);
end;
{ @end $5CFBE4 }

{ @routine $5CFC50 TXPHDRToneMapShader_DestroyToneDOFContGammaSSAOProgram }
procedure TXPHDRToneMapShader.DestroyToneDOFContGammaSSAOProgram;
begin
  DestroyProgram(FPrograms[tvToneDOFContGammaSSAO]);
end;
{ @end $5CFC50 }

{ @routine $5CFC5C TXPHDRToneMapShader_CreateToneDOFFXAAProgram }
procedure TXPHDRToneMapShader.CreateToneDOFFXAAProgram;
begin
  if FPrograms[tvToneDOFFXAA] = nil then
    CreateProgram(FPrograms[tvToneDOFFXAA], GenerateVPToneDOFFXAA, GenerateFPToneDOFFXAA);
end;
{ @end $5CFC5C }

{ @routine $5CFCC8 TXPHDRToneMapShader_DestroyToneDOFFXAAProgram }
procedure TXPHDRToneMapShader.DestroyToneDOFFXAAProgram;
begin
  DestroyProgram(FPrograms[tvToneDOFFXAA]);
end;
{ @end $5CFCC8 }

{ @routine $5CFCD4 TXPHDRToneMapShader_CreateToneDOFContFXAAProgram }
procedure TXPHDRToneMapShader.CreateToneDOFContFXAAProgram;
begin
  if FPrograms[tvToneDOFContFXAA] = nil then
    CreateProgram(FPrograms[tvToneDOFContFXAA], GenerateVPToneDOFContFXAA, GenerateFPToneDOFContFXAA);
end;
{ @end $5CFCD4 }

{ @routine $5CFD44 TXPHDRToneMapShader_DestroyToneDOFContFXAAProgram }
procedure TXPHDRToneMapShader.DestroyToneDOFContFXAAProgram;
begin
  DestroyProgram(FPrograms[tvToneDOFContFXAA]);
end;
{ @end $5CFD44 }

{ @routine $5CFD50 TXPHDRToneMapShader_CreateToneDOFGammaFXAAProgram }
procedure TXPHDRToneMapShader.CreateToneDOFGammaFXAAProgram;
begin
  if FPrograms[tvToneDOFGammaFXAA] = nil then
    CreateProgram(FPrograms[tvToneDOFGammaFXAA], GenerateVPToneDOFGammaFXAA, GenerateFPToneDOFGammaFXAA);
end;
{ @end $5CFD50 }

{ @routine $5CFDC0 TXPHDRToneMapShader_DestroyToneDOFGammaFXAAProgram }
procedure TXPHDRToneMapShader.DestroyToneDOFGammaFXAAProgram;
begin
  DestroyProgram(FPrograms[tvToneDOFGammaFXAA]);
end;
{ @end $5CFDC0 }

{ @routine $5CFDCC TXPHDRToneMapShader_CreateToneDOFContGammaFXAAProgram }
procedure TXPHDRToneMapShader.CreateToneDOFContGammaFXAAProgram;
begin
  if FPrograms[tvToneDOFContGammaFXAA] = nil then
    CreateProgram(FPrograms[tvToneDOFContGammaFXAA], GenerateVPToneDOFContGammaFXAA, GenerateFPToneDOFContGammaFXAA);
end;
{ @end $5CFDCC }

{ @routine $5CFE3C TXPHDRToneMapShader_DestroyToneDOFContGammaFXAAProgram }
procedure TXPHDRToneMapShader.DestroyToneDOFContGammaFXAAProgram;
begin
  DestroyProgram(FPrograms[tvToneDOFContGammaFXAA]);
end;
{ @end $5CFE3C }

{ @routine $5CFE48 TXPHDRToneMapShader_CreateToneDOFSSAOFXAAProgram }
procedure TXPHDRToneMapShader.CreateToneDOFSSAOFXAAProgram;
begin
  if FPrograms[tvToneDOFSSAOFXAA] = nil then
    CreateProgram(FPrograms[tvToneDOFSSAOFXAA], GenerateVPToneDOFSSAOFXAA, GenerateFPToneDOFSSAOFXAA);
end;
{ @end $5CFE48 }

{ @routine $5CFEB8 TXPHDRToneMapShader_DestroyToneDOFSSAOFXAAProgram }
procedure TXPHDRToneMapShader.DestroyToneDOFSSAOFXAAProgram;
begin
  DestroyProgram(FPrograms[tvToneDOFSSAOFXAA]);
end;
{ @end $5CFEB8 }

{ @routine $5CFEC4 TXPHDRToneMapShader_CreateToneDOFContSSAOFXAAProgram }
procedure TXPHDRToneMapShader.CreateToneDOFContSSAOFXAAProgram;
begin
  if FPrograms[tvToneDOFContSSAOFXAA] = nil then
    CreateProgram(FPrograms[tvToneDOFContSSAOFXAA], GenerateVPToneDOFContSSAOFXAA, GenerateFPToneDOFContSSAOFXAA);
end;
{ @end $5CFEC4 }

{ @routine $5CFF34 TXPHDRToneMapShader_DestroyToneDOFContSSAOFXAAProgram }
procedure TXPHDRToneMapShader.DestroyToneDOFContSSAOFXAAProgram;
begin
  DestroyProgram(FPrograms[tvToneDOFContSSAOFXAA]);
end;
{ @end $5CFF34 }

{ @routine $5CFF40 TXPHDRToneMapShader_CreateToneDOFGammaSSAOFXAAProgram }
procedure TXPHDRToneMapShader.CreateToneDOFGammaSSAOFXAAProgram;
begin
  if FPrograms[tvToneDOFGammaSSAOFXAA] = nil then
    CreateProgram(FPrograms[tvToneDOFGammaSSAOFXAA], GenerateVPToneDOFGammaSSAOFXAA, GenerateFPToneDOFGammaSSAOFXAA);
end;
{ @end $5CFF40 }

{ @routine $5CFFB0 TXPHDRToneMapShader_DestroyToneDOFGammaSSAOFXAAProgram }
procedure TXPHDRToneMapShader.DestroyToneDOFGammaSSAOFXAAProgram;
begin
  DestroyProgram(FPrograms[tvToneDOFGammaSSAOFXAA]);
end;
{ @end $5CFFB0 }

{ @routine $5CFFBC TXPHDRToneMapShader_CreateToneDOFContGammaSSAOFXAAProgram }
procedure TXPHDRToneMapShader.CreateToneDOFContGammaSSAOFXAAProgram;
begin
  if FPrograms[tvToneDOFContGammaSSAOFXAA] = nil then
    CreateProgram(FPrograms[tvToneDOFContGammaSSAOFXAA], GenerateVPToneDOFContGammaSSAOFXAA, GenerateFPToneDOFContGammaSSAOFXAA);
end;
{ @end $5CFFBC }

{ @routine $5D002C TXPHDRToneMapShader_DestroyToneDOFContGammaSSAOFXAAProgram }
procedure TXPHDRToneMapShader.DestroyToneDOFContGammaSSAOFXAAProgram;
begin
  DestroyProgram(FPrograms[tvToneDOFContGammaSSAOFXAA]);
end;
{ @end $5D002C }

{ @routine $5D0038 TXPHDRToneMapShader_CreatePrograms }
procedure TXPHDRToneMapShader.CreatePrograms;
begin
  CreateToneProgram;
  CreateToneContProgram;
  CreateToneGammaProgram;
  CreateToneContGammaProgram;
  CreateToneDOFProgram;
  CreateToneDOFContProgram;
  CreateToneDOFGammaProgram;
  CreateToneDOFContGammaProgram;
  CreateToneDOFSSAOProgram;
  CreateToneDOFContSSAOProgram;
  CreateToneDOFGammaSSAOProgram;
  CreateToneDOFContGammaSSAOProgram;
  CreateToneDOFFXAAProgram;
  CreateToneDOFContFXAAProgram;
  CreateToneDOFGammaFXAAProgram;
  CreateToneDOFContGammaFXAAProgram;
  CreateToneDOFSSAOFXAAProgram;
  CreateToneDOFContSSAOFXAAProgram;
  CreateToneDOFGammaSSAOFXAAProgram;
  CreateToneDOFContGammaSSAOFXAAProgram;
end;
{ @end $5D0038 }

{ @routine $5D00CC TXPHDRToneMapShader_DestroyPrograms }
procedure TXPHDRToneMapShader.DestroyPrograms;
begin
  DestroyToneProgram;
  DestroyToneContProgram;
  DestroyToneGammaProgram;
  DestroyToneContGammaProgram;
  DestroyToneDOFProgram;
  DestroyToneDOFContProgram;
  DestroyToneDOFGammaProgram;
  DestroyToneDOFContGammaProgram;
  DestroyToneDOFSSAOProgram;
  DestroyToneDOFContSSAOProgram;
  DestroyToneDOFGammaSSAOProgram;
  DestroyToneDOFContGammaSSAOProgram;
  DestroyToneDOFFXAAProgram;
  DestroyToneDOFContFXAAProgram;
  DestroyToneDOFGammaFXAAProgram;
  DestroyToneDOFContGammaFXAAProgram;
  DestroyToneDOFSSAOFXAAProgram;
  DestroyToneDOFContSSAOFXAAProgram;
  DestroyToneDOFGammaSSAOFXAAProgram;
  DestroyToneDOFContGammaSSAOFXAAProgram;
end;
{ @end $5D00CC }

function TXPHDRToneMapShader.GetCurrentVariant: TToneVariant;
begin
  if FToneMapMode = tphdrmToneDof then
  begin
    if (tphdreSSAO in FFeatures) and (tphdreFXAA in FFeatures) then
      if (tphdreContrast in FFeatures) and (tphdreGamma in FFeatures) then
        Result := tvToneDOFContGammaSSAOFXAA
      else if tphdreContrast in FFeatures then
        Result := tvToneDOFContSSAOFXAA
      else if tphdreGamma in FFeatures then
        Result := tvToneDOFGammaSSAOFXAA
      else
        Result := tvToneDOFSSAOFXAA
    else if tphdreSSAO in FFeatures then
      if (tphdreContrast in FFeatures) and (tphdreGamma in FFeatures) then
        Result := tvToneDOFContGammaSSAO
      else if tphdreContrast in FFeatures then
        Result := tvToneDOFContSSAO
      else if tphdreGamma in FFeatures then
        Result := tvToneDOFGammaSSAO
      else
        Result := tvToneDOFSSAO
    else if tphdreFXAA in FFeatures then
      if (tphdreContrast in FFeatures) and (tphdreGamma in FFeatures) then
        Result := tvToneDOFContGammaFXAA
      else if tphdreContrast in FFeatures then
        Result := tvToneDOFContFXAA
      else if tphdreGamma in FFeatures then
        Result := tvToneDOFGammaFXAA
      else
        Result := tvToneDOFFXAA
    else
      if (tphdreContrast in FFeatures) and (tphdreGamma in FFeatures) then
        Result := tvToneDOFContGamma
      else if tphdreContrast in FFeatures then
        Result := tvToneDOFCont
      else if tphdreGamma in FFeatures then
        Result := tvToneDOFGamma
      else
        Result := tvToneDOF;
  end
  else
  begin
    if (tphdreContrast in FFeatures) and (tphdreGamma in FFeatures) then
      Result := tvToneContGamma
    else if tphdreContrast in FFeatures then
      Result := tvToneCont
    else if tphdreGamma in FFeatures then
      Result := tvToneGamma
    else
      Result := tvTone;
  end;
end;

procedure TXPHDRToneMapShader.CacheUniformLocations(Variant: TToneVariant; Handle: TOSWProgramHandle);
begin
  with FUniformLocations[Variant] do
  begin
    TexUnit0 := Handle.GetUniformLocation('texUnit0');
    TexUnit1 := Handle.GetUniformLocation('texUnit1');
    TexUnit2 := Handle.GetUniformLocation('texUnit2');
    TexUnit3 := Handle.GetUniformLocation('texUnit3');
    BlurOpacity := Handle.GetUniformLocation('blurOpacity');
    HdrIntencity := Handle.GetUniformLocation('hdrIntencity');
    MulColor := Handle.GetUniformLocation('mulColor');
    BrightMax := Handle.GetUniformLocation('brightMax');
    Bright := Handle.GetUniformLocation('bright');
    Saturate := Handle.GetUniformLocation('saturate');
    Contrast := Handle.GetUniformLocation('contrast');
    AvgLumR := Handle.GetUniformLocation('avgLumR');
    AvgLumG := Handle.GetUniformLocation('avgLumG');
    AvgLumB := Handle.GetUniformLocation('avgLumB');
    AfterBlur := Handle.GetUniformLocation('afterBlur');
    VignetteInner := Handle.GetUniformLocation('vignetteInner');
    VignetteOuter := Handle.GetUniformLocation('vignetteOuter');
    VignetteAdjust := Handle.GetUniformLocation('vignetteAdjust');
    FocalLength := Handle.GetUniformLocation('focalLength');
    FocalDNear := Handle.GetUniformLocation('focalDNear');
    FocalDFar := Handle.GetUniformLocation('focalDFar');
    SsaoNearFar := Handle.GetUniformLocation('ssaoNearFar');
    SsaoCap := Handle.GetUniformLocation('ssaoCap');
    SsaoMultiplier := Handle.GetUniformLocation('ssaoMultiplier');
    SsaoRange := Handle.GetUniformLocation('ssaoRange');
    SsaoDepthTolerance := Handle.GetUniformLocation('ssaoDepthTolerance');
    SsaoColor := Handle.GetUniformLocation('ssaoColor');
    ViewPort := Handle.GetUniformLocation('viewPort');
    ColorCurveSampler := Handle.GetUniformLocation('colorCurveSampler');
    Fade := Handle.GetUniformLocation('fade');
    ProgramHandle := Handle.Handle;
  end;
end;

{ @routine $5D0160 TXPHDRToneMapShader_GetProgCurrent }
function TXPHDRToneMapShader.GetProgCurrent: TOSWProgramHandle;
begin
  Result := FPrograms[GetCurrentVariant];
end;
{ @end $5D0160 }

{ @routine $5D031C TXPHDRToneMapShader_GetOrCreateProgCurr }
function TXPHDRToneMapShader.GetOrCreateProgCurr: TOSWProgramHandle;
var
  Variant: TToneVariant;
begin
  Variant := GetCurrentVariant;
  if FPrograms[Variant] = nil then
    case Variant of
      tvTone: CreateToneProgram;
      tvToneCont: CreateToneContProgram;
      tvToneGamma: CreateToneGammaProgram;
      tvToneContGamma: CreateToneContGammaProgram;
      tvToneDOF: CreateToneDOFProgram;
      tvToneDOFCont: CreateToneDOFContProgram;
      tvToneDOFGamma: CreateToneDOFGammaProgram;
      tvToneDOFContGamma: CreateToneDOFContGammaProgram;
      tvToneDOFSSAO: CreateToneDOFSSAOProgram;
      tvToneDOFContSSAO: CreateToneDOFContSSAOProgram;
      tvToneDOFGammaSSAO: CreateToneDOFGammaSSAOProgram;
      tvToneDOFContGammaSSAO: CreateToneDOFContGammaSSAOProgram;
      tvToneDOFFXAA: CreateToneDOFFXAAProgram;
      tvToneDOFContFXAA: CreateToneDOFContFXAAProgram;
      tvToneDOFGammaFXAA: CreateToneDOFGammaFXAAProgram;
      tvToneDOFContGammaFXAA: CreateToneDOFContGammaFXAAProgram;
      tvToneDOFSSAOFXAA: CreateToneDOFSSAOFXAAProgram;
      tvToneDOFContSSAOFXAA: CreateToneDOFContSSAOFXAAProgram;
      tvToneDOFGammaSSAOFXAA: CreateToneDOFGammaSSAOFXAAProgram;
      tvToneDOFContGammaSSAOFXAA: CreateToneDOFContGammaSSAOFXAAProgram;
    end;
  Result := FPrograms[Variant];
end;
{ @end $5D031C }

{ @routine $5D0610 TXPHDRToneMapShader_GetSupport }
function TXPHDRToneMapShader.GetSupport: Boolean;
begin
  Result := GL_ARB_shader_objects and GL_ARB_fragment_shader and GL_ARB_vertex_shader;
end;
{ @end $5D0610 }

{ @routine $5D0634 TXPHDRToneMapShader_GetEnable }
function TXPHDRToneMapShader.GetEnable: Boolean;
begin
  Result := GetSupport and FEnabled;
end;
{ @end $5D0634 }

{ @routine $5D0650 TXPHDRToneMapShader_GetDOFEnable }
function TXPHDRToneMapShader.GetDOFEnable: Boolean;
begin
  Result := GetSupport and (FToneMapMode = tphdrmToneDof);
end;
{ @end $5D0650 }

{ @routine $5D0670 TXPHDRToneMapShader_SetDOFEnable }
procedure TXPHDRToneMapShader.SetDOFEnable(Value: Boolean);
begin
  if Value then FToneMapMode := tphdrmToneDof else FToneMapMode := tphdrmTone;
end;
{ @end $5D0670 }

{ @routine $5D0684 TXPHDRToneMapShader_GetContrEnable }
function TXPHDRToneMapShader.GetContrEnable: Boolean;
begin
  Result := GetSupport and (tphdreContrast in FFeatures);
end;
{ @end $5D0684 }

{ @routine $5D06A4 TXPHDRToneMapShader_SetContEnable }
procedure TXPHDRToneMapShader.SetContEnable(Value: Boolean);
begin
  if Value then Include(FFeatures, tphdreContrast) else Exclude(FFeatures, tphdreContrast);
end;
{ @end $5D06A4 }

{ @routine $5D06C0 TXPHDRToneMapShader_GetGammaEnable }
function TXPHDRToneMapShader.GetGammaEnable: Boolean;
begin
  Result := GetSupport and (tphdreGamma in FFeatures);
end;
{ @end $5D06C0 }

{ @routine $5D06E0 TXPHDRToneMapShader_SetGammaEnable }
procedure TXPHDRToneMapShader.SetGammaEnable(Value: Boolean);
begin
  if Value then Include(FFeatures, tphdreGamma) else Exclude(FFeatures, tphdreGamma);
end;
{ @end $5D06E0 }

{ @routine $5D06FC TXPHDRToneMapShader_GetSSAOEnable }
function TXPHDRToneMapShader.GetSSAOEnable: Boolean;
begin
  Result := GetSupport and (tphdreSSAO in FFeatures);
end;
{ @end $5D06FC }

{ @routine $5D071C TXPHDRToneMapShader_SetSSAOEnable }
procedure TXPHDRToneMapShader.SetSSAOEnable(Value: Boolean);
begin
  if Value then Include(FFeatures, tphdreSSAO) else Exclude(FFeatures, tphdreSSAO);
end;
{ @end $5D071C }

{ @routine $5D0738 TXPHDRToneMapShader_GetFXAAEnable }
function TXPHDRToneMapShader.GetFXAAEnable: Boolean;
begin
  Result := GetSupport and (tphdreFXAA in FFeatures);
end;
{ @end $5D0738 }

{ @routine $5D0758 TXPHDRToneMapShader_SetFXAAEnable }
procedure TXPHDRToneMapShader.SetFXAAEnable(Value: Boolean);
begin
  if Value then Include(FFeatures, tphdreFXAA) else Exclude(FFeatures, tphdreFXAA);
end;
{ @end $5D0758 }

{ @routine $5D0774 TXPHDRToneMapShader_DoApply }
procedure TXPHDRToneMapShader.DoApply(var Context: TRenderContextInfo; Sender: TObject);
var
  Variant: TToneVariant;
  Handle: TOSWProgramHandle;
  UseSSAO: Boolean;
begin
  FActiveProgram := nil;
  if GetEnable then
  begin
    Variant := GetCurrentVariant;
    Handle := GetOrCreateProgCurr;
    if (Handle = nil) or (Handle.Handle = 0) then Exit;
    FActiveProgram := Handle;
    Handle.UseProgramObject;
    if FUniformLocations[Variant].ProgramHandle <> Handle.Handle then
      CacheUniformLocations(Variant, Handle);
    with FUniformLocations[Variant] do
    begin
      if TexUnit0 >= 0 then Handle.SetUniformL1i(TexUnit0, 0);
      if TexUnit1 >= 0 then Handle.SetUniformL1i(TexUnit1, 1);
      if TexUnit2 >= 0 then Handle.SetUniformL1i(TexUnit2, 2);
      if BlurOpacity >= 0 then Handle.SetUniformL1f(BlurOpacity, FBlurOpacity);
      UseSSAO := (FToneMapMode = tphdrmToneDof) and GetSSAOEnable;
      if HdrIntencity >= 0 then
      begin
        if UseSSAO then
          Handle.SetUniformL1f(HdrIntencity, FHDRIntensity * FSSAOToneHDRIntMul)
        else
          Handle.SetUniformL1f(HdrIntencity, FHDRIntensity);
      end;
      if MulColor >= 0 then Handle.SetUniformL4f(MulColor, FMulColor);
      if BrightMax >= 0 then Handle.SetUniformL1f(BrightMax, FBrightMax);
      if tphdreContrast in FFeatures then
      begin
        if Bright >= 0 then Handle.SetUniformL1f(Bright, FBright);
        if Saturate >= 0 then Handle.SetUniformL1f(Saturate, FSaturate);
        if Contrast >= 0 then Handle.SetUniformL1f(Contrast, FContrast);
        if AvgLumR >= 0 then Handle.SetUniformL1f(AvgLumR, FAvgLumR);
        if AvgLumG >= 0 then Handle.SetUniformL1f(AvgLumG, FAvgLumG);
        if AvgLumB >= 0 then Handle.SetUniformL1f(AvgLumB, FAvgLumB);
        if AfterBlur >= 0 then Handle.SetUniformL1f(AfterBlur, FAfterBlur);
        if VignetteInner >= 0 then Handle.SetUniformL1f(VignetteInner, FVignetteInner);
        if VignetteOuter >= 0 then Handle.SetUniformL1f(VignetteOuter, FVignetteOuter);
        if VignetteAdjust >= 0 then Handle.SetUniformL1f(VignetteAdjust, FVignetteAdjust);
      end;
      if FToneMapMode = tphdrmToneDof then
      begin
        if TexUnit3 >= 0 then Handle.SetUniformL1i(TexUnit3, 3);
        if FocalLength >= 0 then Handle.SetUniformL1f(FocalLength, FFocalLength);
        if FocalDNear >= 0 then Handle.SetUniformL1f(FocalDNear, FFocalDNear);
        if FocalDFar >= 0 then Handle.SetUniformL1f(FocalDFar, FFocalDFar);
        if UseSSAO then
        begin
          if SsaoNearFar >= 0 then
          begin
            if (Context.Scene <> nil) and (TOSWScene(Context.Scene).CurrentCamera <> nil) then
              Handle.SetUniformL2f(SsaoNearFar, Vector2fMake(TOSWScene(Context.Scene).CurrentCamera.GetZNear,
                TOSWScene(Context.Scene).CurrentCamera.GetZFar * FSSAODepthMul))
            else
              Handle.SetUniformL2f(SsaoNearFar, Vector2fMake(0, Context.Frustum.FarClip * FSSAODepthMul));
          end;
          if SsaoCap >= 0 then Handle.SetUniformL1f(SsaoCap, FSsaoCap);
          if SsaoMultiplier >= 0 then Handle.SetUniformL1f(SsaoMultiplier, FSsaoMultiplier);
          if SsaoRange >= 0 then Handle.SetUniformL1f(SsaoRange, FSsaoRange);
          if SsaoDepthTolerance >= 0 then Handle.SetUniformL1f(SsaoDepthTolerance, FSsaoDepthTolerance);
          if SsaoColor >= 0 then Handle.SetUniformL3f(SsaoColor, FSSAOColor);
        end;
        if (GetFXAAEnable or UseSSAO) and (ViewPort >= 0) then
          Handle.SetUniformL2f(ViewPort, Vector2fMake(Context.ViewportSize.cx, Context.ViewportSize.cy));
      end;
      if tphdreGamma in FFeatures then
      begin
        if ColorCurveSampler >= 0 then Handle.SetUniformL1i(ColorCurveSampler, 4);
        if Fade >= 0 then Handle.SetUniformL1f(Fade, FGammaFade);
      end;
    end;
  end;
end;
{ @end $5D0774 }

{ @routine $5D0D04 TXPHDRToneMapShader_DoUnApply }
function TXPHDRToneMapShader.DoUnApply(var Context: TRenderContextInfo): Boolean;
begin
  Result := False;
  if Assigned(FActiveProgram) then
  begin
    if Assigned(glUseProgramObjectARB) then
      FActiveProgram.EndUseProgramObject;
    FActiveProgram := nil;
  end
  else if GetSupport and Assigned(glUseProgramObjectARB) then
    glUseProgramObjectARB(0);
end;
{ @end $5D0D04 }

procedure TXPHDRToneMapShader.PushUniform;
begin
end;

procedure TXPHDRToneMapShader.PopUniform;
begin
end;

function TXPHDRToneMapShader.GetAttribLocation(const Name: AnsiString): Integer;
var
  Prog: TOSWProgramHandle;
begin
  Prog := GetProgCurrent;
  if Assigned(Prog) and (Prog.Handle <> 0) then
    Result := Prog.GetAttribLocation(Name)
  else
    Result := -1;
end;

function TXPHDRToneMapShader.GetUniformLocation(const Name: AnsiString): Integer;
var
  Prog: TOSWProgramHandle;
begin
  Prog := GetProgCurrent;
  if Assigned(Prog) and (Prog.Handle <> 0) then
    Result := Prog.GetUniformLocation(Name)
  else
    Result := -1;
end;

{ @routine $5D0D1C TXPHDRToneMapShader_LoadProgramsFromFiles }
procedure TXPHDRToneMapShader.LoadProgramsFromFiles;
begin
  FToneVertexSource := LoadStringFromFile(FToneVertexFile);
  FToneContVertexSource := LoadStringFromFile(FToneContVertexFile);
  FToneGammaVertexSource := LoadStringFromFile(FToneGammaVertexFile);
  FToneContGammaVertexSource := LoadStringFromFile(FToneContGammaVertexFile);
  FToneDOFVertexSource := LoadStringFromFile(FToneDOFVertexFile);
  FToneDOFContVertexSource := LoadStringFromFile(FToneDOFContVertexFile);
  FToneDOFGammaVertexSource := LoadStringFromFile(FToneDOFGammaVertexFile);
  FToneDOFContGammaVertexSource := LoadStringFromFile(FToneDOFContGammaVertexFile);
  FToneDOFSSAOVertexSource := LoadStringFromFile(FToneDOFSSAOVertexFile);
  FToneDOFContSSAOVertexSource := LoadStringFromFile(FToneDOFContSSAOVertexFile);
  FToneDOFGammaSSAOVertexSource := LoadStringFromFile(FToneDOFGammaSSAOVertexFile);
  FToneDOFContGammaSSAOVertexSource := LoadStringFromFile(FToneDOFContGammaSSAOVertexFile);
  FToneDOFFXAAVertexSource := LoadStringFromFile(FToneDOFFXAAVertexFile);
  FToneDOFContFXAAVertexSource := LoadStringFromFile(FToneDOFContFXAAVertexFile);
  FToneDOFGammaFXAAVertexSource := LoadStringFromFile(FToneDOFGammaFXAAVertexFile);
  FToneDOFContGammaFXAAVertexSource := LoadStringFromFile(FToneDOFContGammaFXAAVertexFile);
  FToneDOFSSAOFXAAVertexSource := LoadStringFromFile(FToneDOFSSAOFXAAVertexFile);
  FToneDOFContSSAOFXAAVertexSource := LoadStringFromFile(FToneDOFContSSAOFXAAVertexFile);
  FToneDOFGammaSSAOFXAAVertexSource := LoadStringFromFile(FToneDOFGammaSSAOFXAAVertexFile);
  FToneDOFContGammaSSAOFXAAVertexSource := LoadStringFromFile(FToneDOFContGammaSSAOFXAAVertexFile);
  FToneFragmentSource := LoadStringFromFile(FToneFragmentFile);
  FToneContFragmentSource := LoadStringFromFile(FToneContFragmentFile);
  FToneGammaFragmentSource := LoadStringFromFile(FToneGammaFragmentFile);
  FToneContGammaFragmentSource := LoadStringFromFile(FToneContGammaFragmentFile);
  FToneDOFFragmentSource := LoadStringFromFile(FToneDOFFragmentFile);
  FToneDOFContFragmentSource := LoadStringFromFile(FToneDOFContFragmentFile);
  FToneDOFGammaFragmentSource := LoadStringFromFile(FToneDOFGammaFragmentFile);
  FToneDOFContGammaFragmentSource := LoadStringFromFile(FToneDOFContGammaFragmentFile);
  FToneDOFSSAOFragmentSource := LoadStringFromFile(FToneDOFSSAOFragmentFile);
  FToneDOFContSSAOFragmentSource := LoadStringFromFile(FToneDOFContSSAOFragmentFile);
  FToneDOFGammaSSAOFragmentSource := LoadStringFromFile(FToneDOFGammaSSAOFragmentFile);
  FToneDOFContGammaSSAOFragmentSource := LoadStringFromFile(FToneDOFContGammaSSAOFragmentFile);
  FToneDOFFXAAFragmentSource := LoadStringFromFile(FToneDOFFXAAFragmentFile);
  FToneDOFContFXAAFragmentSource := LoadStringFromFile(FToneDOFContFXAAFragmentFile);
  FToneDOFGammaFXAAFragmentSource := LoadStringFromFile(FToneDOFGammaFXAAFragmentFile);
  FToneDOFContGammaFXAAFragmentSource := LoadStringFromFile(FToneDOFContGammaFXAAFragmentFile);
  FToneDOFSSAOFXAAFragmentSource := LoadStringFromFile(FToneDOFSSAOFXAAFragmentFile);
  FToneDOFContSSAOFXAAFragmentSource := LoadStringFromFile(FToneDOFContSSAOFXAAFragmentFile);
  FToneDOFGammaSSAOFXAAFragmentSource := LoadStringFromFile(FToneDOFGammaSSAOFXAAFragmentFile);
  FToneDOFContGammaSSAOFXAAFragmentSource := LoadStringFromFile(FToneDOFContGammaSSAOFXAAFragmentFile);
end;
{ @end $5D0D1C }

// @unit-initialization $5D1228
// @unit-finalization $5D11F8
initialization
end.

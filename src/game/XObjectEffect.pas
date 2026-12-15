unit XObjectEffect;

interface

uses XHighlight, OSWTexture, OSWMisc, XLightShader, OSWState, Classes, SysUtils, OSWCollection, OSWGeometry, OSWScene, OSWVectorLists, OSWPersistentClasses, OSWSerializer, OSWXOpenGL;

type
  TXConditionFilter = (cfInclude, cfExclude); // @size $01
  TXUseLifeColor = (ulcAmbient, ulcDiffuse, ulcEmission, ulcSpecular, ulcAlphaChannel, ulcShininess,
    ulcTexOffset, ulcTexScale, ulcShaderID, ulcIgnoreFog, ulcNoLighting, ulcBlendMode, ulcColor,
    ulcJustColorIfNoLight, ulcCullFace); // @size $01
  TXUseLifeColors = set of TXUseLifeColor; // @size $02
  TXUseLifeFace = (ulfFront, ulfBack); // @size $01
  TXUseLifeFaces = set of TXUseLifeFace; // @size $01

  TXAlphaFadeAnimationEffect = class(TOSWObjectPrePostEffect) // @size $B0
  public
    FOnInStartReachedState: AnsiString; // @offset $10
    FOnInEndReachedState: AnsiString; // @offset $14
    FOnOutStartReachedState: AnsiString; // @offset $18
    FOnOutEndReachedState: AnsiString; // @offset $1C
    FOnInEndReachedDisable: Boolean; // @offset $20
    FOnInEndReachedFreeEffect: Boolean; // @offset $21
    FOnInEndReachedFreeOwner: Boolean; // @offset $22
    FOnOutEndReachedDisable: Boolean; // @offset $23
    FOnOutEndReachedFreeEffect: Boolean; // @offset $24
    FOnOutEndReachedFreeOwner: Boolean; // @offset $25
    FOnInEndReachedInvisible: Boolean; // @offset $26
    FOnOutEndReachedInvisible: Boolean; // @offset $27
    FInEnabled: Boolean; // @offset $28
    FOutEnabled: Boolean; // @offset $29
    FInStartTime: Single; // @offset $2C
    FInEndTime: Single; // @offset $30
    FInStartAlpha: Single; // @offset $34
    FInEndAlpha: Single; // @offset $38
    FOutStartTime: Single; // @offset $3C
    FOutEndTime: Single; // @offset $40
    FOutStartAlpha: Single; // @offset $44
    FOutEndAlpha: Single; // @offset $48
    FIgnoreFrameBlend: Boolean; // @offset $4C
    FAnimNameOnly: AnsiString; // @offset $50
    FAnimIndOnly: Integer; // @offset $54
    FAnimStartFrame: Integer; // @offset $58
    FAnimEndFrame: Integer; // @offset $5C
    FUseZWrite: Boolean; // @offset $60
    FUseBlend: Boolean; // @offset $61
    FUseAlpha: Boolean; // @offset $62
    FUseColor: Boolean; // @offset $63
    FUseCull: Boolean; // @offset $64
    FUseOwnerAlpha: Boolean; // @offset $65
    FColor: TVector; // @offset $68
    FSavedZWrite: ByteBool; // @offset $78
    FSavedBlend: Boolean; // @offset $79
    FSavedCull: Boolean; // @offset $7A
    FSavedAlphaTest: Boolean; // @offset $7B
    FSavedBlendSource: TBlendFunction; // @offset $7C
    FSavedBlendDest: TDstBlendFunction; // @offset $7D
    FSavedAlphaFunc: TComparisonFunction; // @offset $7E
    FSavedAlphaRef: Single; // @offset $80
    FSavedColorMaterial: Boolean; // @offset $84
    FSavedColorMode: Cardinal; // @offset $88
    FSavedColorFace: Cardinal; // @offset $8C
    FSavedColor: TVector; // @offset $90
    FSavedFrontAlpha: Single; // @offset $A0
    FSavedBackAlpha: Single; // @offset $A4
    FDepthApplied: Boolean; // @offset $A8
    FCullApplied: Boolean; // @offset $A9
    FBlendApplied: Boolean; // @offset $AA
    FAlphaApplied: Boolean; // @offset $AB
    FColorApplied: Boolean; // @offset $AC
    procedure SetUseOwnerAlpha(Value: Boolean); // @addr $6C910C
    procedure WriteToFiler(Writer: TWriter); override; // @addr $6C9128 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $6C92A0 @slot $14
    class function FriendlyName: AnsiString; override; // @addr $6C9A78 @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $6C9AB0 @slot $24
    class function UniqueItem: Boolean; override; // @addr $6C9AFC @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $6C9B00 @slot $38
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $6C9EE0 @slot $3C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $6C9F70 @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $6CA0F0 @slot $44
    procedure SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single); override; // @addr $6CA258 @slot $48
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $6CA29C @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $6CA66C @slot $54
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $6CA6FC @slot $58
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $6CA87C @slot $5C
    procedure GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single); override; // @addr $6CA9B0 @slot $60
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $6CAA00 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $6CB138 @slot $6C
    constructor Create(AOwner: TOSWCollection); override; // @addr $6C949C @slot $1C
    destructor Destroy; override; // @addr $6C9618
    procedure Assign(Source: TPersistent); override; // @addr $6C98DC @slot $08
    function IsNeedFade: Boolean; // @addr $6C9644
    function GetAlphaFade: Single; // @addr $6CBBD8
    procedure DoApplyDepth(var RCI: TRenderContextInfo); // @addr $6CB770
    procedure DoApplyCull(var RCI: TRenderContextInfo); // @addr $6CB7B0
    procedure DoApplyBlend(var RCI: TRenderContextInfo); // @addr $6CB7F0
    procedure DoApplyAlpha(var RCI: TRenderContextInfo); // @addr $6CB898
    procedure DoApplyColor(var RCI: TRenderContextInfo); // @addr $6CB94C
    procedure DoApply(var RCI: TRenderContextInfo); // @addr $6CBA2C
    procedure DoUnApply(var RCI: TRenderContextInfo); // @addr $6CBB9C
    procedure DoUnApplyDepth(var RCI: TRenderContextInfo); // @addr $6CBA6C
    procedure DoUnApplyCull(var RCI: TRenderContextInfo); // @addr $6CBA98
    procedure DoUnApplyBlend(var RCI: TRenderContextInfo); // @addr $6CBABC
    procedure DoUnApplyAlpha(var RCI: TRenderContextInfo); // @addr $6CBB10
    procedure DoUnApplyColor(var RCI: TRenderContextInfo); // @addr $6CBB50
    procedure PreRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $6CBCC0 @slot $8C
    procedure PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $6CBCDC @slot $90
    procedure BeforeDestroy; override; // @addr $6CBFA0 @slot $74
    class function IsDrawArrays: Boolean; override; // @addr $6CBBD4 @slot $84
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $6C9724 @slot $34
    procedure PostRenderDrawArrays(var RCI: TRenderContextInfo); override; // @addr $6CBCF8 @slot $98
    procedure DoApplyDrawArrays(var RCI: TRenderContextInfo); override; // @addr $6CBF90 @slot $9C
    procedure DoUnApplyDrawArrays(var RCI: TRenderContextInfo); override; // @addr $6CBF98 @slot $A0
  end;

  TXZBufferEffect = class(TOSWObjectPrePostEffect) // @size $18
  public
    FZWrite: Boolean; // @offset $10
    FSavedZWrite: ByteBool; // @offset $11
    FZTest: Boolean; // @offset $12
    FSavedZTest: ByteBool; // @offset $13
    FColorBuffer: Boolean; // @offset $14
    FNoColorBuffer: Boolean; // @offset $15
    procedure Assign(Source: TPersistent); override; // @addr $6CC084 @slot $08
    procedure WriteToFiler(Writer: TWriter); override; // @addr $6CBFB4 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $6CBFF8 @slot $14
    constructor Create(AOwner: TOSWCollection); override; // @addr $6CC03C @slot $1C
    class function FriendlyName: AnsiString; override; // @addr $6CC0C4 @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $6CC0F0 @slot $24
    class function UniqueItem: Boolean; override; // @addr $6CC124 @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $6CC128 @slot $38
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $6CC22C @slot $50
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $6CC32C @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $6CC4A8 @slot $6C
    procedure PreRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $6CC608 @slot $8C
    procedure PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $6CC688 @slot $90
  end;

  TXLifeColor = class(TObject) // @size $80
  public
    FAmbient: TVector; // @offset $04
    FDiffuse: TVector; // @offset $14
    FEmission: TVector; // @offset $24
    FSpecular: TVector; // @offset $34
    FAlphaChannel: Single; // @offset $44
    FShininess: Integer; // @offset $48
    FTexOffset: TAffineVector; // @offset $4C
    FTexScale: TAffineVector; // @offset $58
    FColor: TVector; // @offset $64
    FTime: Single; // @offset $74
    FPower: Single; // @offset $78
    FSleep: Single; // @offset $7C
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $6CC82C
    procedure ReadFromFiler(Filer: TReader); // @addr $6CC784
    procedure SaveToStruct(Node: TOSWParserStruct); // @addr $6CCA7C
    procedure WriteToFiler(Filer: TWriter); // @addr $6CC6E0
    procedure Assign(Source: TXLifeColor); // @addr $6CCCF8
    constructor Create; // @addr $6CCC24
  end;

  TXLifeColorEffect = class(TOSWObjectPrePostEffect) // @size $144
  public
    FDeltaTime: Single; // @offset $10
    FDeltaSleep: Single; // @offset $14
    FColors: TPersistentObjectList; // @offset $18
    FMaterialFlags: TXUseLifeColors; // @offset $1C
    FFaceFlags: TXUseLifeFaces; // @offset $1E
    FShaderID: Integer; // @offset $20
    FBlendingMode: TBlendingMode; // @offset $24
    FFaceCulling: TFaceCulling; // @offset $25
    FCurrIndex: Integer; // @offset $28
    FEnable: Boolean; // @offset $2C
    FLoop: Boolean; // @offset $2D
    FLoopBackward: Boolean; // @offset $2E
    FBounceBackward: Boolean; // @offset $2F
    FZWrite: Boolean; // @offset $30
    FZTest: Boolean; // @offset $31
    FTexScrollOffset: TAffineVector; // @offset $34
    FTexScrollCurrent: TAffineVector; // @offset $40
    FTexScrollTime: Single; // @offset $4C
    FTexScrollDelta: Single; // @offset $50
    FOnStartReachedState: AnsiString; // @offset $54
    FOnEndReachedState: AnsiString; // @offset $58
    FOnEndReachedDisable: Boolean; // @offset $5C
    FOnEndReachedFreeEffect: Boolean; // @offset $5D
    FOnEndReachedFreeOwner: Boolean; // @offset $5E
    FOnEndReachedInvisible: Boolean; // @offset $5F
    FOnChangeReachedState: AnsiString; // @offset $60
    FOnReachedObject: TObject; // @offset $64
    FSavedZWrite: ByteBool; // @offset $68
    FSavedZTest: ByteBool; // @offset $69
    FSavedColorMaterial: Boolean; // @offset $6A
    FSavedFog: Boolean; // @offset $6B
    FSavedBlend: Boolean; // @offset $6C
    FSavedCull: Boolean; // @offset $6D
    FSavedAlphaTest: Boolean; // @offset $6E
    FSavedBlendSource: TBlendFunction; // @offset $6F
    FSavedBlendDest: TDstBlendFunction; // @offset $70
    FSavedBlendAlphaFunc: TComparisonFunction; // @offset $71
    FSavedBlendAlphaRef: Single; // @offset $74
    FSavedColorAlphaFunc: TComparisonFunction; // @offset $78
    FSavedDiffuseAlphaFunc: TComparisonFunction; // @offset $79
    FSavedChannelAlphaFunc: TComparisonFunction; // @offset $7A
    FSavedColorMode: Cardinal; // @offset $7C
    FSavedColorFace: Cardinal; // @offset $80
    FSavedColor: TVector; // @offset $84
    FSavedColorAlphaRef: Single; // @offset $94
    FSavedDiffuseAlphaRef: Single; // @offset $98
    FSavedChannelAlphaRef: Single; // @offset $9C
    FMaterialApplied: Boolean; // @offset $A0
    FSavedMaterials: array[0..1] of TOSWMaterialColors; // @offset $A4
    FSavedShininess: array[0..1] of Integer; // @offset $124
    FSavedShader: TXCustomShader; // @offset $12C
    FSavedShaderTarget: TXShaderTarget; // @offset $130
    FSavedShaderID: Integer; // @offset $134
    FFreeCallbacks: array of TNotifyEvent; // @offset $138
    FFadeOwner: TOSWBaseSceneObject; // @offset $13C
    FUseOwnerAlpha: Boolean; // @offset $140
    procedure SetUseAmbient(Value: Boolean); // @addr $6CD350
    procedure SetUseDiffuse(Value: Boolean); // @addr $6CD370
    procedure SetUseEmission(Value: Boolean); // @addr $6CD390
    procedure SetUseSpecular(Value: Boolean); // @addr $6CD3B0
    procedure SetUseAlphaChannel(Value: Boolean); // @addr $6CD3D0
    procedure SetUseShininess(Value: Boolean); // @addr $6CD3F0
    procedure SetUseTexOffset(Value: Boolean); // @addr $6CD410
    procedure SetUseTexScale(Value: Boolean); // @addr $6CD430
    procedure SetUseShaderID(Value: Boolean); // @addr $6CD450
    procedure SetUseBlendMode(Value: Boolean); // @addr $6CD470
    procedure SetUseColor(Value: Boolean); // @addr $6CD490
    procedure SetUseJustColorIfNoLight(Value: Boolean); // @addr $6CD4B0
    procedure SetUseFrontFace(Value: Boolean); // @addr $6CD4D0
    procedure SetUseBackFace(Value: Boolean); // @addr $6CD4EC
    procedure SetUseIgnoreFog(Value: Boolean); // @addr $6CD508
    procedure SetUseNoLighting(Value: Boolean); // @addr $6CD528
    procedure SetUseCullFace(Value: Boolean); // @addr $6CD548
    procedure SetUseOwnerAlpha(Value: Boolean); // @addr $6CCD78
    function GetUseAmbient: Boolean; // @addr $6CD348
    function GetUseDiffuse: Boolean; // @addr $6CD368
    function GetUseEmission: Boolean; // @addr $6CD388
    function GetUseSpecular: Boolean; // @addr $6CD3A8
    function GetUseAlphaChannel: Boolean; // @addr $6CD3C8
    function GetUseShininess: Boolean; // @addr $6CD3E8
    function GetUseTexOffset: Boolean; // @addr $6CD408
    function GetUseTexScale: Boolean; // @addr $6CD428
    function GetUseShaderID: Boolean; // @addr $6CD448
    function GetUseBlendMode: Boolean; // @addr $6CD468
    function GetUseColor: Boolean; // @addr $6CD488
    function GetUseJustColorIfNoLight: Boolean; // @addr $6CD4A8
    function GetUseFrontFace: Boolean; // @addr $6CD4C8
    function GetUseBackFace: Boolean; // @addr $6CD4E4
    function GetUseIgnoreFog: Boolean; // @addr $6CD500
    function GetUseNoLighting: Boolean; // @addr $6CD520
    function GetUseCullFace: Boolean; // @addr $6CD540
    function Count: Integer; // @addr $6D2B5C
    function Get(Index: Integer): TXLifeColor; // @addr $6D2AF0
    function Add: TXLifeColor; // @addr $6D2B14
    procedure Delete(Index: Integer); // @addr $6D2B38
    procedure Clear; // @addr $6D2B50
    function GetNextIndex: Integer; // @addr $6CD6BC
    function GetCurrLifeColor: TXLifeColor; // @addr $6CD708
    function GetNextLifeColor: TXLifeColor; // @addr $6CD744
    function GetCurrColorVector: TVector; // @addr $6CD774 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetNextColorVector: TVector; // @addr $6CD7B4 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetCurrAmbientVector: TVector; // @addr $6CD7F4 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetNextAmbientVector: TVector; // @addr $6CD834 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetCurrDiffuseVector: TVector; // @addr $6CD874 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetNextDiffuseVector: TVector; // @addr $6CD8B4 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetCurrEmissionVector: TVector; // @addr $6CD8F4 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetNextEmissionVector: TVector; // @addr $6CD934 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetCurrSpecularVector: TVector; // @addr $6CD974 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetNextSpecularVector: TVector; // @addr $6CD9B4 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetCurrAlphaChannel: Single; // @addr $6CD9F4
    function GetNextAlphaChannel: Single; // @addr $6CDA30
    function GetCurrShininess: Integer; // @addr $6CDA6C
    function GetNextShininess: Integer; // @addr $6CDA98
    function GetCurrTexOffsetVector: TAffineVector; // @addr $6CDAC4 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetNextTexOffsetVector: TAffineVector; // @addr $6CDB24 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetCurrTexScaleVector: TAffineVector; // @addr $6CDB84 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetNextTexScaleVector: TAffineVector; // @addr $6CDBE4 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    procedure WriteToFiler(Writer: TWriter); override; // @addr $6CCD98 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $6CD054 @slot $14
    class function FriendlyName: AnsiString; override; // @addr $6CE3A0 @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $6CE3CC @slot $24
    class function UniqueItem: Boolean; override; // @addr $6CE3F4 @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $6CE3F8 @slot $38
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $6CE9D8 @slot $3C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $6CEB84 @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $6CF0FC @slot $44
    procedure SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single); override; // @addr $6CED64 @slot $48
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); override; // @addr $6CEF9C @slot $4C
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $6CF2C8 @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $6CF87C @slot $54
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $6CFA58 @slot $58
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $6D0084 @slot $5C
    procedure GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single); override; // @addr $6CFC40 @slot $60
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); override; // @addr $6CFEFC @slot $64
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $6D024C @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $6D0DC4 @slot $6C
    procedure RegisterFreeCallback(Callback: TNotifyEvent); // @addr $6CDC44
    procedure UnregisterFreeCallback(Callback: TNotifyEvent); // @addr $6CDC90
    procedure FreeCallbacks; // @addr $6CDD50
    procedure BeforeDestroy; override; // @addr $6D2ACC @slot $74
    destructor Destroy; override; // @addr $6CDF74
    function GetLerpAlphaChannel: Single; // @addr $6D2B64
    procedure DoNextIndex; // @addr $6CD560
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $6CDFC0 @slot $34
    constructor Create(AOwner: TOSWCollection); override; // @addr $6CDDAC @slot $1C
    procedure Assign(Source: TPersistent); override; // @addr $6CE164 @slot $08
    procedure DoApply(var RCI: TRenderContextInfo); // @addr $6D1854
    function GetLightShader: TXLightShader; // @addr $6D17F0
    procedure PreRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $6D2ABC @slot $8C
    procedure PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $6D2AC4 @slot $90
    procedure DoUnApply(var RCI: TRenderContextInfo); // @addr $6D26B0
    function Blended: Boolean; // @unbound
    function Remove(Item: TXLifeColor): Integer; // @unbound
    function IndexOf(Item: TXLifeColor): Integer; // @unbound
  end;

  TXSecMaterialEffect = class(TOSWObjectPrePostEffect) // @size $14C
  public
    FMultitexture: Boolean; // @offset $10
    FMapTexCoordMode: TMapTexCoordMode; // @offset $11
    FLibMaterialName: AnsiString; // @offset $14
    FLibMaterial: TOSWLibMaterial; // @offset $18
    FAmbient: TVector; // @offset $1C
    FDiffuse: TVector; // @offset $2C
    FEmission: TVector; // @offset $3C
    FSpecular: TVector; // @offset $4C
    FAlphaChannel: Single; // @offset $5C
    FShininess: Integer; // @offset $60
    FColor: TVector; // @offset $64
    FBlendingMode: TBlendingMode; // @offset $74
    FFaceCulling: TFaceCulling; // @offset $75
    FUseAmbient: Boolean; // @offset $76
    FUseDiffuse: Boolean; // @offset $77
    FUseEmission: Boolean; // @offset $78
    FUseSpecular: Boolean; // @offset $79
    FUseAlphaChannel: Boolean; // @offset $7A
    FUseShininess: Boolean; // @offset $7B
    FUseBlendMode: Boolean; // @offset $7C
    FUseColor: Boolean; // @offset $7D
    FUseJustColorIfNoLight: Boolean; // @offset $7E
    FUseFrontFace: Boolean; // @offset $7F
    FUseBackFace: Boolean; // @offset $80
    FUseIgnoreFog: Boolean; // @offset $81
    FUseNoLighting: Boolean; // @offset $82
    FUseCullFace: Boolean; // @offset $83
    FMaterialApplied: Boolean; // @offset $84
    FSavedCull: Boolean; // @offset $85
    FSavedBlend: Boolean; // @offset $86
    FSavedAlphaTest: Boolean; // @offset $87
    FSavedBlendSource: TBlendFunction; // @offset $88
    FSavedBlendDest: TDstBlendFunction; // @offset $89
    FSavedBlendAlphaFunc: TComparisonFunction; // @offset $8A
    FSavedColorAlphaFunc: TComparisonFunction; // @offset $8B
    FSavedDiffuseAlphaFunc: TComparisonFunction; // @offset $8C
    FSavedChannelAlphaFunc: TComparisonFunction; // @offset $8D
    FSavedBlendAlphaRef: Single; // @offset $90
    FSavedColorAlphaRef: Single; // @offset $94
    FSavedDiffuseAlphaRef: Single; // @offset $98
    FSavedChannelAlphaRef: Single; // @offset $9C
    FSavedFog: Boolean; // @offset $A0
    FSavedMaterials: array[0..1] of TOSWMaterialColors; // @offset $A4
    FSavedShininess: array[0..1] of Integer; // @offset $124
    FSavedColorMaterial: Boolean; // @offset $12C
    FSavedColorMode: Cardinal; // @offset $130
    FSavedColorFace: Cardinal; // @offset $134
    FSavedColor: TVector; // @offset $138
    FSavedDepthFunc: Cardinal; // @offset $148
    procedure SetLibMaterialName(const Value: AnsiString); // @addr $6D2BE8
    procedure WriteToFiler(Writer: TWriter); override; // @addr $6D2C20 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $6D2D6C @slot $14
    class function FriendlyName: AnsiString; override; // @addr $6D32F4 @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $6D3324 @slot $24
    class function UniqueItem: Boolean; override; // @addr $6D335C @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $6D3360 @slot $38
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $6D3680 @slot $3C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $6D36B4 @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $6D3940 @slot $44
    procedure SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single); override; // @addr $6D36F4 @slot $48
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); override; // @addr $6D381C @slot $4C
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $6D3A88 @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $6D3DA0 @slot $54
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $6D3DD8 @slot $58
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $6D40DC @slot $5C
    procedure GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single); override; // @addr $6D3E1C @slot $60
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); override; // @addr $6D3F94 @slot $64
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $6D41E0 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $6D47B0 @slot $6C
    function GetMaterialLibrary: TOSWMaterialLibrary; // @addr $6D2B98
    function IsMultiPass: Boolean; // @addr $6D5830
    function IsMultiTexture: Boolean; // @addr $6D5844
    procedure PreRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $6D5858 @slot $8C
    procedure PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $6D5868 @slot $90
    constructor Create(AOwner: TOSWCollection); override; // @addr $6D2EEC @slot $1C
    procedure Assign(Source: TPersistent); override; // @addr $6D30B8 @slot $08
    procedure DoApply(var RCI: TRenderContextInfo); // @addr $6D4C78
    procedure DoUnApply(var RCI: TRenderContextInfo); // @addr $6D549C
    function GetLightShader: TXLightShader; // @unbound
    procedure SetLibMaterial(Value: TOSWLibMaterial); // @unbound
  end;

  TXRenderDeferredEffect = class(TOSWObjectPrePostEffect) // @size $10
  public
    constructor Create(AOwner: TOSWCollection); override; // @addr $6D58B8 @slot $1C
    class function FriendlyName: AnsiString; override; // @addr $6D58FC @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $6D5930 @slot $24
    class function UniqueItem: Boolean; override; // @addr $6D5964 @slot $2C
  end;

  TXTLFAnimationEffect = class(TOSWObjectPrePostEffect) // @size $14
  public
    FEnabled: Boolean; // @offset $10
    procedure Assign(Source: TPersistent); override; // @addr $6D59F8 @slot $08
    class function FriendlyName: AnsiString; override; // @addr $6D5A24 @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $6D5A54 @slot $24
    class function UniqueItem: Boolean; override; // @addr $6D5A88 @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $6D5A8C @slot $38
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $6D5A90 @slot $50
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $6D5A94 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $6D5B34 @slot $6C
    constructor Create(AOwner: TOSWCollection); override; // @addr $6D5968 @slot $1C
    procedure PreRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $6D5D0C @slot $8C
  end;

  TXAlphaFadeAroundEffect = class(TOSWObjectPrePostEffect) // @size $68
  public
    FKeyEff: AnsiString; // @offset $10
    FEnable: Boolean; // @offset $14
    FDistXZ: Boolean; // @offset $15
    FDistBoundingObj: Boolean; // @offset $16
    FScaleBoundingObj: Single; // @offset $18
    FDistBoundingOwn: Boolean; // @offset $1C
    FScaleBoundingOwn: Single; // @offset $20
    FLerpTime: Single; // @offset $24
    FStartAlpha: Single; // @offset $28
    FMinAlpha: Single; // @offset $2C
    FMaxAlpha: Single; // @offset $30
    FMinDist: Single; // @offset $34
    FMaxDist: Single; // @offset $38
    FRadius: Single; // @offset $3C
    FFadeChildren: Boolean; // @offset $40
    FFilterVisible: Boolean; // @offset $41
    FFilterRaceTag: TIntegerList; // @offset $44
    FConditRaceTag: TXConditionFilter; // @offset $48
    FFilterPlrName: TStrings; // @offset $4C
    FConditPlrName: TXConditionFilter; // @offset $50
    FFilterBasName: TStrings; // @offset $54
    FConditBasName: TXConditionFilter; // @offset $58
    FObjects: TPersistentObjectList; // @offset $5C
    FFilterBoundMin: Single; // @offset $60
    FFilterBoundMax: Single; // @offset $64
    procedure SetDistXYZ(Value: Boolean); // @addr $6D6038
    function GetDistXYZ: Boolean; // @addr $6D6030
    procedure ExcludeObject(Index: Integer); overload; // @addr $6D6770
    procedure ClearObjects; // @addr $6D64F8
    function GetCount: Integer; // @addr $6D67DC
    destructor Destroy; override;// @addr $6D6938
    procedure Assign(Source: TPersistent); override; // @addr $6D6984 @slot $08
    constructor Create(AOwner: TOSWCollection); override; // @addr $6D6830 @slot $1C
    class function FriendlyName: AnsiString; override; // @addr $6D6A5C @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $6D6A90 @slot $24
    class function UniqueItem: Boolean; override; // @addr $6D6AC8 @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $6D6ACC @slot $38
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $6D6C04 @slot $3C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $6D6D64 @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $6D6F70 @slot $44
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $6D7200 @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $6D7334 @slot $54
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $6D73A4 @slot $58
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $6D75B8 @slot $5C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $6D76B0 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $6D7B50 @slot $6C
    function IsFilterTest(Obj: TOSWBaseSceneObject): Boolean; // @addr $6D5E54
    function GetObjectEffect(Obj: TOSWBaseSceneObject): TXLifeColorEffect; // @addr $6D6040
    function ObjectDistance(Obj: TOSWBaseSceneObject): Single; // @addr $6D6424
    function ObjectAlpha(Obj: TOSWBaseSceneObject): Single; // @addr $6D6638
    function GetOrCreateObjectEffect(Obj: TOSWBaseSceneObject; Alpha: Single): TXLifeColorEffect; // @addr $6D6098
    function FreeObjectEffect(Obj: TOSWBaseSceneObject): TXLifeColorEffect; // @addr $6D62EC
    procedure NotifyFree(Sender: TObject); // @addr $6D67E4
    function IncludeObject(Obj: TOSWBaseSceneObject): Boolean; // @addr $6D66BC
    procedure AroundObjects; // @addr $6D6514
    procedure PreRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $6D7F94 @slot $8C
    procedure BeforeDestroy; override; // @addr $6D7FB4 @slot $74
    function ExcludeObject(Obj: TOSWBaseSceneObject): Boolean; overload; // @unbound
    function GetObject(Index: Integer): TOSWBaseSceneObject; // @unbound
  end;

  TXHighlightEffect = class(TOSWObjectPostEffect) // @size $1C
  public
    FHighlightRender: TXHighlightRender; // @offset $10
    FMaterialIndex: Integer; // @offset $14
    FVisible: Boolean; // @offset $18
    procedure SetMaterialName(const Value: AnsiString); // @addr $6D8050
    function GetMaterialName: AnsiString; // @addr $6D7FBC
    procedure Assign(Source: TPersistent); override; // @addr $6D813C @slot $08
    procedure WriteToFiler(Writer: TWriter); override; // @addr $6D8070 @slot $10
    constructor Create(AOwner: TOSWCollection); override; // @addr $6D80F4 @slot $1C
    class function FriendlyName: AnsiString; override; // @addr $6D8174 @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $6D81A0 @slot $24
    class function UniqueItem: Boolean; override; // @addr $6D81D0 @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $6D81D4 @slot $38
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $6D8204 @slot $3C
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $6D826C @slot $44
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $6D82E4 @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $6D8318 @slot $54
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $6D8380 @slot $5C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $6D83C8 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $6D84D4 @slot $6C
    procedure ReadFromFiler(Reader: TReader); override; // @addr $6D80A0 @slot $14
    procedure PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $6D85EC @slot $90
  end;

const
  cTXConditionFilter: array[TXConditionFilter] of AnsiString = ('cfInclude', 'cfExclude'); // @addr $8FA4D4

implementation

uses XLODActor, XMeshObjectsLibrary, OSWVectorFileObjects, XRace, XSpacePartition, XShadowMap, XDateTimeManager, XGameObject, XProject, XLODProxyActor, OSWOpenGL, OSWUtils{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};

{$IFNDEF FPC}
type
  PtrInt = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

{ @routine $6C910C TXAlphaFadeAnimationEffect_SetUseOwnerAlpha }
procedure TXAlphaFadeAnimationEffect.SetUseOwnerAlpha(Value: Boolean);
begin
  if Value <> FUseOwnerAlpha then
  begin
    FUseOwnerAlpha := Value;
    if not FUseOwnerAlpha then SetOwnerAlphaBlend(1);
  end;
end;
{ @end $6C910C }

{ @routine $6C9128 TXAlphaFadeAnimationEffect_WriteToFiler }
procedure TXAlphaFadeAnimationEffect.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(1);
  Writer.WriteString(FOnInStartReachedState);
  Writer.WriteString(FOnInEndReachedState);
  Writer.WriteString(FOnOutStartReachedState);
  Writer.WriteString(FOnOutEndReachedState);
  Writer.WriteBoolean(FOnInEndReachedDisable);
  Writer.WriteBoolean(FOnInEndReachedFreeEffect);
  Writer.WriteBoolean(FOnInEndReachedFreeOwner);
  Writer.WriteBoolean(FOnOutEndReachedDisable);
  Writer.WriteBoolean(FOnOutEndReachedFreeEffect);
  Writer.WriteBoolean(FOnOutEndReachedFreeOwner);
  Writer.WriteBoolean(FOnInEndReachedInvisible);
  Writer.WriteBoolean(FOnOutEndReachedInvisible);
  Writer.WriteBoolean(FInEnabled);
  Writer.WriteBoolean(FOutEnabled);
  Writer.WriteSingle(FInStartTime);
  Writer.WriteSingle(FInEndTime);
  Writer.WriteSingle(FInStartAlpha);
  Writer.WriteSingle(FInEndAlpha);
  Writer.WriteSingle(FOutStartTime);
  Writer.WriteSingle(FOutEndTime);
  Writer.WriteSingle(FOutStartAlpha);
  Writer.WriteSingle(FOutEndAlpha);
  Writer.WriteBoolean(FIgnoreFrameBlend);
  Writer.WriteString(FAnimNameOnly);
  Writer.WriteInteger(FAnimIndOnly);
  Writer.WriteInteger(FAnimStartFrame);
  Writer.WriteInteger(FAnimEndFrame);
  Writer.WriteBoolean(FUseZWrite);
  Writer.WriteBoolean(FUseBlend);
  Writer.WriteBoolean(FUseAlpha);
  Writer.WriteBoolean(FUseColor);
  Writer.WriteBoolean(FUseCull);
  Writer.Write(FColor, SizeOf(FColor));
  Writer.WriteBoolean(FUseOwnerAlpha);
end;
{ @end $6C9128 }

{ @routine $6C92A0 TXAlphaFadeAnimationEffect_ReadFromFiler }
procedure TXAlphaFadeAnimationEffect.ReadFromFiler(Reader: TReader);
var Version: Integer;
begin
  inherited ReadFromFiler(Reader);
  Version := Reader.ReadInteger;
  FOnInStartReachedState := Reader.ReadString;
  FOnInEndReachedState := Reader.ReadString;
  FOnOutStartReachedState := Reader.ReadString;
  FOnOutEndReachedState := Reader.ReadString;
  FOnInEndReachedDisable := Reader.ReadBoolean;
  FOnInEndReachedFreeEffect := Reader.ReadBoolean;
  FOnInEndReachedFreeOwner := Reader.ReadBoolean;
  FOnOutEndReachedDisable := Reader.ReadBoolean;
  FOnOutEndReachedFreeEffect := Reader.ReadBoolean;
  FOnOutEndReachedFreeOwner := Reader.ReadBoolean;
  FOnInEndReachedInvisible := Reader.ReadBoolean;
  FOnOutEndReachedInvisible := Reader.ReadBoolean;
  FInEnabled := Reader.ReadBoolean;
  FOutEnabled := Reader.ReadBoolean;
  FInStartTime := Reader.ReadSingle;
  FInEndTime := Reader.ReadSingle;
  FInStartAlpha := Reader.ReadSingle;
  FInEndAlpha := Reader.ReadSingle;
  FOutStartTime := Reader.ReadSingle;
  FOutEndTime := Reader.ReadSingle;
  FOutStartAlpha := Reader.ReadSingle;
  FOutEndAlpha := Reader.ReadSingle;
  FIgnoreFrameBlend := Reader.ReadBoolean;
  FAnimNameOnly := Reader.ReadString;
  FAnimIndOnly := Reader.ReadInteger;
  FAnimStartFrame := Reader.ReadInteger;
  FAnimEndFrame := Reader.ReadInteger;
  FUseZWrite := Reader.ReadBoolean;
  FUseBlend := Reader.ReadBoolean;
  FUseAlpha := Reader.ReadBoolean;
  FUseColor := Reader.ReadBoolean;
  FUseCull := Reader.ReadBoolean;
  Reader.Read(FColor, SizeOf(FColor));
  if Version > 0 then SetUseOwnerAlpha(Reader.ReadBoolean);
end;
{ @end $6C92A0 }

{ @routine $6C949C TXAlphaFadeAnimationEffect_Create }
constructor TXAlphaFadeAnimationEffect.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FOnInStartReachedState := '';
  FOnInEndReachedState := '';
  FOnOutStartReachedState := '';
  FOnOutEndReachedState := '';
  FOnInEndReachedDisable := False;
  FOnInEndReachedFreeEffect := False;
  FOnInEndReachedFreeOwner := False;
  FOnOutEndReachedDisable := False;
  FOnOutEndReachedFreeEffect := False;
  FOnOutEndReachedFreeOwner := False;
  FOnInEndReachedInvisible := False;
  FOnOutEndReachedInvisible := False;
  FInEnabled := True;
  FOutEnabled := True;
  FInStartTime := 0;
  FInEndTime := 0.5;
  FInStartAlpha := 0;
  FInEndAlpha := 1;
  FOutStartTime := 0.8;
  FOutEndTime := 1;
  FOutStartAlpha := 1;
  FOutEndAlpha := 0;
  FIgnoreFrameBlend := False;
  FAnimNameOnly := '';
  FAnimIndOnly := -1;
  FAnimStartFrame := -1;
  FAnimEndFrame := -1;
  FDepthApplied := False;
  FCullApplied := False;
  FBlendApplied := False;
  FAlphaApplied := False;
  FColorApplied := False;
  FUseZWrite := False;
  FUseBlend := False;
  FUseAlpha := False;
  FUseColor := True;
  FUseCull := False;
  FUseOwnerAlpha := True;
  FColor := clrWhite;
  FSavedZWrite := False;
  FSavedBlend := False;
  FSavedCull := False;
  FSavedAlphaTest := False;
  FSavedBlendSource := bfOne;
  FSavedBlendDest := bfZero;
  FSavedAlphaFunc := cfAlways;
  FSavedAlphaRef := 0;
  FSavedColorMaterial := False;
  FSavedColorMode := 0;
  FSavedColorFace := 0;
  FSavedColor := clrWhite;
  FSavedFrontAlpha := 0;
  FSavedBackAlpha := 0;
end;
{ @end $6C949C }

{ @routine $6C9618 TXAlphaFadeAnimationEffect_Destroy }
destructor TXAlphaFadeAnimationEffect.Destroy;
begin
  BeforeDestroy;
  inherited;
end;
{ @end $6C9618 }

{ @routine $6C9644 TXAlphaFadeAnimationEffect_IsNeedFade }
function TXAlphaFadeAnimationEffect.IsNeedFade: Boolean;
var
  Obj: TXGameObject;
begin
  Obj := TXGameObject(OwnerBaseSceneObject);
  Result := (Obj.GetEndFrame > Obj.GetStartFrame) and
     ((not FIgnoreFrameBlend) or (Obj.FActor.FTransitionFrame = -1)) and
     ((FAnimNameOnly = '') or SameText(Obj.FActor.GetFrameAnimationName, FAnimNameOnly)) and
     ((FAnimIndOnly = -1) or (FAnimIndOnly = Obj.FActor.CurrentAnimationIndex)) and
     ((FAnimStartFrame = -1) or (Obj.FActor.FCurrentFrame >= FAnimStartFrame)) and
     ((FAnimEndFrame = -1) or (Obj.FActor.FCurrentFrame <= FAnimEndFrame));
end;
{ @end $6C9644 }

{ @routine $6C9724 TXAlphaFadeAnimationEffect_DoProgress }
procedure TXAlphaFadeAnimationEffect.DoProgress(const ProgressTime: TProgressTimes);
var
  Actor: TXGameObject;
  Frame: Single;
begin
  if IsNeedFade then
  begin
    Actor := TXGameObject(OwnerBaseSceneObject);
    Frame := Actor.FActor.GetCurrentFramePosition;
    if FInEnabled and (FInEndTime > FInStartTime) then
    begin
      if (FOnInStartReachedState <> '') and (Frame = FInStartTime) then Actor.ExecuteState(FOnInStartReachedState);
      if (FOnInEndReachedState <> '') and (Frame = FInEndTime) then Actor.ExecuteState(FOnInEndReachedState);
      if Frame = FInEndTime then
      begin
        if FOnInEndReachedDisable then FInEnabled := False;
        if FOnInEndReachedInvisible then OwnerBaseSceneObject.SetVisible(False);
        if gProject <> nil then
        begin
          if FOnInEndReachedFreeEffect then gProject.GetSpacePartition.AddToDestroyList(Self);
          if FOnInEndReachedFreeOwner then gProject.GetSpacePartition.AddToDestroyList(OwnerBaseSceneObject);
        end;
      end;
    end
    else if FOutEnabled and (FOutEndTime > FOutStartTime) then
    begin
      if (FOnOutStartReachedState <> '') and (Frame = FOutStartTime) then Actor.ExecuteState(FOnOutStartReachedState);
      if (FOnOutEndReachedState <> '') and (Frame = FOutEndTime) then Actor.ExecuteState(FOnOutEndReachedState);
      if Frame = FOutEndTime then
      begin
        if FOnOutEndReachedDisable then FOutEnabled := False;
        if FOnOutEndReachedInvisible then OwnerBaseSceneObject.SetVisible(False);
        if gProject <> nil then
        begin
          if FOnOutEndReachedFreeEffect then gProject.GetSpacePartition.AddToDestroyList(Self);
          if FOnOutEndReachedFreeOwner then gProject.GetSpacePartition.AddToDestroyList(OwnerBaseSceneObject);
        end;
      end;
    end;
  end;
end;
{ @end $6C9724 }

{ @routine $6C98DC TXAlphaFadeAnimationEffect_Assign }
procedure TXAlphaFadeAnimationEffect.Assign(Source: TPersistent);
begin
  if Source is TXAlphaFadeAnimationEffect then
  begin
    FOnInStartReachedState := TXAlphaFadeAnimationEffect(Source).FOnInStartReachedState;
    FOnInEndReachedState := TXAlphaFadeAnimationEffect(Source).FOnInEndReachedState;
    FOnOutStartReachedState := TXAlphaFadeAnimationEffect(Source).FOnOutStartReachedState;
    FOnOutEndReachedState := TXAlphaFadeAnimationEffect(Source).FOnOutEndReachedState;
    FOnInEndReachedDisable := TXAlphaFadeAnimationEffect(Source).FOnInEndReachedDisable;
    FOnInEndReachedFreeEffect := TXAlphaFadeAnimationEffect(Source).FOnInEndReachedFreeEffect;
    FOnInEndReachedFreeOwner := TXAlphaFadeAnimationEffect(Source).FOnInEndReachedFreeOwner;
    FOnOutEndReachedDisable := TXAlphaFadeAnimationEffect(Source).FOnOutEndReachedDisable;
    FOnOutEndReachedFreeEffect := TXAlphaFadeAnimationEffect(Source).FOnOutEndReachedFreeEffect;
    FOnOutEndReachedFreeOwner := TXAlphaFadeAnimationEffect(Source).FOnOutEndReachedFreeOwner;
    FOnInEndReachedInvisible := TXAlphaFadeAnimationEffect(Source).FOnInEndReachedInvisible;
    FOnOutEndReachedInvisible := TXAlphaFadeAnimationEffect(Source).FOnOutEndReachedInvisible;
    FInEnabled := TXAlphaFadeAnimationEffect(Source).FInEnabled;
    FOutEnabled := TXAlphaFadeAnimationEffect(Source).FOutEnabled;
    FInStartTime := TXAlphaFadeAnimationEffect(Source).FInStartTime;
    FInEndTime := TXAlphaFadeAnimationEffect(Source).FInEndTime;
    FInStartAlpha := TXAlphaFadeAnimationEffect(Source).FInStartAlpha;
    FInEndAlpha := TXAlphaFadeAnimationEffect(Source).FInEndAlpha;
    FOutStartTime := TXAlphaFadeAnimationEffect(Source).FOutStartTime;
    FOutEndTime := TXAlphaFadeAnimationEffect(Source).FOutEndTime;
    FOutStartAlpha := TXAlphaFadeAnimationEffect(Source).FOutStartAlpha;
    FOutEndAlpha := TXAlphaFadeAnimationEffect(Source).FOutEndAlpha;
    FIgnoreFrameBlend := TXAlphaFadeAnimationEffect(Source).FIgnoreFrameBlend;
    FAnimNameOnly := TXAlphaFadeAnimationEffect(Source).FAnimNameOnly;
    FAnimIndOnly := TXAlphaFadeAnimationEffect(Source).FAnimIndOnly;
    FAnimStartFrame := TXAlphaFadeAnimationEffect(Source).FAnimStartFrame;
    FAnimEndFrame := TXAlphaFadeAnimationEffect(Source).FAnimEndFrame;
    FUseZWrite := TXAlphaFadeAnimationEffect(Source).FUseZWrite;
    FUseBlend := TXAlphaFadeAnimationEffect(Source).FUseBlend;
    FUseAlpha := TXAlphaFadeAnimationEffect(Source).FUseAlpha;
    FUseColor := TXAlphaFadeAnimationEffect(Source).FUseColor;
    FUseCull := TXAlphaFadeAnimationEffect(Source).FUseCull;
    SetUseOwnerAlpha(TXAlphaFadeAnimationEffect(Source).FUseOwnerAlpha);
    FColor := TXAlphaFadeAnimationEffect(Source).FColor;
    FSavedZWrite := TXAlphaFadeAnimationEffect(Source).FSavedZWrite;
    FSavedBlend := TXAlphaFadeAnimationEffect(Source).FSavedBlend;
    FSavedAlphaTest := TXAlphaFadeAnimationEffect(Source).FSavedAlphaTest;
    FSavedBlendSource := TXAlphaFadeAnimationEffect(Source).FSavedBlendSource;
    FSavedBlendDest := TXAlphaFadeAnimationEffect(Source).FSavedBlendDest;
    FSavedAlphaFunc := TXAlphaFadeAnimationEffect(Source).FSavedAlphaFunc;
    FSavedAlphaRef := TXAlphaFadeAnimationEffect(Source).FSavedAlphaRef;
    FSavedColorMaterial := TXAlphaFadeAnimationEffect(Source).FSavedColorMaterial;
    FSavedColorMode := TXAlphaFadeAnimationEffect(Source).FSavedColorMode;
    FSavedColorFace := TXAlphaFadeAnimationEffect(Source).FSavedColorFace;
    FSavedColor := TXAlphaFadeAnimationEffect(Source).FSavedColor;
    FSavedFrontAlpha := TXAlphaFadeAnimationEffect(Source).FSavedFrontAlpha;
    FSavedBackAlpha := TXAlphaFadeAnimationEffect(Source).FSavedBackAlpha;
  end;
  inherited Assign(Source);
end;
{ @end $6C98DC }

{ @routine $6C9A78 TXAlphaFadeAnimationEffect_FriendlyName }
class function TXAlphaFadeAnimationEffect.FriendlyName: AnsiString;
begin
  Result := 'AlphaFadeAnimationEffect';
end;
{ @end $6C9A78 }

{ @routine $6C9AB0 TXAlphaFadeAnimationEffect_FriendlyDescription }
class function TXAlphaFadeAnimationEffect.FriendlyDescription: AnsiString;
begin
  Result := 'alpha fade animation using frame as lerp factor';
end;
{ @end $6C9AB0 }

{ @routine $6C9AFC TXAlphaFadeAnimationEffect_UniqueItem }
class function TXAlphaFadeAnimationEffect.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $6C9AFC }

{ @routine $6C9B00 TXAlphaFadeAnimationEffect_SetBoolProperty }
procedure TXAlphaFadeAnimationEffect.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'InEnabled') then
    FInEnabled := Value
  else if SameText(Key, 'OutEnabled') then
    FOutEnabled := Value
  else if SameText(Key, 'ZWrite') or SameText(Key, 'UseZWrite') then
    FUseZWrite := Value
  else if SameText(Key, 'UseBlend') then
    FUseBlend := Value
  else if SameText(Key, 'UseAlpha') then
    FUseAlpha := Value
  else if SameText(Key, 'UseColor') then
    FUseColor := Value
  else if SameText(Key, 'UseCull') then
    FUseCull := Value
  else if SameText(Key, 'IgnoreFrameBlend') then
    FIgnoreFrameBlend := Value
  else if SameText(Key, 'RenderDeferred') or SameText(Key, 'Deferred') then
    SetDeferred(Value)
  else if SameText(Key, 'OnInEndReachedDisable') then
    FOnInEndReachedDisable := Value
  else if SameText(Key, 'OnInEndReachedFreeEffect') then
    FOnInEndReachedFreeEffect := Value
  else if SameText(Key, 'OnInEndReachedFreeOwner') then
    FOnInEndReachedFreeOwner := Value
  else if SameText(Key, 'OnOutEndReachedDisable') then
    FOnOutEndReachedDisable := Value
  else if SameText(Key, 'OnOutEndReachedFreeEffect') then
    FOnOutEndReachedFreeEffect := Value
  else if SameText(Key, 'OnOutEndReachedFreeOwner') then
    FOnOutEndReachedFreeOwner := Value
  else if SameText(Key, 'OnInEndReachedInvisible') then
    FOnInEndReachedInvisible := Value
  else if SameText(Key, 'OnOutEndReachedInvisible') then
    FOnOutEndReachedInvisible := Value
  else if SameText(Key, 'UseOwnerAlpha') then
    SetUseOwnerAlpha(Value);
end;
{ @end $6C9B00 }

{ @routine $6C9EE0 TXAlphaFadeAnimationEffect_SetIntProperty }
procedure TXAlphaFadeAnimationEffect.SetIntProperty(const Key: AnsiString; Value: Integer);
begin
  if SameText(Key, 'AnimIndOnly') then
    FAnimIndOnly := Value
  else if SameText(Key, 'AnimStartFrame') then
    FAnimStartFrame := Value
  else if SameText(Key, 'AnimEndFrame') then
    FAnimEndFrame := Value;
end;
{ @end $6C9EE0 }

{ @routine $6C9F70 TXAlphaFadeAnimationEffect_SetFloatProperty }
procedure TXAlphaFadeAnimationEffect.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'InStartTime') then
    FInStartTime := Value
  else if SameText(Key, 'InEndTime') then
    FInEndTime := Value
  else if SameText(Key, 'InStartAlpha') then
    FInStartAlpha := Value
  else if SameText(Key, 'InEndAlpha') then
    FInEndAlpha := Value
  else if SameText(Key, 'OutStartTime') then
    FOutStartTime := Value
  else if SameText(Key, 'OutEndTime') then
    FOutEndTime := Value
  else if SameText(Key, 'OutStartAlpha') then
    FOutStartAlpha := Value
  else if SameText(Key, 'OutEndAlpha') then
    FOutEndAlpha := Value;
end;
{ @end $6C9F70 }

{ @routine $6CA0F0 TXAlphaFadeAnimationEffect_SetStringProperty }
procedure TXAlphaFadeAnimationEffect.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'OnInStartReachedState') then
    FOnInStartReachedState := Value
  else if SameText(Key, 'OnInEndReachedState') then
    FOnInEndReachedState := Value
  else if SameText(Key, 'OnOutStartReachedState') then
    FOnOutStartReachedState := Value
  else if SameText(Key, 'OnOutEndReachedState') then
    FOnOutEndReachedState := Value
  else if SameText(Key, 'AnimNameOnly') then
    FAnimNameOnly := Value;
end;
{ @end $6CA0F0 }

{ @routine $6CA258 TXAlphaFadeAnimationEffect_SetVectorProperty }
procedure TXAlphaFadeAnimationEffect.SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(Key, 'Color') then
    SetVector(FColor, X, Y, Z, W);
end;
{ @end $6CA258 }

{ @routine $6CA29C TXAlphaFadeAnimationEffect_GetBoolProperty }
function TXAlphaFadeAnimationEffect.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'InEnabled') then
    Result := FInEnabled
  else if SameText(Key, 'OutEnabled') then
    Result := FOutEnabled
  else if SameText(Key, 'ZWrite') or SameText(Key, 'UseZWrite') then
    Result := FUseZWrite
  else if SameText(Key, 'UseBlend') then
    Result := FUseBlend
  else if SameText(Key, 'UseAlpha') then
    Result := FUseAlpha
  else if SameText(Key, 'UseColor') then
    Result := FUseColor
  else if SameText(Key, 'UseCull') then
    Result := FUseCull
  else if SameText(Key, 'IgnoreFrameBlend') then
    Result := FIgnoreFrameBlend
  else if SameText(Key, 'RenderDeferred') or SameText(Key, 'Deferred') then
    Result := FRenderDeferred
  else if SameText(Key, 'OnInEndReachedDisable') then
    Result := FOnInEndReachedDisable
  else if SameText(Key, 'OnInEndReachedFreeEffect') then
    Result := FOnInEndReachedFreeEffect
  else if SameText(Key, 'OnInEndReachedFreeOwner') then
    Result := FOnInEndReachedFreeOwner
  else if SameText(Key, 'OnOutEndReachedDisable') then
    Result := FOnOutEndReachedDisable
  else if SameText(Key, 'OnOutEndReachedFreeEffect') then
    Result := FOnOutEndReachedFreeEffect
  else if SameText(Key, 'OnOutEndReachedFreeOwner') then
    Result := FOnOutEndReachedFreeOwner
  else if SameText(Key, 'OnInEndReachedInvisible') then
    Result := FOnInEndReachedInvisible
  else if SameText(Key, 'OnOutEndReachedInvisible') then
    Result := FOnOutEndReachedInvisible
  else if SameText(Key, 'UseOwnerAlpha') then
    Result := FUseOwnerAlpha
  else Result := False;
end;
{ @end $6CA29C }

{ @routine $6CA66C TXAlphaFadeAnimationEffect_GetIntProperty }
function TXAlphaFadeAnimationEffect.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'AnimIndOnly') then
    Result := FAnimIndOnly
  else if SameText(Key, 'AnimStartFrame') then
    Result := FAnimStartFrame
  else if SameText(Key, 'AnimEndFrame') then
    Result := FAnimEndFrame
  else Result := 0;
end;
{ @end $6CA66C }

{ @routine $6CA6FC TXAlphaFadeAnimationEffect_GetFloatProperty }
function TXAlphaFadeAnimationEffect.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'InStartTime') then
    Result := FInStartTime
  else if SameText(Key, 'InEndTime') then
    Result := FInEndTime
  else if SameText(Key, 'InStartAlpha') then
    Result := FInStartAlpha
  else if SameText(Key, 'InEndAlpha') then
    Result := FInEndAlpha
  else if SameText(Key, 'OutStartTime') then
    Result := FOutStartTime
  else if SameText(Key, 'OutEndTime') then
    Result := FOutEndTime
  else if SameText(Key, 'OutStartAlpha') then
    Result := FOutStartAlpha
  else if SameText(Key, 'OutEndAlpha') then
    Result := FOutEndAlpha;
end;
{ @end $6CA6FC }

{ @routine $6CA87C TXAlphaFadeAnimationEffect_GetStringProperty }
function TXAlphaFadeAnimationEffect.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'OnInStartReachedState') then
    Result := FOnInStartReachedState
  else if SameText(Key, 'OnInEndReachedState') then
    Result := FOnInEndReachedState
  else if SameText(Key, 'OnOutStartReachedState') then
    Result := FOnOutStartReachedState
  else if SameText(Key, 'OnOutEndReachedState') then
    Result := FOnOutEndReachedState
  else if SameText(Key, 'AnimNameOnly') then
    Result := FAnimNameOnly
  else Result := '';
end;
{ @end $6CA87C }

{ @routine $6CA9B0 TXAlphaFadeAnimationEffect_GetVectorProperty }
procedure TXAlphaFadeAnimationEffect.GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single);
begin
  if SameText(Key, 'Color') then
    begin
      X := FColor[0];
      Y := FColor[1];
      Z := FColor[2];
      W := FColor[3];
    end;
end;
{ @end $6CA9B0 }

{ @routine $6CAA00 TXAlphaFadeAnimationEffect_LoadFromStruct }
function TXAlphaFadeAnimationEffect.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FOnInStartReachedState := Node.ReadAsString('OnInStartReachedState', FOnInStartReachedState);
    FOnInEndReachedState := Node.ReadAsString('OnInEndReachedState', FOnInEndReachedState);
    FOnOutStartReachedState := Node.ReadAsString('OnOutStartReachedState', FOnOutStartReachedState);
    FOnOutEndReachedState := Node.ReadAsString('OnOutEndReachedState', FOnOutEndReachedState);
    FOnInEndReachedDisable := Node.ReadAsBoolean('OnInEndReachedDisable', FOnInEndReachedDisable);
    FOnInEndReachedFreeEffect := Node.ReadAsBoolean('OnInEndReachedFreeEffect', FOnInEndReachedFreeEffect);
    FOnInEndReachedFreeOwner := Node.ReadAsBoolean('OnInEndReachedFreeOwner', FOnInEndReachedFreeOwner);
    FOnOutEndReachedDisable := Node.ReadAsBoolean('OnOutEndReachedDisable', FOnOutEndReachedDisable);
    FOnOutEndReachedFreeEffect := Node.ReadAsBoolean('OnOutEndReachedFreeEffect', FOnOutEndReachedFreeEffect);
    FOnOutEndReachedFreeOwner := Node.ReadAsBoolean('OnOutEndReachedFreeOwner', FOnOutEndReachedFreeOwner);
    FOnInEndReachedInvisible := Node.ReadAsBoolean('OnInEndReachedInvisible', FOnInEndReachedInvisible);
    FOnOutEndReachedInvisible := Node.ReadAsBoolean('OnOutEndReachedInvisible', FOnOutEndReachedInvisible);
    FInEnabled := Node.ReadAsBoolean('InEnabled', FInEnabled);
    FOutEnabled := Node.ReadAsBoolean('OutEnabled', FOutEnabled);
    FInStartTime := Node.ReadAsSingle('InStartTime', FInStartTime);
    FInEndTime := Node.ReadAsSingle('InEndTime', FInEndTime);
    FInStartAlpha := Node.ReadAsSingle('InStartAlpha', FInStartAlpha);
    FInEndAlpha := Node.ReadAsSingle('InEndAlpha', FInEndAlpha);
    FOutStartTime := Node.ReadAsSingle('OutStartTime', FOutStartTime);
    FOutEndTime := Node.ReadAsSingle('OutEndTime', FOutEndTime);
    FOutStartAlpha := Node.ReadAsSingle('OutStartAlpha', FOutStartAlpha);
    FOutEndAlpha := Node.ReadAsSingle('OutEndAlpha', FOutEndAlpha);
    FIgnoreFrameBlend := Node.ReadAsBoolean('IgnoreFrameBlend', FIgnoreFrameBlend);
    FAnimNameOnly := Node.ReadAsString('AnimNameOnly', FAnimNameOnly);
    FAnimIndOnly := Node.ReadAsInteger('AnimIndOnly', FAnimIndOnly);
    FAnimStartFrame := Node.ReadAsInteger('AnimStartFrame', FAnimStartFrame);
    FAnimEndFrame := Node.ReadAsInteger('AnimEndFrame', FAnimEndFrame);
    FUseZWrite := Node.ReadAsBoolean('ZWrite', FUseZWrite);
    FUseZWrite := Node.ReadAsBoolean('UseZWrite', FUseZWrite);
    FUseBlend := Node.ReadAsBoolean('UseBlend', FUseBlend);
    FUseAlpha := Node.ReadAsBoolean('UseAlpha', FUseAlpha);
    FUseColor := Node.ReadAsBoolean('UseColor', FUseColor);
    FUseCull := Node.ReadAsBoolean('UseCull', FUseCull);
    SetUseOwnerAlpha(Node.ReadAsBoolean('UseOwnerAlpha', FUseOwnerAlpha));
    FColor := Node.ReadAsColor('Color', FColor, 4);
    if Node.IsExists('RenderDeferred') then
      SetDeferred(Node.ReadAsBoolean('RenderDeferred', FRenderDeferred))
    else
      SetDeferred(Node.ReadAsBoolean('Deferred', FRenderDeferred));
    Result := True;
  end
  else Result := False;
end;
{ @end $6CAA00 }

{ @routine $6CB138 TXAlphaFadeAnimationEffect_SaveToStruct }
function TXAlphaFadeAnimationEffect.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsString('OnInStartReachedState', FOnInStartReachedState);
    Node.WriteAsString('OnInEndReachedState', FOnInEndReachedState);
    Node.WriteAsString('OnOutStartReachedState', FOnOutStartReachedState);
    Node.WriteAsString('OnOutEndReachedState', FOnOutEndReachedState);
    Node.WriteAsBoolean('OnInEndReachedDisable', FOnInEndReachedDisable);
    Node.WriteAsBoolean('OnInEndReachedFreeEffect', FOnInEndReachedFreeEffect);
    Node.WriteAsBoolean('OnInEndReachedFreeOwner', FOnInEndReachedFreeOwner);
    Node.WriteAsBoolean('OnOutEndReachedDisable', FOnOutEndReachedDisable);
    Node.WriteAsBoolean('OnOutEndReachedFreeEffect', FOnOutEndReachedFreeEffect);
    Node.WriteAsBoolean('OnOutEndReachedFreeOwner', FOnOutEndReachedFreeOwner);
    Node.WriteAsBoolean('OnInEndReachedInvisible', FOnInEndReachedInvisible);
    Node.WriteAsBoolean('OnOutEndReachedInvisible', FOnOutEndReachedInvisible);
    Node.WriteAsBoolean('InEnabled', FInEnabled);
    Node.WriteAsBoolean('OutEnabled', FOutEnabled);
    Node.WriteAsSingle('InStartTime', FInStartTime);
    Node.WriteAsSingle('InEndTime', FInEndTime);
    Node.WriteAsSingle('InStartAlpha', FInStartAlpha);
    Node.WriteAsSingle('InEndAlpha', FInEndAlpha);
    Node.WriteAsSingle('OutStartTime', FOutStartTime);
    Node.WriteAsSingle('OutEndTime', FOutEndTime);
    Node.WriteAsSingle('OutStartAlpha', FOutStartAlpha);
    Node.WriteAsSingle('OutEndAlpha', FOutEndAlpha);
    Node.WriteAsBoolean('IgnoreFrameBlend', FIgnoreFrameBlend);
    Node.WriteAsString('AnimNameOnly', FAnimNameOnly);
    Node.WriteAsInteger('AnimIndOnly', FAnimIndOnly);
    Node.WriteAsInteger('AnimStartFrame', FAnimStartFrame);
    Node.WriteAsInteger('AnimEndFrame', FAnimEndFrame);
    Node.WriteAsBoolean('UseZWrite', FUseZWrite);
    Node.WriteAsBoolean('UseBlend', FUseBlend);
    Node.WriteAsBoolean('UseAlpha', FUseAlpha);
    Node.WriteAsBoolean('UseColor', FUseColor);
    Node.WriteAsBoolean('UseCull', FUseCull);
    Node.WriteAsBoolean('UseOwnerAlpha', FUseOwnerAlpha);
    Node.WriteAsColor('Color', FColor, 4);
    Node.WriteAsBoolean('Deferred', FRenderDeferred);
    Result := True;
  end
  else Result := False;
end;
{ @end $6CB138 }

{ @routine $6CB770 TXAlphaFadeAnimationEffect_DoApplyDepth }
procedure TXAlphaFadeAnimationEffect.DoApplyDepth(var RCI: TRenderContextInfo);
begin
  if not FDepthApplied then
  begin
    FSavedZWrite := RCI.States.DepthWriteMask;
    if FSavedZWrite <> FUseZWrite then
    begin
      RCI.States.SetDepthWriteMask(FUseZWrite);
      FDepthApplied := True;
    end;
  end;
end;
{ @end $6CB770 }

{ @routine $6CB7B0 TXAlphaFadeAnimationEffect_DoApplyCull }
procedure TXAlphaFadeAnimationEffect.DoApplyCull(var RCI: TRenderContextInfo);
begin
  if not FCullApplied and FUseCull then
  begin
    FSavedCull := stCullFace in RCI.States.EnabledStates;
    if not FSavedCull then
    begin
      RCI.States.SetGLState(stCullFace);
      FCullApplied := True;
    end;
  end;
end;
{ @end $6CB7B0 }

{ @routine $6CB7F0 TXAlphaFadeAnimationEffect_DoApplyBlend }
procedure TXAlphaFadeAnimationEffect.DoApplyBlend(var RCI: TRenderContextInfo);
var
  UnusedLocal: array[0..3] of Byte;
begin
  if not FBlendApplied and FUseBlend and not RCI.IgnoreBlendingRequests then
  begin
    FSavedBlend := stBlend in RCI.States.EnabledStates;
    if not FSavedBlend then
    begin
      FSavedAlphaTest := stAlphaTest in RCI.States.EnabledStates;
      FSavedBlendSource := RCI.States.BlendSourceAlpha;
      FSavedBlendDest := RCI.States.BlendDestinationAlpha;
      FSavedAlphaFunc := RCI.States.AlphaFunction;
      FSavedAlphaRef := RCI.States.AlphaReference;
      RCI.States.SetGLState(stBlend);
      RCI.States.UnSetGLState(stAlphaTest);
      RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
      FBlendApplied := True;
    end;
  end;
end;
{ @end $6CB7F0 }

{ @routine $6CB898 TXAlphaFadeAnimationEffect_DoApplyAlpha }
procedure TXAlphaFadeAnimationEffect.DoApplyAlpha(var RCI: TRenderContextInfo);
var
  Alpha: Single;
begin
  if not FAlphaApplied and FUseAlpha then
  begin
    Alpha := GetAlphaFade;
    if Alpha >= 0 then
    begin
      FSavedFrontAlpha := RCI.States.GetGLMaterialAlphaChannel($404);
      FSavedBackAlpha := RCI.States.GetGLMaterialAlphaChannel($405);
      RCI.States.SetGLMaterialAlphaChannel($404, Alpha);
      RCI.States.SetGLMaterialAlphaChannel($405, Alpha);
      if FUseOwnerAlpha then SetOwnerAlphaBlend(Alpha);
      FAlphaApplied := True;
    end
    else if FUseOwnerAlpha then SetOwnerAlphaBlend(1);
  end;
end;
{ @end $6CB898 }

{ @routine $6CB94C TXAlphaFadeAnimationEffect_DoApplyColor }
procedure TXAlphaFadeAnimationEffect.DoApplyColor(var RCI: TRenderContextInfo);
var
  Alpha: Single;
  Color: TVector;
begin
  if FUseColor then
  begin
    FSavedColorMaterial := stColorMaterial in RCI.States.EnabledStates;
    FSavedColorFace := RCI.States.ColorMaterialFace;
    FSavedColorMode := RCI.States.ColorMaterialMode;
    glGetFloatv($0B00, @FSavedColor);
    RCI.States.SetGLState(stColorMaterial);
    RCI.States.SetGLColorMaterial($408, $1602);
    Alpha := GetAlphaFade;
    if Alpha >= 0 then
    begin
      if FUseOwnerAlpha then SetOwnerAlphaBlend(Alpha);
      Color := FColor;
      Color[3] := Alpha;
      glColor4fv(@Color);
    end
    else if FUseOwnerAlpha then SetOwnerAlphaBlend(1);
    FColorApplied := True;
  end;
end;
{ @end $6CB94C }

{ @routine $6CBA2C TXAlphaFadeAnimationEffect_DoApply }
procedure TXAlphaFadeAnimationEffect.DoApply(var RCI: TRenderContextInfo);
begin
  if not RCI.IgnoreMaterials then
  begin
    DoApplyDepth(RCI);
    DoApplyCull(RCI);
    DoApplyBlend(RCI);
    DoApplyAlpha(RCI);
    DoApplyColor(RCI);
  end;
end;
{ @end $6CBA2C }

{ @routine $6CBA6C TXAlphaFadeAnimationEffect_DoUnApplyDepth }
procedure TXAlphaFadeAnimationEffect.DoUnApplyDepth(var RCI: TRenderContextInfo);
begin
  if FDepthApplied then
  begin
    if FSavedZWrite <> FUseZWrite then RCI.States.SetDepthWriteMask(FSavedZWrite);
    FDepthApplied := False;
  end;
end;
{ @end $6CBA6C }

{ @routine $6CBA98 TXAlphaFadeAnimationEffect_DoUnApplyCull }
procedure TXAlphaFadeAnimationEffect.DoUnApplyCull(var RCI: TRenderContextInfo);
begin
  if FCullApplied then
  begin
    RCI.States.SetGLState(stCullFace, FSavedCull);
    FCullApplied := False;
  end;
end;
{ @end $6CBA98 }

{ @routine $6CBABC TXAlphaFadeAnimationEffect_DoUnApplyBlend }
procedure TXAlphaFadeAnimationEffect.DoUnApplyBlend(var RCI: TRenderContextInfo);
begin
  if FBlendApplied then
  begin
    RCI.States.SetGLState(stBlend, FSavedBlend);
    RCI.States.SetGLState(stAlphaTest, FSavedAlphaTest);
    RCI.States.SetBlendFunc(FSavedBlendSource, FSavedBlendDest);
    RCI.States.SetGLAlphaFunction(FSavedAlphaFunc, FSavedAlphaRef);
    FBlendApplied := False;
  end;
end;
{ @end $6CBABC }

{ @routine $6CBB10 TXAlphaFadeAnimationEffect_DoUnApplyAlpha }
procedure TXAlphaFadeAnimationEffect.DoUnApplyAlpha(var RCI: TRenderContextInfo);
begin
  if FAlphaApplied then
  begin
    RCI.States.SetGLMaterialAlphaChannel($404, FSavedFrontAlpha);
    RCI.States.SetGLMaterialAlphaChannel($405, FSavedBackAlpha);
    FAlphaApplied := False;
  end;
end;
{ @end $6CBB10 }

{ @routine $6CBB50 TXAlphaFadeAnimationEffect_DoUnApplyColor }
procedure TXAlphaFadeAnimationEffect.DoUnApplyColor(var RCI: TRenderContextInfo);
begin
  if FColorApplied then
  begin
    glColor4fv(@FSavedColor);
    RCI.States.SetGLColorMaterial(FSavedColorFace, FSavedColorMode);
    RCI.States.SetGLState(stColorMaterial, FSavedColorMaterial);
    FColorApplied := False;
  end;
end;
{ @end $6CBB50 }

{ @routine $6CBB9C TXAlphaFadeAnimationEffect_DoUnApply }
procedure TXAlphaFadeAnimationEffect.DoUnApply(var RCI: TRenderContextInfo);
begin
  DoUnApplyColor(RCI);
  DoUnApplyAlpha(RCI);
  DoUnApplyBlend(RCI);
  DoUnApplyCull(RCI);
  DoUnApplyDepth(RCI);
end;
{ @end $6CBB9C }

{ @routine $6CBBD4 TXAlphaFadeAnimationEffect_IsDrawArrays }
class function TXAlphaFadeAnimationEffect.IsDrawArrays: Boolean;
begin
  Result := True;
end;
{ @end $6CBBD4 }

{ @routine $6CBBD8 TXAlphaFadeAnimationEffect_GetAlphaFade }
function TXAlphaFadeAnimationEffect.GetAlphaFade: Single;
var
  Obj: TXGameObject;
  Fraction: Single;
begin
  Obj := TXGameObject(OwnerBaseSceneObject);
  if IsNeedFade then
  begin
    Fraction := Obj.FActor.GetCurrentFramePosition;
    if FInEnabled and (FInEndTime > FInStartTime) and (Fraction >= FInStartTime) and (Fraction <= FInEndTime) then
      Result := OSWGeometry.Lerp(FInStartAlpha, FInEndAlpha, (Fraction - FInStartTime) / (FInEndTime - FInStartTime))
    else if FOutEnabled and (FOutEndTime > FOutStartTime) and (Fraction >= FOutStartTime) and (Fraction <= FOutEndTime) then
      Result := OSWGeometry.Lerp(FOutStartAlpha, FOutEndAlpha, (Fraction - FOutStartTime) / (FOutEndTime - FOutStartTime))
    else Result := -1;
  end
  else Result := -1;
end;
{ @end $6CBBD8 }

{ @routine $6CBCC0 TXAlphaFadeAnimationEffect_PreRender }
procedure TXAlphaFadeAnimationEffect.PreRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  inherited;
  DoApply(RCI);
end;
{ @end $6CBCC0 }

{ @routine $6CBCDC TXAlphaFadeAnimationEffect_PostRender }
procedure TXAlphaFadeAnimationEffect.PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  inherited;
  DoUnApply(RCI);
end;
{ @end $6CBCDC }

{ @routine $6CBCF8 TXAlphaFadeAnimationEffect_PostRenderDrawArrays }
procedure TXAlphaFadeAnimationEffect.PostRenderDrawArrays(var RCI: TRenderContextInfo);
var
  Pool: TXMeshObjectsData;
  Actor: TXGameObject;
  Frame, Alpha: Single;
  VertexCount, I, Offset: Integer;
  Color: TVector;
  Mesh: TMeshObject;
  FaceGroup: TFGVertexIndexList;
begin
  inherited PostRenderDrawArrays(RCI);
  if RCI.IgnoreMaterials then Exit;
  Pool := GetCurrentDrawMeshObjectsData;
  if Pool <> nil then
  begin
    Pool.LibraryOwner.AddUniqEffect(Self);
    if Pool.PooledColors = nil then Pool.PooledColors := TVectorList.Create;
    Actor := TXGameObject(OwnerBaseSceneObject);
    with Actor.GetLODActor.GetMeshObjects do
      if MeshMode = 2 then
      begin
        Mesh := TSkinnedMeshObject(List^[0]);
        FaceGroup := TFGVertexIndexList(Mesh.FaceGroups.GetFaceGroup(0));
        VertexCount := FaceGroup.VertexIndices.Count;
      end
      else
      begin
        Mesh := TMorphableMeshObject(List^[0]);
        FaceGroup := TFGVertexIndexList(Mesh.FaceGroups.GetFaceGroup(0));
        VertexCount := FaceGroup.VertexIndices.Count;
      end;
    if Pool.PooledColors.Count < Pool.PooledPositions.Count then
    begin
      Offset := Pool.PooledColors.Count;
      Pool.PooledColors.SetCount(Pool.PooledPositions.Count);
      for I := Offset to Pool.PooledColors.Count - 1 do Pool.PooledColors.Data^[I] := FColor;
    end;
    Offset := Pool.PooledVertexCount - VertexCount;
    if IsNeedFade then
    begin
      Frame := Actor.FActor.GetCurrentFramePosition;
      if FInEnabled and (FInEndTime > FInStartTime) and (Frame >= FInStartTime) and (Frame <= FInEndTime) then
        Alpha := OSWGeometry.Lerp(FInStartAlpha, FInEndAlpha, (Frame - FInStartTime) / (FInEndTime - FInStartTime))
      else if FOutEnabled and (FOutEndTime > FOutStartTime) and (Frame >= FOutStartTime) and (Frame <= FOutEndTime) then
        Alpha := OSWGeometry.Lerp(FOutStartAlpha, FOutEndAlpha, (Frame - FOutStartTime) / (FOutEndTime - FOutStartTime))
      else Alpha := 1;
      if FUseOwnerAlpha then SetOwnerAlphaBlend(Alpha);
      if Actor.GetLODActor.GotColors then
      begin
        for I := 0 to VertexCount - 1 do
        begin
          Pool.PooledColors.Data^[Offset][3] := Pool.PooledColors.Data^[Offset][3] * Alpha;
          Offset := Offset + 1;
        end;
      end
      else
      begin
        Color := FColor;
        Color[3] := Alpha;
        for I := 0 to VertexCount - 1 do
        begin
          Pool.PooledColors.Data^[Offset] := Color;
          Offset := Offset + 1;
        end;
      end;
    end
    else if not Actor.GetLODActor.GotColors then
    begin
      if FUseOwnerAlpha then SetOwnerAlphaBlend(1);
      for I := 0 to VertexCount - 1 do
      begin
        Pool.PooledColors.Data^[Offset] := FColor;
        Offset := Offset + 1;
      end;
    end;
  end;
end;
{ @end $6CBCF8 }

{ @routine $6CBF90 TXAlphaFadeAnimationEffect_DoApplyDrawArrays }
procedure TXAlphaFadeAnimationEffect.DoApplyDrawArrays(var RCI: TRenderContextInfo);
begin
  DoApply(RCI);
end;
{ @end $6CBF90 }

{ @routine $6CBF98 TXAlphaFadeAnimationEffect_DoUnApplyDrawArrays }
procedure TXAlphaFadeAnimationEffect.DoUnApplyDrawArrays(var RCI: TRenderContextInfo);
begin
  DoUnApply(RCI);
end;
{ @end $6CBF98 }

{ @routine $6CBFA0 TXAlphaFadeAnimationEffect_BeforeDestroy }
procedure TXAlphaFadeAnimationEffect.BeforeDestroy;
begin
  if FUseOwnerAlpha then SetOwnerAlphaBlend(1);
end;
{ @end $6CBFA0 }

{ @routine $6CBFB4 TXZBufferEffect_WriteToFiler }
procedure TXZBufferEffect.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteBoolean(FZWrite);
  Writer.WriteBoolean(FZTest);
  Writer.WriteBoolean(FColorBuffer);
  Writer.WriteBoolean(FNoColorBuffer);
end;
{ @end $6CBFB4 }

{ @routine $6CBFF8 TXZBufferEffect_ReadFromFiler }
procedure TXZBufferEffect.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FZWrite := Reader.ReadBoolean;
  FZTest := Reader.ReadBoolean;
  FColorBuffer := Reader.ReadBoolean;
  FNoColorBuffer := Reader.ReadBoolean;
end;
{ @end $6CBFF8 }

{ @routine $6CC03C TXZBufferEffect_Create }
constructor TXZBufferEffect.Create(AOwner: TOSWCollection);
begin
  FZWrite := True;
  FZTest := True;
  FColorBuffer := True;
  FNoColorBuffer := False;
  inherited Create(AOwner);
end;
{ @end $6CC03C }

{ @routine $6CC084 TXZBufferEffect_Assign }
procedure TXZBufferEffect.Assign(Source: TPersistent);
begin
  if Source is TXZBufferEffect then
  begin
    FZWrite := TXZBufferEffect(Source).FZWrite;
    FZTest := TXZBufferEffect(Source).FZTest;
    FColorBuffer := TXZBufferEffect(Source).FColorBuffer;
    FNoColorBuffer := TXZBufferEffect(Source).FNoColorBuffer;
  end;
  inherited Assign(Source);
end;
{ @end $6CC084 }

{ @routine $6CC0C4 TXZBufferEffect_FriendlyName }
class function TXZBufferEffect.FriendlyName: AnsiString;
begin
  Result := 'ZBufferEffect';
end;
{ @end $6CC0C4 }

{ @routine $6CC0F0 TXZBufferEffect_FriendlyDescription }
class function TXZBufferEffect.FriendlyDescription: AnsiString;
begin
  Result := 'depth buffer functions';
end;
{ @end $6CC0F0 }

{ @routine $6CC124 TXZBufferEffect_UniqueItem }
class function TXZBufferEffect.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $6CC124 }

{ @routine $6CC128 TXZBufferEffect_SetBoolProperty }
procedure TXZBufferEffect.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'ZWrite') then
    FZWrite := Value
  else if SameText(Key, 'ZTest') then
    FZTest := Value
  else if SameText(Key, 'ColorBuffer') then
    FColorBuffer := Value
  else if SameText(Key, 'NoColorBuffer') then
    FNoColorBuffer := Value
  else if SameText(Key, 'RenderDeferred') or SameText(Key, 'Deferred') then
    SetDeferred(Value);
end;
{ @end $6CC128 }

{ @routine $6CC22C TXZBufferEffect_GetBoolProperty }
function TXZBufferEffect.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'ZWrite') then
    Result := FZWrite
  else if SameText(Key, 'ZTest') then
    Result := FZTest
  else if SameText(Key, 'ColorBuffer') then
    Result := FColorBuffer
  else if SameText(Key, 'NoColorBuffer') then
    Result := FNoColorBuffer
  else if SameText(Key, 'RenderDeferred') or SameText(Key, 'Deferred') then
    Result := FRenderDeferred
  else Result := False;
end;
{ @end $6CC22C }

{ @routine $6CC32C TXZBufferEffect_LoadFromStruct }
function TXZBufferEffect.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FZWrite := Node.ReadAsBoolean('ZWrite', FZWrite);
    FZTest := Node.ReadAsBoolean('ZTest', FZTest);
    FColorBuffer := Node.ReadAsBoolean('ColorBuffer', FColorBuffer);
    FNoColorBuffer := Node.ReadAsBoolean('NoColorBuffer', FNoColorBuffer);
    if Node.IsExists('RenderDeferred') then
      SetDeferred(Node.ReadAsBoolean('RenderDeferred', FRenderDeferred))
    else
      SetDeferred(Node.ReadAsBoolean('Deferred', FRenderDeferred));
    Result := True;
  end
  else Result := False;
end;
{ @end $6CC32C }

{ @routine $6CC4A8 TXZBufferEffect_SaveToStruct }
function TXZBufferEffect.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsBoolean('ZWrite', FZWrite);
    Node.WriteAsBoolean('ZTest', FZTest);
    Node.WriteAsBoolean('ColorBuffer', FColorBuffer);
    Node.WriteAsBoolean('NoColorBuffer', FNoColorBuffer);
    Node.WriteAsBoolean('Deferred', FRenderDeferred);
    Result := True;
  end
  else Result := False;
end;
{ @end $6CC4A8 }

{ @routine $6CC608 TXZBufferEffect_PreRender }
procedure TXZBufferEffect.PreRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  if (RCI.IgnoreMaterials or FColorBuffer) and ((not RCI.IgnoreMaterials) or FNoColorBuffer) then
  begin
    FSavedZWrite := RCI.States.DepthWriteMask;
    FSavedZTest := stDepthTest in RCI.States.EnabledStates;
    if FSavedZWrite <> FZWrite then RCI.States.SetDepthWriteMask(FZWrite);
    if FSavedZTest <> FZTest then RCI.States.SetGLState(stDepthTest, FZTest);
  end;
end;
{ @end $6CC608 }

{ @routine $6CC688 TXZBufferEffect_PostRender }
procedure TXZBufferEffect.PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  if (RCI.IgnoreMaterials or FColorBuffer) and ((not RCI.IgnoreMaterials) or FNoColorBuffer) then
  begin
    if FSavedZTest <> FZTest then RCI.States.SetGLState(stDepthTest, FSavedZTest);
    if FSavedZWrite <> FZWrite then RCI.States.SetDepthWriteMask(FSavedZWrite);
  end;
end;
{ @end $6CC688 }

{ @routine $6CC6E0 TXLifeColor_WriteToFiler }
procedure TXLifeColor.WriteToFiler(Filer: TWriter);
begin
  Filer.Write(FAmbient, SizeOf(FAmbient));
  Filer.Write(FDiffuse, SizeOf(FDiffuse));
  Filer.Write(FEmission, SizeOf(FEmission));
  Filer.Write(FSpecular, SizeOf(FSpecular));
  Filer.WriteSingle(FAlphaChannel);
  Filer.WriteInteger(FShininess);
  Filer.Write(FTexOffset, SizeOf(FTexOffset));
  Filer.Write(FTexScale, SizeOf(FTexScale));
  Filer.Write(FColor, SizeOf(FColor));
  Filer.WriteSingle(FTime);
  Filer.WriteSingle(FPower);
  Filer.WriteSingle(FSleep);
end;
{ @end $6CC6E0 }

{ @routine $6CC784 TXLifeColor_ReadFromFiler }
procedure TXLifeColor.ReadFromFiler(Filer: TReader);
begin
  Filer.Read(FAmbient, SizeOf(FAmbient));
  Filer.Read(FDiffuse, SizeOf(FDiffuse));
  Filer.Read(FEmission, SizeOf(FEmission));
  Filer.Read(FSpecular, SizeOf(FSpecular));
  FAlphaChannel := Filer.ReadSingle;
  FShininess := Filer.ReadInteger;
  Filer.Read(FTexOffset, SizeOf(FTexOffset));
  Filer.Read(FTexScale, SizeOf(FTexScale));
  Filer.Read(FColor, SizeOf(FColor));
  FTime := Filer.ReadSingle;
  FPower := Filer.ReadSingle;
  FSleep := Filer.ReadSingle;
end;
{ @end $6CC784 }

{ @routine $6CC82C TXLifeColor_LoadFromStruct }
procedure TXLifeColor.LoadFromStruct(Node: TOSWParserStruct);
begin
  FAmbient := Node.ReadAsVector('Ambient', FAmbient, 4);
  FDiffuse := Node.ReadAsVector('Diffuse', FDiffuse, 4);
  FEmission := Node.ReadAsVector('Emission', FEmission, 4);
  FSpecular := Node.ReadAsVector('Specular', FSpecular, 4);
  FAlphaChannel := Node.ReadAsSingle('AlphaChannel', FAlphaChannel);
  FShininess := Node.ReadAsInteger('Shininess', FShininess);
  FTexOffset := Node.ReadAsAffineVector('TexOffset', FTexOffset, 3);
  FTexScale := Node.ReadAsAffineVector('TexScale', FTexScale, 3);
  FColor := Node.ReadAsVector('Color', FColor, 4);
  FTime := Node.ReadAsSingle('Time', FTime);
  FPower := Node.ReadAsSingle('Power', FPower);
  FSleep := Node.ReadAsSingle('Sleep', FSleep);
end;
{ @end $6CC82C }

{ @routine $6CCA7C TXLifeColor_SaveToStruct }
procedure TXLifeColor.SaveToStruct(Node: TOSWParserStruct);
begin
  Node.WriteAsVector('Ambient', FAmbient, 4);
  Node.WriteAsVector('Diffuse', FDiffuse, 4);
  Node.WriteAsVector('Emission', FEmission, 4);
  Node.WriteAsVector('Specular', FSpecular, 4);
  Node.WriteAsSingle('AlphaChannel', FAlphaChannel);
  Node.WriteAsInteger('Shininess', FShininess);
  Node.WriteAsAffineVector('TexOffset', FTexOffset, 3);
  Node.WriteAsAffineVector('TexScale', FTexScale, 3);
  Node.WriteAsVector('Color', FColor, 4);
  Node.WriteAsSingle('Time', FTime);
  Node.WriteAsSingle('Power', FPower);
  Node.WriteAsSingle('Sleep', FSleep);
end;
{ @end $6CCA7C }

{ @routine $6CCC24 TXLifeColor_Create }
constructor TXLifeColor.Create;
begin
  FAmbient := OSWTexture.clrGray20;
  FDiffuse := OSWTexture.clrGray80;
  FEmission := OSWTexture.clrBlack;
  FSpecular := OSWTexture.clrBlack;
  FAlphaChannel := 1;
  FShininess := 1;
  FTexOffset := NullVector;
  FTexScale := XYZVector;
  FColor := clrWhite;
  FTime := 0;
  FPower := 1;
  FSleep := 0;
  inherited Create;
end;
{ @end $6CCC24 }

{ @routine $6CCCF8 TXLifeColor_Assign }
procedure TXLifeColor.Assign(Source: TXLifeColor);
begin
  if Assigned(Source) then
  begin
    FAmbient := Source.FAmbient;
    FDiffuse := Source.FDiffuse;
    FEmission := Source.FEmission;
    FSpecular := Source.FSpecular;
    FAlphaChannel := Source.FAlphaChannel;
    FShininess := Source.FShininess;
    FTexOffset := Source.FTexOffset;
    FTexScale := Source.FTexScale;
    FColor := Source.FColor;
    FTime := Source.FTime;
    FPower := Source.FPower;
    FSleep := Source.FSleep;
  end;
end;
{ @end $6CCCF8 }

{ @routine $6CCD78 TXLifeColorEffect_SetUseOwnerAlpha }
procedure TXLifeColorEffect.SetUseOwnerAlpha(Value: Boolean);
begin
  if Value <> FUseOwnerAlpha then
  begin
    FUseOwnerAlpha := Value;
    if not FUseOwnerAlpha then SetOwnerAlphaBlend(1);
  end;
end;
{ @end $6CCD78 }

{ @routine $6CCD98 TXLifeColorEffect_WriteToFiler }
procedure TXLifeColorEffect.WriteToFiler(Writer: TWriter);
var
  I: Integer;
  LifeColor: TXLifeColor;
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(1);
  Writer.WriteSingle(FDeltaTime);
  Writer.WriteSingle(FDeltaSleep);
  Writer.WriteInteger(FColors.Count);
  for I := 0 to FColors.Count - 1 do
  begin
    LifeColor := TXLifeColor(FColors.List^[I]);
    LifeColor.WriteToFiler(Writer);
  end;
  Writer.Write(FMaterialFlags, SizeOf(FMaterialFlags));
  Writer.Write(FFaceFlags, SizeOf(FFaceFlags));
  Writer.WriteInteger(FShaderID);
  Writer.WriteInteger(Ord(FBlendingMode));
  Writer.WriteInteger(Ord(FFaceCulling));
  Writer.WriteInteger(FCurrIndex);
  Writer.WriteBoolean(FEnable);
  Writer.WriteBoolean(FLoop);
  Writer.WriteBoolean(FLoopBackward);
  Writer.WriteBoolean(FBounceBackward);
  Writer.WriteBoolean(FZWrite);
  Writer.WriteBoolean(FZTest);
  Writer.Write(FTexScrollOffset, SizeOf(FTexScrollOffset));
  Writer.Write(FTexScrollCurrent, SizeOf(FTexScrollCurrent));
  Writer.WriteSingle(FTexScrollTime);
  Writer.WriteSingle(FTexScrollDelta);
  Writer.WriteString(FOnStartReachedState);
  Writer.WriteString(FOnEndReachedState);
  Writer.WriteBoolean(FOnEndReachedDisable);
  Writer.WriteBoolean(FOnEndReachedFreeEffect);
  Writer.WriteBoolean(FOnEndReachedFreeOwner);
  Writer.WriteBoolean(FOnEndReachedInvisible);
  Writer.WriteString(FOnChangeReachedState);
  if Assigned(FOnReachedObject) then
  begin
    Writer.WriteBoolean(TXGameObject(FOnReachedObject).FActive);
    Writer.WriteInteger(TXGameObject(FOnReachedObject).FUniqueID);
    Writer.WriteString(TXGameObject(FOnReachedObject).GetPlayerName);
    Writer.WriteString(TXGameObject(FOnReachedObject).GetCustomName);
    if not TXGameObject(FOnReachedObject).FActive then
    begin
      Writer.WriteInteger(TXGameObject(FOnReachedObject).GetRootParent.FUniqueID);
      Writer.WriteString(TXGameObject(FOnReachedObject).GetRootParent.GetPlayerName);
      Writer.WriteString(TXGameObject(FOnReachedObject).GetRootParent.GetCustomName);
    end else begin
      Writer.WriteInteger(0);
      Writer.WriteString('');
      Writer.WriteString('');
    end;
  end else begin
    Writer.WriteBoolean(False);
    Writer.WriteInteger(0);
    Writer.WriteString('');
    Writer.WriteString('');
    Writer.WriteInteger(0);
    Writer.WriteString('');
    Writer.WriteString('');
  end;
  Writer.WriteBoolean(FUseOwnerAlpha);
end;
{ @end $6CCD98 }

{ @routine $6CD054 TXLifeColorEffect_ReadFromFiler }
procedure TXLifeColorEffect.ReadFromFiler(Reader: TReader);
var
  UnusedColor: TVector;
  Version, I: Integer;
  LifeColor: TXLifeColor;
  IsParent: Boolean;
  ObjectID: Integer;
  PlayerName, CustomName: AnsiString;
  RootID: Integer;
  RootPlayer, RootName: AnsiString;
  Root: TXGameObject;
begin
  inherited ReadFromFiler(Reader);
  Version := Reader.ReadInteger;
  FDeltaTime := Reader.ReadSingle;
  FDeltaSleep := Reader.ReadSingle;
  Clear;
  for I := 0 to Reader.ReadInteger - 1 do
  begin
    LifeColor := Add;
    LifeColor.ReadFromFiler(Reader);
  end;
  Reader.Read(FMaterialFlags, SizeOf(FMaterialFlags));
  Reader.Read(FFaceFlags, SizeOf(FFaceFlags));
  FShaderID := Reader.ReadInteger;
  FBlendingMode := TBlendingMode(Reader.ReadInteger);
  FFaceCulling := TFaceCulling(Reader.ReadInteger);
  FCurrIndex := Reader.ReadInteger;
  FEnable := Reader.ReadBoolean;
  FLoop := Reader.ReadBoolean;
  FLoopBackward := Reader.ReadBoolean;
  FBounceBackward := Reader.ReadBoolean;
  FZWrite := Reader.ReadBoolean;
  FZTest := Reader.ReadBoolean;
  Reader.Read(FTexScrollOffset, SizeOf(FTexScrollOffset));
  Reader.Read(FTexScrollCurrent, SizeOf(FTexScrollCurrent));
  FTexScrollTime := Reader.ReadSingle;
  FTexScrollDelta := Reader.ReadSingle;
  FOnStartReachedState := Reader.ReadString;
  FOnEndReachedState := Reader.ReadString;
  FOnEndReachedDisable := Reader.ReadBoolean;
  FOnEndReachedFreeEffect := Reader.ReadBoolean;
  FOnEndReachedFreeOwner := Reader.ReadBoolean;
  FOnEndReachedInvisible := Reader.ReadBoolean;
  FOnChangeReachedState := Reader.ReadString;
  FOnReachedObject := nil;
  IsParent := Reader.ReadBoolean;
  ObjectID := Reader.ReadInteger;
  PlayerName := Reader.ReadString;
  CustomName := Reader.ReadString;
  RootID := Reader.ReadInteger;
  RootPlayer := Reader.ReadString;
  RootName := Reader.ReadString;
  if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
  begin
    if IsParent then
    begin
      if ObjectID > 0 then FOnReachedObject := gProject.GetSpacePartition.GetGameObjectByUniqueID(ObjectID)
      else if CustomName <> '' then FOnReachedObject := gProject.FPlayers.GetGameObject(PlayerName, CustomName);
    end else begin
      if RootID > 0 then Root := TXGameObject(gProject.GetSpacePartition.GetGameObjectByUniqueID(RootID))
      else if RootName <> '' then Root := TXGameObject(gProject.FPlayers.GetGameObject(RootPlayer, RootName))
      else Root := nil;
      if Assigned(Root) and (CustomName <> '') then FOnReachedObject := Root.FindChildGameObject(CustomName, True);
    end;
  end;
  FFadeOwner := nil;
  if Version > 0 then SetUseOwnerAlpha(Reader.ReadBoolean);
end;
{ @end $6CD054 }

{ @routine $6CD348 TXLifeColorEffect_GetUseAmbient }
function TXLifeColorEffect.GetUseAmbient: Boolean;
begin
  Result := ulcAmbient in FMaterialFlags;
end;
{ @end $6CD348 }

{ @routine $6CD350 TXLifeColorEffect_SetUseAmbient }
procedure TXLifeColorEffect.SetUseAmbient(Value: Boolean);
begin
  if Value then
    Include(FMaterialFlags, ulcAmbient)
  else
    Exclude(FMaterialFlags, ulcAmbient);
end;
{ @end $6CD350 }

{ @routine $6CD368 TXLifeColorEffect_GetUseDiffuse }
function TXLifeColorEffect.GetUseDiffuse: Boolean;
begin
  Result := ulcDiffuse in FMaterialFlags;
end;
{ @end $6CD368 }

{ @routine $6CD370 TXLifeColorEffect_SetUseDiffuse }
procedure TXLifeColorEffect.SetUseDiffuse(Value: Boolean);
begin
  if Value then
    Include(FMaterialFlags, ulcDiffuse)
  else
    Exclude(FMaterialFlags, ulcDiffuse);
end;
{ @end $6CD370 }

{ @routine $6CD388 TXLifeColorEffect_GetUseEmission }
function TXLifeColorEffect.GetUseEmission: Boolean;
begin
  Result := ulcEmission in FMaterialFlags;
end;
{ @end $6CD388 }

{ @routine $6CD390 TXLifeColorEffect_SetUseEmission }
procedure TXLifeColorEffect.SetUseEmission(Value: Boolean);
begin
  if Value then
    Include(FMaterialFlags, ulcEmission)
  else
    Exclude(FMaterialFlags, ulcEmission);
end;
{ @end $6CD390 }

{ @routine $6CD3A8 TXLifeColorEffect_GetUseSpecular }
function TXLifeColorEffect.GetUseSpecular: Boolean;
begin
  Result := ulcSpecular in FMaterialFlags;
end;
{ @end $6CD3A8 }

{ @routine $6CD3B0 TXLifeColorEffect_SetUseSpecular }
procedure TXLifeColorEffect.SetUseSpecular(Value: Boolean);
begin
  if Value then
    Include(FMaterialFlags, ulcSpecular)
  else
    Exclude(FMaterialFlags, ulcSpecular);
end;
{ @end $6CD3B0 }

{ @routine $6CD3C8 TXLifeColorEffect_GetUseAlphaChannel }
function TXLifeColorEffect.GetUseAlphaChannel: Boolean;
begin
  Result := ulcAlphaChannel in FMaterialFlags;
end;
{ @end $6CD3C8 }

{ @routine $6CD3D0 TXLifeColorEffect_SetUseAlphaChannel }
procedure TXLifeColorEffect.SetUseAlphaChannel(Value: Boolean);
begin
  if Value then
    Include(FMaterialFlags, ulcAlphaChannel)
  else
    Exclude(FMaterialFlags, ulcAlphaChannel);
end;
{ @end $6CD3D0 }

{ @routine $6CD3E8 TXLifeColorEffect_GetUseShininess }
function TXLifeColorEffect.GetUseShininess: Boolean;
begin
  Result := ulcShininess in FMaterialFlags;
end;
{ @end $6CD3E8 }

{ @routine $6CD3F0 TXLifeColorEffect_SetUseShininess }
procedure TXLifeColorEffect.SetUseShininess(Value: Boolean);
begin
  if Value then
    Include(FMaterialFlags, ulcShininess)
  else
    Exclude(FMaterialFlags, ulcShininess);
end;
{ @end $6CD3F0 }

{ @routine $6CD408 TXLifeColorEffect_GetUseTexOffset }
function TXLifeColorEffect.GetUseTexOffset: Boolean;
begin
  Result := ulcTexOffset in FMaterialFlags;
end;
{ @end $6CD408 }

{ @routine $6CD410 TXLifeColorEffect_SetUseTexOffset }
procedure TXLifeColorEffect.SetUseTexOffset(Value: Boolean);
begin
  if Value then
    Include(FMaterialFlags, ulcTexOffset)
  else
    Exclude(FMaterialFlags, ulcTexOffset);
end;
{ @end $6CD410 }

{ @routine $6CD428 TXLifeColorEffect_GetUseTexScale }
function TXLifeColorEffect.GetUseTexScale: Boolean;
begin
  Result := ulcTexScale in FMaterialFlags;
end;
{ @end $6CD428 }

{ @routine $6CD430 TXLifeColorEffect_SetUseTexScale }
procedure TXLifeColorEffect.SetUseTexScale(Value: Boolean);
begin
  if Value then
    Include(FMaterialFlags, ulcTexScale)
  else
    Exclude(FMaterialFlags, ulcTexScale);
end;
{ @end $6CD430 }

{ @routine $6CD448 TXLifeColorEffect_GetUseShaderID }
function TXLifeColorEffect.GetUseShaderID: Boolean;
begin
  Result := ulcShaderID in FMaterialFlags;
end;
{ @end $6CD448 }

{ @routine $6CD450 TXLifeColorEffect_SetUseShaderID }
procedure TXLifeColorEffect.SetUseShaderID(Value: Boolean);
begin
  if Value then
    Include(FMaterialFlags, ulcShaderID)
  else
    Exclude(FMaterialFlags, ulcShaderID);
end;
{ @end $6CD450 }

{ @routine $6CD468 TXLifeColorEffect_GetUseBlendMode }
function TXLifeColorEffect.GetUseBlendMode: Boolean;
begin
  Result := ulcBlendMode in FMaterialFlags;
end;
{ @end $6CD468 }

{ @routine $6CD470 TXLifeColorEffect_SetUseBlendMode }
procedure TXLifeColorEffect.SetUseBlendMode(Value: Boolean);
begin
  if Value then
    Include(FMaterialFlags, ulcBlendMode)
  else
    Exclude(FMaterialFlags, ulcBlendMode);
end;
{ @end $6CD470 }

{ @routine $6CD488 TXLifeColorEffect_GetUseColor }
function TXLifeColorEffect.GetUseColor: Boolean;
begin
  Result := ulcColor in FMaterialFlags;
end;
{ @end $6CD488 }

{ @routine $6CD490 TXLifeColorEffect_SetUseColor }
procedure TXLifeColorEffect.SetUseColor(Value: Boolean);
begin
  if Value then
    Include(FMaterialFlags, ulcColor)
  else
    Exclude(FMaterialFlags, ulcColor);
end;
{ @end $6CD490 }

{ @routine $6CD4A8 TXLifeColorEffect_GetUseJustColorIfNoLight }
function TXLifeColorEffect.GetUseJustColorIfNoLight: Boolean;
begin
  Result := ulcJustColorIfNoLight in FMaterialFlags;
end;
{ @end $6CD4A8 }

{ @routine $6CD4B0 TXLifeColorEffect_SetUseJustColorIfNoLight }
procedure TXLifeColorEffect.SetUseJustColorIfNoLight(Value: Boolean);
begin
  if Value then
    Include(FMaterialFlags, ulcJustColorIfNoLight)
  else
    Exclude(FMaterialFlags, ulcJustColorIfNoLight);
end;
{ @end $6CD4B0 }

{ @routine $6CD4C8 TXLifeColorEffect_GetUseFrontFace }
function TXLifeColorEffect.GetUseFrontFace: Boolean;
begin
  Result := ulfFront in FFaceFlags;
end;
{ @end $6CD4C8 }

{ @routine $6CD4D0 TXLifeColorEffect_SetUseFrontFace }
procedure TXLifeColorEffect.SetUseFrontFace(Value: Boolean);
begin
  if Value then
    Include(FFaceFlags, ulfFront)
  else
    Exclude(FFaceFlags, ulfFront);
end;
{ @end $6CD4D0 }

{ @routine $6CD4E4 TXLifeColorEffect_GetUseBackFace }
function TXLifeColorEffect.GetUseBackFace: Boolean;
begin
  Result := ulfBack in FFaceFlags;
end;
{ @end $6CD4E4 }

{ @routine $6CD4EC TXLifeColorEffect_SetUseBackFace }
procedure TXLifeColorEffect.SetUseBackFace(Value: Boolean);
begin
  if Value then
    Include(FFaceFlags, ulfBack)
  else
    Exclude(FFaceFlags, ulfBack);
end;
{ @end $6CD4EC }

{ @routine $6CD500 TXLifeColorEffect_GetUseIgnoreFog }
function TXLifeColorEffect.GetUseIgnoreFog: Boolean;
begin
  Result := ulcIgnoreFog in FMaterialFlags;
end;
{ @end $6CD500 }

{ @routine $6CD508 TXLifeColorEffect_SetUseIgnoreFog }
procedure TXLifeColorEffect.SetUseIgnoreFog(Value: Boolean);
begin
  if Value then
    Include(FMaterialFlags, ulcIgnoreFog)
  else
    Exclude(FMaterialFlags, ulcIgnoreFog);
end;
{ @end $6CD508 }

{ @routine $6CD520 TXLifeColorEffect_GetUseNoLighting }
function TXLifeColorEffect.GetUseNoLighting: Boolean;
begin
  Result := ulcNoLighting in FMaterialFlags;
end;
{ @end $6CD520 }

{ @routine $6CD528 TXLifeColorEffect_SetUseNoLighting }
procedure TXLifeColorEffect.SetUseNoLighting(Value: Boolean);
begin
  if Value then
    Include(FMaterialFlags, ulcNoLighting)
  else
    Exclude(FMaterialFlags, ulcNoLighting);
end;
{ @end $6CD528 }

{ @routine $6CD540 TXLifeColorEffect_GetUseCullFace }
function TXLifeColorEffect.GetUseCullFace: Boolean;
begin
  Result := ulcCullFace in FMaterialFlags;
end;
{ @end $6CD540 }

{ @routine $6CD548 TXLifeColorEffect_SetUseCullFace }
procedure TXLifeColorEffect.SetUseCullFace(Value: Boolean);
begin
  if Value then
    Include(FMaterialFlags, ulcCullFace)
  else
    Exclude(FMaterialFlags, ulcCullFace);
end;
{ @end $6CD548 }

{ @routine $6CD560 TXLifeColorEffect_DoNextIndex }
procedure TXLifeColorEffect.DoNextIndex;
var
  Previous: Integer;
  Actor: TXGameObject;
begin
  Previous := FCurrIndex;
  FCurrIndex := GetNextIndex;
  if (Count > 1) and FLoop then
  begin
    if FLoopBackward then FBounceBackward := not FBounceBackward;
    if FBounceBackward and (FCurrIndex = 0) then FCurrIndex := Count - 1
    else if not FBounceBackward and (FCurrIndex = Count - 1) then FCurrIndex := 0;
  end;
  if Previous <> FCurrIndex then
  begin
    if FOnReachedObject <> nil then Actor := TXGameObject(FOnReachedObject)
    else if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then Actor := TXGameObject(OwnerBaseSceneObject);
    if Actor <> nil then
    begin
      if FOnChangeReachedState <> '' then Actor.ExecuteState(FOnChangeReachedState);
      if (FCurrIndex = 0) and (FOnStartReachedState <> '') then Actor.ExecuteState(FOnStartReachedState)
      else if (FCurrIndex = Count - 1) and (FOnEndReachedState <> '') then Actor.ExecuteState(FOnEndReachedState);
    end;
    if FCurrIndex = Count - 1 then
    begin
      if FOnEndReachedDisable then FEnable := False;
      if FOnEndReachedInvisible then OwnerBaseSceneObject.SetVisible(False);
      if gProject <> nil then
      begin
        if FOnEndReachedFreeEffect then gProject.GetSpacePartition.AddToDestroyList(Self);
        if FOnEndReachedFreeOwner then gProject.GetSpacePartition.AddToDestroyList(OwnerBaseSceneObject);
      end;
    end;
  end;
end;
{ @end $6CD560 }

{ @routine $6CD6BC TXLifeColorEffect_GetNextIndex }
function TXLifeColorEffect.GetNextIndex: Integer;
begin
  if Count = 1 then Result := 0
  else if Count > 1 then
  begin
    if FBounceBackward then Result := FCurrIndex - 1 else Result := FCurrIndex + 1;
    Result := ClampValue(Result, 0, Count - 1);
  end
  else Result := -1;
end;
{ @end $6CD6BC }

{ @routine $6CD708 TXLifeColorEffect_GetCurrLifeColor }
function TXLifeColorEffect.GetCurrLifeColor: TXLifeColor;
var Index: Integer;
begin
  Index := ClampValue(FCurrIndex, 0, Count - 1);
  if (Index >= 0) and (Index < Count) then
    Result := TXLifeColor(FColors.List^[Index])
  else Result := nil;
end;
{ @end $6CD708 }

{ @routine $6CD744 TXLifeColorEffect_GetNextLifeColor }
function TXLifeColorEffect.GetNextLifeColor: TXLifeColor;
var Index: Integer;
begin
  Index := GetNextIndex;
  if (Index >= 0) and (Index < Count) then
    Result := TXLifeColor(FColors.List^[Index])
  else Result := nil;
end;
{ @end $6CD744 }

{ @routine $6CD774 TXLifeColorEffect_GetCurrColorVector }
function TXLifeColorEffect.GetCurrColorVector: TVector;
var Current, Next: TXLifeColor;
begin
  Current := GetCurrLifeColor;
  Next := GetNextLifeColor;
  if Assigned(Current) then Result := Current.FColor
  else if Assigned(Next) then Result := Next.FColor
  else Result := clrWhite;
end;
{ @end $6CD774 }

{ @routine $6CD7B4 TXLifeColorEffect_GetNextColorVector }
function TXLifeColorEffect.GetNextColorVector: TVector;
var Current, Next: TXLifeColor;
begin
  Current := GetCurrLifeColor;
  Next := GetNextLifeColor;
  if Assigned(Next) then Result := Next.FColor
  else if Assigned(Current) then Result := Current.FColor
  else Result := clrWhite;
end;
{ @end $6CD7B4 }

{ @routine $6CD7F4 TXLifeColorEffect_GetCurrAmbientVector }
function TXLifeColorEffect.GetCurrAmbientVector: TVector;
var Current, Next: TXLifeColor;
begin
  Current := GetCurrLifeColor;
  Next := GetNextLifeColor;
  if Assigned(Current) then Result := Current.FAmbient
  else if Assigned(Next) then Result := Next.FAmbient
  else Result := clrWhite;
end;
{ @end $6CD7F4 }

{ @routine $6CD834 TXLifeColorEffect_GetNextAmbientVector }
function TXLifeColorEffect.GetNextAmbientVector: TVector;
var Current, Next: TXLifeColor;
begin
  Current := GetCurrLifeColor;
  Next := GetNextLifeColor;
  if Assigned(Next) then Result := Next.FAmbient
  else if Assigned(Current) then Result := Current.FAmbient
  else Result := clrWhite;
end;
{ @end $6CD834 }

{ @routine $6CD874 TXLifeColorEffect_GetCurrDiffuseVector }
function TXLifeColorEffect.GetCurrDiffuseVector: TVector;
var Current, Next: TXLifeColor;
begin
  Current := GetCurrLifeColor;
  Next := GetNextLifeColor;
  if Assigned(Current) then Result := Current.FDiffuse
  else if Assigned(Next) then Result := Next.FDiffuse
  else Result := clrWhite;
end;
{ @end $6CD874 }

{ @routine $6CD8B4 TXLifeColorEffect_GetNextDiffuseVector }
function TXLifeColorEffect.GetNextDiffuseVector: TVector;
var Current, Next: TXLifeColor;
begin
  Current := GetCurrLifeColor;
  Next := GetNextLifeColor;
  if Assigned(Next) then Result := Next.FDiffuse
  else if Assigned(Current) then Result := Current.FDiffuse
  else Result := clrWhite;
end;
{ @end $6CD8B4 }

{ @routine $6CD8F4 TXLifeColorEffect_GetCurrEmissionVector }
function TXLifeColorEffect.GetCurrEmissionVector: TVector;
var Current, Next: TXLifeColor;
begin
  Current := GetCurrLifeColor;
  Next := GetNextLifeColor;
  if Assigned(Current) then Result := Current.FEmission
  else if Assigned(Next) then Result := Next.FEmission
  else Result := clrWhite;
end;
{ @end $6CD8F4 }

{ @routine $6CD934 TXLifeColorEffect_GetNextEmissionVector }
function TXLifeColorEffect.GetNextEmissionVector: TVector;
var Current, Next: TXLifeColor;
begin
  Current := GetCurrLifeColor;
  Next := GetNextLifeColor;
  if Assigned(Next) then Result := Next.FEmission
  else if Assigned(Current) then Result := Current.FEmission
  else Result := clrWhite;
end;
{ @end $6CD934 }

{ @routine $6CD974 TXLifeColorEffect_GetCurrSpecularVector }
function TXLifeColorEffect.GetCurrSpecularVector: TVector;
var Current, Next: TXLifeColor;
begin
  Current := GetCurrLifeColor;
  Next := GetNextLifeColor;
  if Assigned(Current) then Result := Current.FSpecular
  else if Assigned(Next) then Result := Next.FSpecular
  else Result := clrWhite;
end;
{ @end $6CD974 }

{ @routine $6CD9B4 TXLifeColorEffect_GetNextSpecularVector }
function TXLifeColorEffect.GetNextSpecularVector: TVector;
var Current, Next: TXLifeColor;
begin
  Current := GetCurrLifeColor;
  Next := GetNextLifeColor;
  if Assigned(Next) then Result := Next.FSpecular
  else if Assigned(Current) then Result := Current.FSpecular
  else Result := clrWhite;
end;
{ @end $6CD9B4 }

{ @routine $6CD9F4 TXLifeColorEffect_GetCurrAlphaChannel }
function TXLifeColorEffect.GetCurrAlphaChannel: Single;
var Current, Next: TXLifeColor;
begin
  Current := GetCurrLifeColor;
  Next := GetNextLifeColor;
  if Assigned(Current) then Result := Current.FAlphaChannel
  else if Assigned(Next) then Result := Next.FAlphaChannel
  else Result := 1;
end;
{ @end $6CD9F4 }

{ @routine $6CDA30 TXLifeColorEffect_GetNextAlphaChannel }
function TXLifeColorEffect.GetNextAlphaChannel: Single;
var Current, Next: TXLifeColor;
begin
  Current := GetCurrLifeColor;
  Next := GetNextLifeColor;
  if Assigned(Next) then Result := Next.FAlphaChannel
  else if Assigned(Current) then Result := Current.FAlphaChannel
  else Result := 1;
end;
{ @end $6CDA30 }

{ @routine $6CDA6C TXLifeColorEffect_GetCurrShininess }
function TXLifeColorEffect.GetCurrShininess: Integer;
var Current, Next: TXLifeColor;
begin
  Current := GetCurrLifeColor;
  Next := GetNextLifeColor;
  if Assigned(Current) then Result := Current.FShininess
  else if Assigned(Next) then Result := Next.FShininess
  else Result := 0;
end;
{ @end $6CDA6C }

{ @routine $6CDA98 TXLifeColorEffect_GetNextShininess }
function TXLifeColorEffect.GetNextShininess: Integer;
var Current, Next: TXLifeColor;
begin
  Current := GetCurrLifeColor;
  Next := GetNextLifeColor;
  if Assigned(Next) then Result := Next.FShininess
  else if Assigned(Current) then Result := Current.FShininess
  else Result := 0;
end;
{ @end $6CDA98 }

{ @routine $6CDAC4 TXLifeColorEffect_GetCurrTexOffsetVector }
function TXLifeColorEffect.GetCurrTexOffsetVector: TAffineVector;
var Current, Next: TXLifeColor;
begin
  Current := GetCurrLifeColor;
  Next := GetNextLifeColor;
  if Assigned(Current) then Result := Current.FTexOffset
  else if Assigned(Next) then Result := Next.FTexOffset
  else Result := NullVector;
end;
{ @end $6CDAC4 }

{ @routine $6CDB24 TXLifeColorEffect_GetNextTexOffsetVector }
function TXLifeColorEffect.GetNextTexOffsetVector: TAffineVector;
var Current, Next: TXLifeColor;
begin
  Current := GetCurrLifeColor;
  Next := GetNextLifeColor;
  if Assigned(Next) then Result := Next.FTexOffset
  else if Assigned(Current) then Result := Current.FTexOffset
  else Result := NullVector;
end;
{ @end $6CDB24 }

{ @routine $6CDB84 TXLifeColorEffect_GetCurrTexScaleVector }
function TXLifeColorEffect.GetCurrTexScaleVector: TAffineVector;
var Current, Next: TXLifeColor;
begin
  Current := GetCurrLifeColor;
  Next := GetNextLifeColor;
  if Assigned(Current) then Result := Current.FTexScale
  else if Assigned(Next) then Result := Next.FTexScale
  else Result := NullVector;
end;
{ @end $6CDB84 }

{ @routine $6CDBE4 TXLifeColorEffect_GetNextTexScaleVector }
function TXLifeColorEffect.GetNextTexScaleVector: TAffineVector;
var Current, Next: TXLifeColor;
begin
  Current := GetCurrLifeColor;
  Next := GetNextLifeColor;
  if Assigned(Next) then Result := Next.FTexScale
  else if Assigned(Current) then Result := Current.FTexScale
  else Result := NullVector;
end;
{ @end $6CDBE4 }

{ @routine $6CDC44 TXLifeColorEffect_RegisterFreeCallback }
procedure TXLifeColorEffect.RegisterFreeCallback(Callback: TNotifyEvent);
var
  N: Integer;
begin
  N := Length(FFreeCallbacks);
  SetLength(FFreeCallbacks, N + 1);
  FFreeCallbacks[N] := Callback;
end;
{ @end $6CDC44 }

{ @routine $6CDC90 TXLifeColorEffect_UnregisterFreeCallback }
procedure TXLifeColorEffect.UnregisterFreeCallback(Callback: TNotifyEvent);
var
  I, J, N: Integer;
  Reference, Current: TMethod;
begin
  Reference := TMethod(Callback);
  N := Length(FFreeCallbacks);
  for I := 0 to N - 1 do
  begin
    Current := TMethod(FFreeCallbacks[I]);
    if CompareMem(@Current, @Reference, SizeOf(TMethod)) then
    begin
      for J := I + 1 to N - 1 do FFreeCallbacks[J - 1] := FFreeCallbacks[J];
      SetLength(FFreeCallbacks, N - 1);
      Break;
    end;
  end;
end;
{ @end $6CDC90 }

{ @routine $6CDD50 TXLifeColorEffect_FreeCallbacks }
procedure TXLifeColorEffect.FreeCallbacks;
begin
  while Length(FFreeCallbacks) > 0 do
  begin
    FFreeCallbacks[High(FFreeCallbacks)](Self);
    SetLength(FFreeCallbacks, Length(FFreeCallbacks) - 1);
  end;
end;
{ @end $6CDD50 }

{ @routine $6CDDAC TXLifeColorEffect_Create }
constructor TXLifeColorEffect.Create(AOwner: TOSWCollection);
begin
  FDeltaTime := 0;
  FDeltaSleep := 0;
  FColors := TPersistentObjectList.Create;
  FMaterialFlags := [ulcDiffuse, ulcEmission, ulcJustColorIfNoLight];
  FFaceFlags := [ulfFront, ulfBack];
  FShaderID := -2;
  FBlendingMode := bmTransparency;
  FFaceCulling := fcCull;
  FCurrIndex := -1;
  FEnable := True;
  FLoop := True;
  FLoopBackward := False;
  FBounceBackward := False;
  FZWrite := True;
  FZTest := True;
  FTexScrollOffset := NullVector;
  FTexScrollCurrent := NullVector;
  FTexScrollTime := 0;
  FTexScrollDelta := 0;
  FOnStartReachedState := '';
  FOnEndReachedState := '';
  FOnEndReachedDisable := False;
  FOnEndReachedFreeEffect := False;
  FOnEndReachedFreeOwner := False;
  FOnEndReachedInvisible := False;
  FOnChangeReachedState := '';
  FOnReachedObject := nil;
  FSavedZWrite := False;
  FSavedZTest := False;
  FSavedColorMaterial := False;
  FSavedFog := False;
  FSavedBlend := False;
  FSavedCull := False;
  FSavedAlphaTest := False;
  FSavedBlendSource := bfOne;
  FSavedBlendDest := bfZero;
  FSavedBlendAlphaFunc := cfAlways;
  FSavedColorAlphaFunc := cfAlways;
  FSavedDiffuseAlphaFunc := cfAlways;
  FSavedChannelAlphaFunc := cfAlways;
  FSavedColorMode := 0;
  FSavedColorFace := 0;
  FSavedColor := clrWhite;
  FSavedBlendAlphaRef := 0;
  FSavedColorAlphaRef := 0;
  FSavedDiffuseAlphaRef := 0;
  FSavedChannelAlphaRef := 0;
  FMaterialApplied := False;
  FillChar(FSavedMaterials, SizeOf(FSavedMaterials), 0);
  FillChar(FSavedShininess, SizeOf(FSavedShininess), 0);
  FSavedShader := nil;
  FSavedShaderTarget := stDef;
  FSavedShaderID := -1;
  FFadeOwner := nil;
  FUseOwnerAlpha := True;
  inherited Create(AOwner);
end;
{ @end $6CDDAC }

{ @routine $6CDF74 TXLifeColorEffect_Destroy }
destructor TXLifeColorEffect.Destroy;
begin
  Clear;
  FColors.Free;
  BeforeDestroy;
  FFreeCallbacks := nil;
  inherited Destroy;
end;
{ @end $6CDF74 }

{ @routine $6CDFC0 TXLifeColorEffect_DoProgress }
procedure TXLifeColorEffect.DoProgress(const ProgressTime: TProgressTimes);
var
  UnusedLocal: array[0..3] of Byte;
  Transition: Boolean;
  Current, Next: TXLifeColor;
begin
  if FEnable then
  begin
    if Count > 0 then
    begin
      Current := GetCurrLifeColor;
      Next := GetNextLifeColor;
      Transition := (Count > 1) and (Current <> nil) and (Next <> nil) and (Current <> Next);
      if FDeltaTime < 1 then
      begin
        if Transition and (Current.FTime > 0) then
          FDeltaTime := FDeltaTime + ProgressTime.DeltaTime * ActiveManager.GetCurrentIntervalFactor / Current.FTime
        else FDeltaTime := 1;
      end;
      if FDeltaTime >= 1 then
      begin
        if Transition and (Current.FSleep > 0) then
          FDeltaSleep := FDeltaSleep + ProgressTime.DeltaTime * ActiveManager.GetCurrentIntervalFactor / Current.FSleep
        else FDeltaSleep := 1;
        if FDeltaSleep >= 1 then
        begin
          DoNextIndex;
          FDeltaTime := 0;
          FDeltaSleep := 0;
        end;
      end;
    end;
    if not VectorEquals(NullVector, FTexScrollOffset) then
    begin
      if FTexScrollTime > 0 then FTexScrollDelta := FTexScrollDelta + ProgressTime.DeltaTime * ActiveManager.GetCurrentIntervalFactor / FTexScrollTime
      else FTexScrollDelta := 1;
      if FTexScrollDelta >= 1 then
      begin
        FTexScrollCurrent := VectorAdd(FTexScrollCurrent, FTexScrollOffset);
        FTexScrollCurrent := Frac(FTexScrollCurrent);
        FTexScrollDelta := 0;
      end;
    end;
  end;
end;
{ @end $6CDFC0 }

{ @routine $6CE164 TXLifeColorEffect_Assign }
procedure TXLifeColorEffect.Assign(Source: TPersistent);
var
  I: Integer;
  Color: TXLifeColor;
begin
  if Source is TXLifeColorEffect then
  begin
    FDeltaTime := TXLifeColorEffect(Source).FDeltaTime;
    FDeltaSleep := TXLifeColorEffect(Source).FDeltaSleep;
    Clear;
    for I := 0 to TXLifeColorEffect(Source).Count - 1 do
    begin
      Color := Add;
      Color.Assign(TXLifeColorEffect(Source).Get(I));
    end;
    FMaterialFlags := TXLifeColorEffect(Source).FMaterialFlags;
    FFaceFlags := TXLifeColorEffect(Source).FFaceFlags;
    FShaderID := TXLifeColorEffect(Source).FShaderID;
    FBlendingMode := TXLifeColorEffect(Source).FBlendingMode;
    FFaceCulling := TXLifeColorEffect(Source).FFaceCulling;
    FCurrIndex := TXLifeColorEffect(Source).FCurrIndex;
    FEnable := TXLifeColorEffect(Source).FEnable;
    FLoop := TXLifeColorEffect(Source).FLoop;
    FLoopBackward := TXLifeColorEffect(Source).FLoopBackward;
    FBounceBackward := TXLifeColorEffect(Source).FBounceBackward;
    FZWrite := TXLifeColorEffect(Source).FZWrite;
    FZTest := TXLifeColorEffect(Source).FZTest;
    FTexScrollOffset := TXLifeColorEffect(Source).FTexScrollOffset;
    FTexScrollCurrent := TXLifeColorEffect(Source).FTexScrollCurrent;
    FTexScrollTime := TXLifeColorEffect(Source).FTexScrollTime;
    FTexScrollDelta := TXLifeColorEffect(Source).FTexScrollDelta;
    FOnStartReachedState := TXLifeColorEffect(Source).FOnStartReachedState;
    FOnEndReachedState := TXLifeColorEffect(Source).FOnEndReachedState;
    FOnEndReachedDisable := TXLifeColorEffect(Source).FOnEndReachedDisable;
    FOnEndReachedFreeEffect := TXLifeColorEffect(Source).FOnEndReachedFreeEffect;
    FOnEndReachedFreeOwner := TXLifeColorEffect(Source).FOnEndReachedFreeOwner;
    FOnEndReachedInvisible := TXLifeColorEffect(Source).FOnEndReachedInvisible;
    FOnChangeReachedState := TXLifeColorEffect(Source).FOnChangeReachedState;
    FOnReachedObject := TXLifeColorEffect(Source).FOnReachedObject;
    FSavedZWrite := TXLifeColorEffect(Source).FSavedZWrite;
    FSavedZTest := TXLifeColorEffect(Source).FSavedZTest;
    FSavedColorMaterial := TXLifeColorEffect(Source).FSavedColorMaterial;
    FSavedFog := TXLifeColorEffect(Source).FSavedFog;
    FSavedBlend := TXLifeColorEffect(Source).FSavedBlend;
    FSavedCull := TXLifeColorEffect(Source).FSavedCull;
    FSavedAlphaTest := TXLifeColorEffect(Source).FSavedAlphaTest;
    FSavedBlendSource := TXLifeColorEffect(Source).FSavedBlendSource;
    FSavedBlendDest := TXLifeColorEffect(Source).FSavedBlendDest;
    FSavedBlendAlphaFunc := TXLifeColorEffect(Source).FSavedBlendAlphaFunc;
    FSavedColorAlphaFunc := TXLifeColorEffect(Source).FSavedColorAlphaFunc;
    FSavedDiffuseAlphaFunc := TXLifeColorEffect(Source).FSavedDiffuseAlphaFunc;
    FSavedChannelAlphaFunc := TXLifeColorEffect(Source).FSavedChannelAlphaFunc;
    FSavedColorMode := TXLifeColorEffect(Source).FSavedColorMode;
    FSavedColorFace := TXLifeColorEffect(Source).FSavedColorFace;
    FSavedColor := TXLifeColorEffect(Source).FSavedColor;
    FSavedBlendAlphaRef := TXLifeColorEffect(Source).FSavedBlendAlphaRef;
    FSavedColorAlphaRef := TXLifeColorEffect(Source).FSavedColorAlphaRef;
    FSavedDiffuseAlphaRef := TXLifeColorEffect(Source).FSavedDiffuseAlphaRef;
    FSavedChannelAlphaRef := TXLifeColorEffect(Source).FSavedChannelAlphaRef;
    FMaterialApplied := TXLifeColorEffect(Source).FMaterialApplied;
    FSavedMaterials := TXLifeColorEffect(Source).FSavedMaterials;
    FSavedShininess := TXLifeColorEffect(Source).FSavedShininess;
    FSavedShader := TXLifeColorEffect(Source).FSavedShader;
    FSavedShaderTarget := TXLifeColorEffect(Source).FSavedShaderTarget;
    FSavedShaderID := TXLifeColorEffect(Source).FSavedShaderID;
    SetUseOwnerAlpha(TXLifeColorEffect(Source).FUseOwnerAlpha);
  end;
  inherited Assign(Source);
end;
{ @end $6CE164 }

{ @routine $6CE3A0 TXLifeColorEffect_FriendlyName }
class function TXLifeColorEffect.FriendlyName: AnsiString;
begin
  Result := 'LifeColorEffect';
end;
{ @end $6CE3A0 }

{ @routine $6CE3CC TXLifeColorEffect_FriendlyDescription }
class function TXLifeColorEffect.FriendlyDescription: AnsiString;
begin
  Result := 'Life Color';
end;
{ @end $6CE3CC }

{ @routine $6CE3F4 TXLifeColorEffect_UniqueItem }
class function TXLifeColorEffect.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $6CE3F4 }

{ @routine $6CE3F8 TXLifeColorEffect_SetBoolProperty }
procedure TXLifeColorEffect.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'UseAmbient') then
    SetUseAmbient(Value)
  else if SameText(Key, 'UseDiffuse') then
    SetUseDiffuse(Value)
  else if SameText(Key, 'UseEmission') then
    SetUseEmission(Value)
  else if SameText(Key, 'UseSpecular') then
    SetUseSpecular(Value)
  else if SameText(Key, 'UseAlphaChannel') then
    SetUseAlphaChannel(Value)
  else if SameText(Key, 'UseShininess') then
    SetUseShininess(Value)
  else if SameText(Key, 'UseTexOffset') then
    SetUseTexOffset(Value)
  else if SameText(Key, 'UseTexScale') then
    SetUseTexScale(Value)
  else if SameText(Key, 'UseShaderID') then
    SetUseShaderID(Value)
  else if SameText(Key, 'UseBlendMode') then
    SetUseBlendMode(Value)
  else if SameText(Key, 'UseColor') then
    SetUseColor(Value)
  else if SameText(Key, 'UseJustColorIfNoLight') then
    SetUseJustColorIfNoLight(Value)
  else if SameText(Key, 'UseFrontFace') then
    SetUseFrontFace(Value)
  else if SameText(Key, 'UseBackFace') then
    SetUseBackFace(Value)
  else if SameText(Key, 'UseIgnoreFog') then
    SetUseIgnoreFog(Value)
  else if SameText(Key, 'UseNoLighting') then
    SetUseNoLighting(Value)
  else if SameText(Key, 'UseCullFace') then
    SetUseCullFace(Value)
  else if SameText(Key, 'Enable') then
    FEnable := Value
  else if SameText(Key, 'Loop') then
    FLoop := Value
  else if SameText(Key, 'LoopBackward') then
    FLoopBackward := Value
  else if SameText(Key, 'BounceBackward') then
    FBounceBackward := Value
  else if SameText(Key, 'ZWrite') then
    FZWrite := Value
  else if SameText(Key, 'ZTest') then
    FZTest := Value
  else if SameText(Key, 'RenderDeferred') or SameText(Key, 'Deferred') then
    SetDeferred(Value)
  else if SameText(Key, 'OnEndReachedDisable') then
    FOnEndReachedDisable := Value
  else if SameText(Key, 'OnEndReachedFreeEffect') then
    FOnEndReachedFreeEffect := Value
  else if SameText(Key, 'OnEndReachedFreeOwner') then
    FOnEndReachedFreeOwner := Value
  else if SameText(Key, 'OnEndReachedInvisible') then
    FOnEndReachedInvisible := Value
  else if SameText(Key, 'UseOwnerAlpha') then
    SetUseOwnerAlpha(Value);
end;
{ @end $6CE3F8 }

{ @routine $6CE9D8 TXLifeColorEffect_SetIntProperty }
procedure TXLifeColorEffect.SetIntProperty(const Key: AnsiString; Value: Integer);
var
  Index: Integer;
  Member, Tail: AnsiString;
  Item: TXLifeColor;
begin
  if SameText(Key, 'Delete') then
    Delete(Value)
  else if SameText(Key, 'ShaderID') then
    FShaderID := Value
  else if SameText(Key, 'BlendingMode') then
    FBlendingMode := TBlendingMode(Value)
  else if SameText(Key, 'FaceCulling') then
    FFaceCulling := TFaceCulling(Value)
  else if SameText(Key, 'CurrIndex') then
    FCurrIndex := Value
  else if SameText(Key, 'OnReachedObject') then
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    FOnReachedObject := ScriptHandleToObj(Value)
    {$ELSE}
    FOnReachedObject := TObject(PtrInt(Value))
    {$ENDIF}{$ENDIF}
  else begin
    Index := DoParseKeyIndices(Key, Member, Tail);
    if (Index >= 0) and (Index < Count) then
    begin
      Item := Get(Index);
      if Assigned(Item) then
      begin
        if SameText(Member, 'Shininess') then
          Item.FShininess := Value;
      end;
    end;
  end;
end;
{ @end $6CE9D8 }

{ @routine $6CEB84 TXLifeColorEffect_SetFloatProperty }
procedure TXLifeColorEffect.SetFloatProperty(const Key: AnsiString; Value: Single);
var
  Index: Integer;
  Member, Tail: AnsiString;
  Item: TXLifeColor;
begin
  if SameText(Key, 'DeltaTime') then
    FDeltaTime := Value
  else if SameText(Key, 'DeltaSleep') then
    FDeltaSleep := Value
  else if SameText(Key, 'TexScrollTime') then
    FTexScrollTime := Value
  else if SameText(Key, 'TexScrollDelta') then
    FTexScrollDelta := Value
  else begin
    Index := DoParseKeyIndices(Key, Member, Tail);
    if (Index >= 0) and (Index < Count) then
    begin
      Item := Get(Index);
      if Assigned(Item) then
      begin
        if SameText(Member, 'AlphaChannel') then
          Item.FAlphaChannel := Value
        else if SameText(Member, 'Time') then
          Item.FTime := Value
        else if SameText(Member, 'Power') then
          Item.FPower := Value
        else if SameText(Member, 'Sleep') then
          Item.FSleep := Value;
      end;
    end;
  end;
end;
{ @end $6CEB84 }

{ @routine $6CED64 TXLifeColorEffect_SetVectorProperty }
procedure TXLifeColorEffect.SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single);
var
  Index: Integer;
  Member, Tail: AnsiString;
  Item: TXLifeColor;
begin
  if SameText(Key, 'CurrColor') and (GetCurrLifeColor <> nil) then
    SetVector(GetCurrLifeColor.FColor, X, Y, Z, W)
  else if SameText(Key, 'NextColor') and (GetNextLifeColor <> nil) then
    SetVector(GetNextLifeColor.FColor, X, Y, Z, W)
  else begin
    Index := DoParseKeyIndices(Key, Member, Tail);
    if (Index >= 0) and (Index < Count) then
    begin
      Item := Get(Index);
      if Assigned(Item) then
      begin
        if SameText(Member, 'Ambient') then
          SetVector(Item.FAmbient, X, Y, Z, W)
        else if SameText(Member, 'Diffuse') then
          SetVector(Item.FDiffuse, X, Y, Z, W)
        else if SameText(Member, 'Emission') then
          SetVector(Item.FEmission, X, Y, Z, W)
        else if SameText(Member, 'Specular') then
          SetVector(Item.FSpecular, X, Y, Z, W)
        else if SameText(Member, 'Color') then
          SetVector(Item.FColor, X, Y, Z, W);
      end;
    end;
  end;
end;
{ @end $6CED64 }

{ @routine $6CEF9C TXLifeColorEffect_SetAffineVectorProperty }
procedure TXLifeColorEffect.SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single);
var
  Index: Integer;
  Member, Tail: AnsiString;
  Item: TXLifeColor;
begin
  if SameText(Key, 'TexScrollOffset') then
    SetVector(FTexScrollOffset, X, Y, Z)
  else if SameText(Key, 'TexScrollCurrent') then
    SetVector(FTexScrollCurrent, X, Y, Z)
  else begin
    Index := DoParseKeyIndices(Key, Member, Tail);
    if (Index >= 0) and (Index < Count) then
    begin
      Item := Get(Index);
      if Assigned(Item) then
      begin
        if SameText(Member, 'TexOffset') then
          SetVector(Item.FTexOffset, X, Y, Z)
        else if SameText(Member, 'TexScale') then
          SetVector(Item.FTexScale, X, Y, Z);
      end;
    end;
  end;
end;
{ @end $6CEF9C }

{ @routine $6CF0FC TXLifeColorEffect_SetStringProperty }
procedure TXLifeColorEffect.SetStringProperty(const Key: AnsiString; Value: AnsiString);
var
  Index: Integer;
  Member, Tail: AnsiString;
begin
  if SameText(Key, 'Name') then
    SetName(Value)
  else if SameText(Key, 'OnStartReachedState') then
    FOnStartReachedState := Value
  else if SameText(Key, 'OnEndReachedState') then
    FOnEndReachedState := Value
  else if SameText(Key, 'OnChangeReachedState') then
    FOnChangeReachedState := Value
  else if SameText(Key, 'Add') then
    Add
  else if SameText(Key, 'Clear') then
    Clear
  else begin
    Index := DoParseKeyIndices(Key, Member, Tail);
    if (Index >= 0) and (Index < Count) and SameText(Member, 'Delete') then
      Delete(Index);
  end;
end;
{ @end $6CF0FC }

{ @routine $6CF2C8 TXLifeColorEffect_GetBoolProperty }
function TXLifeColorEffect.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'UseAmbient') then
    Result := GetUseAmbient
  else if SameText(Key, 'UseDiffuse') then
    Result := GetUseDiffuse
  else if SameText(Key, 'UseEmission') then
    Result := GetUseEmission
  else if SameText(Key, 'UseSpecular') then
    Result := GetUseSpecular
  else if SameText(Key, 'UseAlphaChannel') then
    Result := GetUseAlphaChannel
  else if SameText(Key, 'UseShininess') then
    Result := GetUseShininess
  else if SameText(Key, 'UseTexOffset') then
    Result := GetUseTexOffset
  else if SameText(Key, 'UseTexScale') then
    Result := GetUseTexScale
  else if SameText(Key, 'UseShaderID') then
    Result := GetUseShaderID
  else if SameText(Key, 'UseBlendMode') then
    Result := GetUseBlendMode
  else if SameText(Key, 'UseColor') then
    Result := GetUseColor
  else if SameText(Key, 'UseJustColorIfNoLight') then
    Result := GetUseJustColorIfNoLight
  else if SameText(Key, 'UseFrontFace') then
    Result := GetUseFrontFace
  else if SameText(Key, 'UseBackFace') then
    Result := GetUseBackFace
  else if SameText(Key, 'UseIgnoreFog') then
    Result := GetUseIgnoreFog
  else if SameText(Key, 'UseNoLighting') then
    Result := GetUseNoLighting
  else if SameText(Key, 'UseCullFace') then
    Result := GetUseCullFace
  else if SameText(Key, 'Enable') then
    Result := FEnable
  else if SameText(Key, 'Loop') then
    Result := FLoop
  else if SameText(Key, 'LoopBackward') then
    Result := FLoopBackward
  else if SameText(Key, 'BounceBackward') then
    Result := FBounceBackward
  else if SameText(Key, 'ZWrite') then
    Result := FZWrite
  else if SameText(Key, 'ZTest') then
    Result := FZTest
  else if SameText(Key, 'RenderDeferred') or SameText(Key, 'Deferred') then
    Result := FRenderDeferred
  else if SameText(Key, 'OnEndReachedDisable') then
    Result := FOnEndReachedDisable
  else if SameText(Key, 'OnEndReachedFreeEffect') then
    Result := FOnEndReachedFreeEffect
  else if SameText(Key, 'OnEndReachedFreeOwner') then
    Result := FOnEndReachedFreeOwner
  else if SameText(Key, 'OnEndReachedInvisible') then
    Result := FOnEndReachedInvisible
  else if SameText(Key, 'UseOwnerAlpha') then
    Result := FUseOwnerAlpha
  else Result := False;
end;
{ @end $6CF2C8 }

{ @routine $6CF87C TXLifeColorEffect_GetIntProperty }
function TXLifeColorEffect.GetIntProperty(const Key: AnsiString): Integer;
var
  Index: Integer;
  Member, Tail: AnsiString;
  Item: TXLifeColor;
begin
  Result := 0;
  if SameText(Key, 'Count') then
    Result := Count
  else if SameText(Key, 'ShaderID') then
    Result := FShaderID
  else if SameText(Key, 'BlendingMode') then
    Result := Ord(FBlendingMode)
  else if SameText(Key, 'FaceCulling') then
    Result := Ord(FFaceCulling)
  else if SameText(Key, 'CurrIndex') then
    Result := FCurrIndex
  else if SameText(Key, 'NextIndex') then
    Result := GetNextIndex
  else if SameText(Key, 'OnReachedObject') then
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Result := ScriptObjToHandle(FOnReachedObject)
    {$ELSE}
    Result := Integer(FOnReachedObject)
    {$ENDIF}{$ENDIF}
  else begin
    Index := DoParseKeyIndices(Key, Member, Tail);
    if (Index >= 0) and (Index < Count) then
    begin
      Item := Get(Index);
      if Assigned(Item) then
      begin
        if SameText(Member, 'Shininess') then
          Result := Item.FShininess;
      end;
    end;
  end;
end;
{ @end $6CF87C }

{ @routine $6CFA58 TXLifeColorEffect_GetFloatProperty }
function TXLifeColorEffect.GetFloatProperty(const Key: AnsiString): Single;
var
  Index: Integer;
  Member, Tail: AnsiString;
  Item: TXLifeColor;
begin
  Result := 0;
  if SameText(Key, 'DeltaTime') then
    Result := FDeltaTime
  else if SameText(Key, 'DeltaSleep') then
    Result := FDeltaSleep
  else if SameText(Key, 'TexScrollTime') then
    Result := FTexScrollTime
  else if SameText(Key, 'TexScrollDelta') then
    Result := FTexScrollDelta
  else begin
    Index := DoParseKeyIndices(Key, Member, Tail);
    if (Index >= 0) and (Index < Count) then
    begin
      Item := Get(Index);
      if Assigned(Item) then
      begin
        if SameText(Member, 'AlphaChannel') then
          Result := Item.FAlphaChannel
        else if SameText(Member, 'Time') then
          Result := Item.FTime
        else if SameText(Member, 'Power') then
          Result := Item.FPower
        else if SameText(Member, 'Sleep') then
          Result := Item.FSleep;
      end;
    end;
  end;
end;
{ @end $6CFA58 }

{ @routine $6CFC40 TXLifeColorEffect_GetVectorProperty }
procedure TXLifeColorEffect.GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single);
var
  Index: Integer;
  Member, Tail: AnsiString;
  Item: TXLifeColor;
begin
  X := 0;
  Y := 0;
  Z := 0;
  W := 0;
  if SameText(Key, 'CurrColor') and (GetCurrLifeColor <> nil) then
    begin
          X := GetCurrLifeColor.FColor[0];
          Y := GetCurrLifeColor.FColor[1];
          Z := GetCurrLifeColor.FColor[2];
          W := GetCurrLifeColor.FColor[3];
        end
  else if SameText(Key, 'NextColor') and (GetNextLifeColor <> nil) then
    begin
          X := GetNextLifeColor.FColor[0];
          Y := GetNextLifeColor.FColor[1];
          Z := GetNextLifeColor.FColor[2];
          W := GetNextLifeColor.FColor[3];
        end
  else begin
    Index := DoParseKeyIndices(Key, Member, Tail);
    if (Index >= 0) and (Index < Count) then
    begin
      Item := Get(Index);
      if Assigned(Item) then
      begin
        if SameText(Member, 'Ambient') then
          begin
            X := Item.FAmbient[0];
            Y := Item.FAmbient[1];
            Z := Item.FAmbient[2];
            W := Item.FAmbient[3];
          end
        else if SameText(Member, 'Diffuse') then
          begin
            X := Item.FDiffuse[0];
            Y := Item.FDiffuse[1];
            Z := Item.FDiffuse[2];
            W := Item.FDiffuse[3];
          end
        else if SameText(Member, 'Emission') then
          begin
            X := Item.FEmission[0];
            Y := Item.FEmission[1];
            Z := Item.FEmission[2];
            W := Item.FEmission[3];
          end
        else if SameText(Member, 'Specular') then
          begin
            X := Item.FSpecular[0];
            Y := Item.FSpecular[1];
            Z := Item.FSpecular[2];
            W := Item.FSpecular[3];
          end
        else if SameText(Member, 'Color') then
          begin
            X := Item.FColor[0];
            Y := Item.FColor[1];
            Z := Item.FColor[2];
            W := Item.FColor[3];
          end;
      end;
    end;
  end;
end;
{ @end $6CFC40 }

{ @routine $6CFEFC TXLifeColorEffect_GetAffineVectorProperty }
procedure TXLifeColorEffect.GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single);
var
  Index: Integer;
  Member, Tail: AnsiString;
  Item: TXLifeColor;
begin
  X := 0;
  Y := 0;
  Z := 0;
  if SameText(Key, 'TexScrollOffset') then
    begin
      X := FTexScrollOffset[0];
      Y := FTexScrollOffset[1];
      Z := FTexScrollOffset[2];
    end
  else if SameText(Key, 'TexScrollCurrent') then
    begin
      X := FTexScrollCurrent[0];
      Y := FTexScrollCurrent[1];
      Z := FTexScrollCurrent[2];
    end
  else begin
    Index := DoParseKeyIndices(Key, Member, Tail);
    if (Index >= 0) and (Index < Count) then
    begin
      Item := Get(Index);
      if Assigned(Item) then
      begin
        if SameText(Member, 'TexOffset') then
          begin
            X := Item.FTexOffset[0];
            Y := Item.FTexOffset[1];
            Z := Item.FTexOffset[2];
          end
        else if SameText(Member, 'TexScale') then
          begin
            X := Item.FTexScale[0];
            Y := Item.FTexScale[1];
            Z := Item.FTexScale[2];
          end;
      end;
    end;
  end;
end;
{ @end $6CFEFC }

{ @routine $6D0084 TXLifeColorEffect_GetStringProperty }
function TXLifeColorEffect.GetStringProperty(const Key: AnsiString): AnsiString;
var
  Index: Integer;
  Member, Tail: AnsiString;
begin
  Result := '';
  if SameText(Key, 'Name') then
    Result := FName
  else if SameText(Key, 'OnStartReachedState') then
    Result := FOnStartReachedState
  else if SameText(Key, 'OnEndReachedState') then
    Result := FOnEndReachedState
  else if SameText(Key, 'OnChangeReachedState') then
    Result := FOnChangeReachedState
  else if SameText(Key, 'Add') then
    Add
  else if SameText(Key, 'Clear') then
    Clear
  else begin
    Index := DoParseKeyIndices(Key, Member, Tail);
    if (Index >= 0) and (Index < Count) and SameText(Member, 'Delete') then
      Delete(Index);
  end;
end;
{ @end $6D0084 }

{ @routine $6D024C TXLifeColorEffect_LoadFromStruct }
function TXLifeColorEffect.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  UnusedColor: TVector;
  I: Integer;
  IsParent: Boolean;
  ObjectID: Integer;
  PlayerName, CustomName: AnsiString;
  RootID: Integer;
  RootPlayer, RootName: AnsiString;
  Root: TXGameObject;
  LifeColor: TXLifeColor;
  Entry, Colors: TOSWParserStruct;
begin
  if Assigned(Node) then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FDeltaTime := Node.ReadAsSingle('DeltaTime', FDeltaTime);
    FDeltaSleep := Node.ReadAsSingle('DeltaSleep', FDeltaSleep);
    Colors := Node.GetChild('LifeColors');
    if Assigned(Colors) then
    begin
      Clear;
      for I := 0 to Colors.GetCount - 1 do
      begin
        Entry := Colors.GetChildByIndex(I);
        LifeColor := Add;
        LifeColor.LoadFromStruct(Entry);
      end;
    end;
    SetUseAmbient(Node.ReadAsBoolean('UseAmbient', GetUseAmbient));
    SetUseDiffuse(Node.ReadAsBoolean('UseDiffuse', GetUseDiffuse));
    SetUseEmission(Node.ReadAsBoolean('UseEmission', GetUseEmission));
    SetUseSpecular(Node.ReadAsBoolean('UseSpecular', GetUseSpecular));
    SetUseAlphaChannel(Node.ReadAsBoolean('UseAlphaChannel', GetUseAlphaChannel));
    SetUseShininess(Node.ReadAsBoolean('UseShininess', GetUseShininess));
    SetUseTexOffset(Node.ReadAsBoolean('UseTexOffset', GetUseTexOffset));
    SetUseTexScale(Node.ReadAsBoolean('UseTexScale', GetUseTexScale));
    SetUseShaderID(Node.ReadAsBoolean('UseShaderID', GetUseShaderID));
    SetUseBlendMode(Node.ReadAsBoolean('UseBlendMode', GetUseBlendMode));
    SetUseColor(Node.ReadAsBoolean('UseColor', GetUseColor));
    SetUseJustColorIfNoLight(Node.ReadAsBoolean('UseJustColorIfNoLight', GetUseJustColorIfNoLight));
    SetUseFrontFace(Node.ReadAsBoolean('UseFrontFace', GetUseFrontFace));
    SetUseBackFace(Node.ReadAsBoolean('UseBackFace', GetUseBackFace));
    SetUseIgnoreFog(Node.ReadAsBoolean('UseIgnoreFog', GetUseIgnoreFog));
    SetUseNoLighting(Node.ReadAsBoolean('UseNoLighting', GetUseNoLighting));
    SetUseCullFace(Node.ReadAsBoolean('UseCullFace', GetUseCullFace));
    FCurrIndex := Node.ReadAsInteger('CurrIndex', FCurrIndex);
    FEnable := Node.ReadAsBoolean('Enable', FEnable);
    FLoop := Node.ReadAsBoolean('Loop', FLoop);
    FLoopBackward := Node.ReadAsBoolean('LoopBackward', FLoopBackward);
    FBounceBackward := Node.ReadAsBoolean('BounceBackward', FBounceBackward);
    FZWrite := Node.ReadAsBoolean('ZWrite', FZWrite);
    FZTest := Node.ReadAsBoolean('ZTest', FZTest);
    FTexScrollOffset := Node.ReadAsAffineVector('TexScrollOffset', FTexScrollOffset, 3);
    FTexScrollCurrent := Node.ReadAsAffineVector('TexScrollCurrent', FTexScrollCurrent, 3);
    FTexScrollTime := Node.ReadAsSingle('TexScrollTime', FTexScrollTime);
    FTexScrollDelta := Node.ReadAsSingle('TexScrollDelta', FTexScrollDelta);
    FOnStartReachedState := Node.ReadAsString('OnStartReachedState', FOnStartReachedState);
    FOnEndReachedState := Node.ReadAsString('OnEndReachedState', FOnEndReachedState);
    FOnEndReachedDisable := Node.ReadAsBoolean('OnEndReachedDisable', FOnEndReachedDisable);
    FOnEndReachedFreeEffect := Node.ReadAsBoolean('OnEndReachedFreeEffect', FOnEndReachedFreeEffect);
    FOnEndReachedFreeOwner := Node.ReadAsBoolean('OnEndReachedFreeOwner', FOnEndReachedFreeOwner);
    FOnEndReachedInvisible := Node.ReadAsBoolean('OnEndReachedInvisible', FOnEndReachedInvisible);
    FOnChangeReachedState := Node.ReadAsString('OnChangeReachedState', FOnChangeReachedState);
    FOnReachedObject := nil;
    IsParent := Node.ReadAsBoolean('ReachObjIsParent', False);
    ObjectID := Node.ReadAsInteger('ReachObjUniqId', 0);
    PlayerName := Node.ReadAsString('ReachObjPlayerName', '');
    CustomName := Node.ReadAsString('ReachObjCustomName', '');
    RootID := Node.ReadAsInteger('RootUniqId', 0);
    RootPlayer := Node.ReadAsString('RootPlayerName', '');
    RootName := Node.ReadAsString('RootCustomName', '');
    if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
    begin
      if IsParent then
      begin
        if ObjectID > 0 then FOnReachedObject := gProject.GetSpacePartition.GetGameObjectByUniqueID(ObjectID)
        else if CustomName <> '' then FOnReachedObject := gProject.FPlayers.GetGameObject(PlayerName, CustomName);
      end else begin
        if RootID > 0 then Root := TXGameObject(gProject.GetSpacePartition.GetGameObjectByUniqueID(RootID))
        else if RootName <> '' then Root := TXGameObject(gProject.FPlayers.GetGameObject(RootPlayer, RootName))
        else Root := nil;
        if Assigned(Root) and (CustomName <> '') then FOnReachedObject := Root.FindChildGameObject(CustomName, True);
      end;
    end;
    FShaderID := Node.ReadAsInteger('ShaderID', FShaderID);
    FBlendingMode := TBlendingMode(GetEnumByName(cTBlendingMode, Node.ReadAsString('BlendingMode', ''), Ord(FBlendingMode)));
    FFaceCulling := TFaceCulling(GetEnumByName(cTFaceCulling, Node.ReadAsString('FaceCulling', ''), Ord(FFaceCulling)));
    if Node.IsExists('RenderDeferred') then SetDeferred(Node.ReadAsBoolean('RenderDeferred', FRenderDeferred))
    else SetDeferred(Node.ReadAsBoolean('Deferred', FRenderDeferred));
    SetUseOwnerAlpha(Node.ReadAsBoolean('UseOwnerAlpha', FUseOwnerAlpha));
    FFadeOwner := nil;
    Result := True;
  end else Result := False;
end;
{ @end $6D024C }

{ @routine $6D0DC4 TXLifeColorEffect_SaveToStruct }
function TXLifeColorEffect.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  I: Integer;
  LifeColor: TXLifeColor;
  Entry, Colors: TOSWParserStruct;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsSingle('DeltaTime', FDeltaTime);
    Node.WriteAsSingle('DeltaSleep', FDeltaSleep);
    Colors := Node.AddChild('LifeColors');
    for I := 0 to FColors.Count - 1 do
    begin
      Entry := Colors.AddChild('*');
      LifeColor := TXLifeColor(FColors.List^[I]);
      LifeColor.SaveToStruct(Entry);
    end;
    Node.WriteAsBoolean('UseAmbient', GetUseAmbient);
    Node.WriteAsBoolean('UseDiffuse', GetUseDiffuse);
    Node.WriteAsBoolean('UseEmission', GetUseEmission);
    Node.WriteAsBoolean('UseSpecular', GetUseSpecular);
    Node.WriteAsBoolean('UseAlphaChannel', GetUseAlphaChannel);
    Node.WriteAsBoolean('UseShininess', GetUseShininess);
    Node.WriteAsBoolean('UseTexOffset', GetUseTexOffset);
    Node.WriteAsBoolean('UseTexScale', GetUseTexScale);
    Node.WriteAsBoolean('UseShaderID', GetUseShaderID);
    Node.WriteAsBoolean('UseBlendMode', GetUseBlendMode);
    Node.WriteAsBoolean('UseColor', GetUseColor);
    Node.WriteAsBoolean('UseJustColorIfNoLight', GetUseJustColorIfNoLight);
    Node.WriteAsBoolean('UseFrontFace', GetUseFrontFace);
    Node.WriteAsBoolean('UseBackFace', GetUseBackFace);
    Node.WriteAsBoolean('UseIgnoreFog', GetUseIgnoreFog);
    Node.WriteAsBoolean('UseNoLighting', GetUseNoLighting);
    Node.WriteAsBoolean('UseCullFace', GetUseCullFace);
    Node.WriteAsInteger('CurrIndex', FCurrIndex);
    Node.WriteAsBoolean('Enable', FEnable);
    Node.WriteAsBoolean('Loop', FLoop);
    Node.WriteAsBoolean('LoopBackward', FLoopBackward);
    Node.WriteAsBoolean('BounceBackward', FBounceBackward);
    Node.WriteAsBoolean('ZWrite', FZWrite);
    Node.WriteAsBoolean('ZTest', FZTest);
    Node.WriteAsAffineVector('TexScrollOffset', FTexScrollOffset, 3);
    Node.WriteAsAffineVector('TexScrollCurrent', FTexScrollCurrent, 3);
    Node.WriteAsSingle('TexScrollTime', FTexScrollTime);
    Node.WriteAsSingle('TexScrollDelta', FTexScrollDelta);
    Node.WriteAsString('OnStartReachedState', FOnStartReachedState);
    Node.WriteAsString('OnEndReachedState', FOnEndReachedState);
    Node.WriteAsBoolean('OnEndReachedDisable', FOnEndReachedDisable);
    Node.WriteAsBoolean('OnEndReachedFreeEffect', FOnEndReachedFreeEffect);
    Node.WriteAsBoolean('OnEndReachedFreeOwner', FOnEndReachedFreeOwner);
    Node.WriteAsBoolean('OnEndReachedInvisible', FOnEndReachedInvisible);
    Node.WriteAsString('OnChangeReachedState', FOnChangeReachedState);
    if Assigned(FOnReachedObject) then
    begin
      Node.WriteAsBoolean('ReachObjIsParent', TXGameObject(FOnReachedObject).FActive);
      Node.WriteAsInteger('ReachObjUniqId', TXGameObject(FOnReachedObject).FUniqueID);
      Node.WriteAsString('ReachObjPlayerName', TXGameObject(FOnReachedObject).GetPlayerName);
      Node.WriteAsString('ReachObjCustomName', TXGameObject(FOnReachedObject).GetCustomName);
      if not TXGameObject(FOnReachedObject).FActive then
      begin
        Node.WriteAsInteger('RootUniqId', TXGameObject(FOnReachedObject).GetRootParent.FUniqueID);
        Node.WriteAsString('RootPlayerName', TXGameObject(FOnReachedObject).GetRootParent.GetPlayerName);
        Node.WriteAsString('RootCustomName', TXGameObject(FOnReachedObject).GetRootParent.GetCustomName);
      end else begin
        Node.WriteAsInteger('RootUniqId', 0);
        Node.WriteAsString('RootPlayerName', '');
        Node.WriteAsString('RootCustomName', '');
      end;
    end else begin
      Node.WriteAsBoolean('ReachObjIsParent', False);
      Node.WriteAsInteger('ReachObjUniqId', 0);
      Node.WriteAsString('ReachObjPlayerName', '');
      Node.WriteAsString('ReachObjCustomName', '');
      Node.WriteAsInteger('RootUniqId', 0);
      Node.WriteAsString('RootPlayerName', '');
      Node.WriteAsString('RootCustomName', '');
    end;
    Node.WriteAsInteger('ShaderID', FShaderID);
    Node.WriteAsString('BlendingMode', cTBlendingMode[Ord(FBlendingMode)]);
    Node.WriteAsString('FaceCulling', cTFaceCulling[Ord(FFaceCulling)]);
    Node.WriteAsBoolean('Deferred', FRenderDeferred);
    Node.WriteAsBoolean('UseOwnerAlpha', FUseOwnerAlpha);
    Result := True;
  end else Result := False;
end;
{ @end $6D0DC4 }

{ @routine $6D17F0 TXLifeColorEffect_GetLightShader }
function TXLifeColorEffect.GetLightShader: TXLightShader;
var
  Obj: TOSWBaseSceneObject;
  Actor, Root: TXGameObject;
  Partition: TXSpacePartition;
begin
  Result := nil;
  Obj := OwnerBaseSceneObject;
  if Obj <> nil then
  begin
    if Obj is TXGameObject then Actor := TXGameObject(Obj) else Actor := nil;
    if Actor <> nil then Root := Actor.GetRootParent else Root := nil;
    if (Root <> nil) and (Root.FParent is TXSpacePartition) then Partition := TXSpacePartition(Root.FParent)
    else Partition := nil;
    if Partition <> nil then Result := TXShadowMap(Partition.FParent).LightShader;
  end;
end;
{ @end $6D17F0 }

function TXLifeColorEffect.Blended: Boolean;
begin
  Result := (FBlendingMode = bmTransparency) and GetUseBlendMode;
end;

{ @routine $6D1854 TXLifeColorEffect_DoApply }
procedure TXLifeColorEffect.DoApply(var RCI: TRenderContextInfo);
var
  T: Single;
  Identity: Boolean;
  Current, Next: TXLifeColor;
  Matrix: TMatrix;
  AmbientA, AmbientB, Ambient: TVector;
  DiffuseA, DiffuseB, Diffuse: TVector;
  EmissionA, EmissionB, Emission: TVector;
  SpecularA, SpecularB, Specular: TVector;
  AlphaChannelA, AlphaChannelB, AlphaChannel: Single;
  ShininessA, ShininessB, Shininess: Integer;
  Shader: TXLightShader;
  TexOffsetA, TexOffsetB, TexOffset: TAffineVector;
  TexScaleA, TexScaleB, TexScale: TAffineVector;
  ColorA, ColorB, Color: TVector;
  UnusedColors: array[0..1] of TVector;
begin
  FMaterialApplied := False;
  if FEnable and not RCI.IgnoreMaterials then
  begin
    if GetUseShaderID then
    begin
      Shader := GetLightShader;
      if (Shader <> nil) and Shader.Enabled and Shader.GetGLSLSupport then
      begin
        FSavedShader := Shader.GetAppliedShader;
        FSavedShaderID := Shader.ShaderID;
        FSavedShaderTarget := Shader.ShaderTarget;
        if FSavedShader <> nil then RCI.States.UnApplyShader(Shader, @RCI);
        Shader.PrepareShaderByID(FShaderID);
        RCI.States.ApplyShader(Shader, @RCI, Self);
        FMaterialApplied := True;
      end;
    end;
    if GetUseCullFace then
    begin
      FSavedCull := stCullFace in RCI.States.EnabledStates;
      if stCullFace in RCI.States.EnabledStates then
      begin
        case FFaceCulling of
          fcBufferDefault: if not RCI.FaceCulling then RCI.States.UnSetGLState(stCullFace);
          fcCull: ;
          fcNoCull: RCI.States.UnSetGLState(stCullFace);
        end;
      end
      else
      begin
        case FFaceCulling of
          fcBufferDefault: if RCI.FaceCulling then RCI.States.SetGLState(stCullFace);
          fcCull: RCI.States.SetGLState(stCullFace);
          fcNoCull: ;
        end;
      end;
      FMaterialApplied := True;
    end;
    FSavedZWrite := RCI.States.DepthWriteMask;
    FSavedZTest := stDepthTest in RCI.States.EnabledStates;
    if FSavedZWrite <> FZWrite then
    begin
      RCI.States.SetDepthWriteMask(FZWrite);
      FMaterialApplied := True;
    end;
    if FSavedZTest <> FZTest then
    begin
      RCI.States.SetGLState(stDepthTest, FZTest);
      FMaterialApplied := True;
    end;
    if GetUseBlendMode and not RCI.IgnoreBlendingRequests then
    begin
      FSavedBlend := stBlend in RCI.States.EnabledStates;
      FSavedAlphaTest := stAlphaTest in RCI.States.EnabledStates;
      FSavedBlendSource := RCI.States.BlendSourceAlpha;
      FSavedBlendDest := RCI.States.BlendDestinationAlpha;
      FSavedBlendAlphaFunc := RCI.States.AlphaFunction;
      FSavedBlendAlphaRef := RCI.States.AlphaReference;
      case FBlendingMode of
        bmOpaque: begin
          RCI.States.UnSetGLState(stBlend);
          RCI.States.UnSetGLState(stAlphaTest);
        end;
        bmTransparency: begin
          RCI.States.SetGLState(stBlend);
          RCI.States.SetGLState(stAlphaTest);
          RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
        end;
        bmAdditive: begin
          RCI.States.SetGLState(stBlend);
          RCI.States.SetGLState(stAlphaTest);
          RCI.States.SetBlendFunc(bfSrcAlpha, bfOne);
        end;
        bmAlphaTest50: begin
          RCI.States.UnSetGLState(stBlend);
          RCI.States.UnSetGLState(stAlphaTest);
          RCI.States.SetGLState(stAlphaTest);
          RCI.States.SetGLAlphaFunction(cfGEqual, 0.5);
        end;
        bmAlphaTest100: begin
          RCI.States.UnSetGLState(stBlend);
          RCI.States.UnSetGLState(stAlphaTest);
          RCI.States.SetGLState(stAlphaTest);
          RCI.States.SetGLAlphaFunction(cfGEqual, 1);
        end;
        bmModulate: begin
          RCI.States.SetGLState(stBlend);
          RCI.States.SetGLState(stAlphaTest);
          RCI.States.SetBlendFunc(bfDstColor, bfZero);
        end;
      end;
      FMaterialApplied := True;
    end;
    if GetUseIgnoreFog then
    begin
      FSavedFog := stFog in RCI.States.EnabledStates;
      if FSavedFog then
      begin
        RCI.States.UnSetGLState(stFog);
        RCI.FogDisabledCount := RCI.FogDisabledCount + 1;
        FMaterialApplied := True;
      end;
    end;
    if Count > 0 then
    begin
      Current := GetCurrLifeColor;
      Next := GetNextLifeColor;
      AmbientA := GetCurrAmbientVector;
      AmbientB := GetNextAmbientVector;
      DiffuseA := GetCurrDiffuseVector;
      DiffuseB := GetNextDiffuseVector;
      EmissionA := GetCurrEmissionVector;
      EmissionB := GetNextEmissionVector;
      SpecularA := GetCurrSpecularVector;
      SpecularB := GetNextSpecularVector;
      AlphaChannelA := GetCurrAlphaChannel;
      AlphaChannelB := GetNextAlphaChannel;
      ShininessA := GetCurrShininess;
      ShininessB := GetNextShininess;
      TexOffsetA := GetCurrTexOffsetVector;
      TexOffsetB := GetNextTexOffsetVector;
      TexScaleA := GetCurrTexScaleVector;
      TexScaleB := GetNextTexScaleVector;
      ColorA := GetCurrColorVector;
      ColorB := GetNextColorVector;
      T := ClampValue(FDeltaTime, 0, 1);
      if (T = 1) or (Current = Next) or (Count = 1) then
      begin
        Ambient := AmbientB;
        Diffuse := DiffuseB;
        Emission := EmissionB;
        Specular := SpecularB;
        AlphaChannel := AlphaChannelB;
        Shininess := ShininessB;
        TexOffset := TexOffsetB;
        TexScale := TexScaleB;
        Color := ColorB;
      end
      else
      begin
        Ambient := VectorLerp(AmbientA, AmbientB, T);
        Diffuse := VectorLerp(DiffuseA, DiffuseB, T);
        Emission := VectorLerp(EmissionA, EmissionB, T);
        Specular := VectorLerp(SpecularA, SpecularB, T);
        AlphaChannel := OSWGeometry.Lerp(AlphaChannelA, AlphaChannelB, T);
        Shininess := OSWGeometry.Round(OSWGeometry.Lerp(ShininessA, ShininessB, T));
        TexOffset := VectorLerp(TexOffsetA, TexOffsetB, T);
        TexScale := VectorLerp(GetCurrTexScaleVector, TexScaleB, T);
        Color := VectorLerp(ColorA, ColorB, T);
      end;
      FSavedMaterials[0].Emission := RCI.States.GetGLMaterialEmissionColor($404);
      FSavedMaterials[0].Ambient := RCI.States.GetGLMaterialAmbientColor($404);
      FSavedMaterials[0].Diffuse := RCI.States.GetGLMaterialDiffuseColor($404);
      FSavedMaterials[0].Specular := RCI.States.GetGLMaterialSpecularColor($404);
      FSavedMaterials[1].Emission := RCI.States.GetGLMaterialEmissionColor($405);
      FSavedMaterials[1].Ambient := RCI.States.GetGLMaterialAmbientColor($405);
      FSavedMaterials[1].Diffuse := RCI.States.GetGLMaterialDiffuseColor($405);
      FSavedMaterials[1].Specular := RCI.States.GetGLMaterialSpecularColor($405);
      FSavedShininess[0] := RCI.States.GetGLMaterialShininess($404);
      FSavedShininess[1] := RCI.States.GetGLMaterialShininess($405);
      if (GetUseJustColorIfNoLight and not (stLighting in RCI.States.EnabledStates)) or GetUseNoLighting then
      begin
        FSavedColorMaterial := stColorMaterial in RCI.States.EnabledStates;
        FSavedColorFace := RCI.States.ColorMaterialFace;
        FSavedColorMode := RCI.States.ColorMaterialMode;
        glGetFloatv($B00, @FSavedColor);
        RCI.States.SetGLState(stColorMaterial);
        RCI.States.SetGLColorMaterial($408, $1602);
        glColor4fv(@Color);
        FSavedColorAlphaRef := RCI.States.AlphaReference;
        FSavedColorAlphaFunc := RCI.States.AlphaFunction;
        if (stBlend in RCI.States.EnabledStates) and (stAlphaTest in RCI.States.EnabledStates) and not RCI.IgnoreBlendingRequests and
           (FSavedColorAlphaRef + 0.1 > Color[3]) then RCI.States.SetGLAlphaFunction(FSavedColorAlphaFunc, Color[3] - 0.1);
        if FUseOwnerAlpha then SetOwnerAlphaBlend(Color[3]);
        FMaterialApplied := True;
      end
      else
      begin
        if GetUseAmbient then
        begin
          if GetUseFrontFace then RCI.States.SetGLMaterialAmbientColor($404, Ambient);
          if GetUseBackFace then RCI.States.SetGLMaterialAmbientColor($405, Ambient);
          FMaterialApplied := True;
        end;
        if GetUseDiffuse then
        begin
          if GetUseFrontFace then RCI.States.SetGLMaterialDiffuseColor($404, Diffuse);
          if GetUseBackFace then RCI.States.SetGLMaterialDiffuseColor($405, Diffuse);
          FSavedDiffuseAlphaRef := RCI.States.AlphaReference;
          FSavedDiffuseAlphaFunc := RCI.States.AlphaFunction;
          if (stBlend in RCI.States.EnabledStates) and (stAlphaTest in RCI.States.EnabledStates) and not RCI.IgnoreBlendingRequests and
             (FSavedDiffuseAlphaRef + 0.1 > Diffuse[3]) then RCI.States.SetGLAlphaFunction(FSavedDiffuseAlphaFunc, Diffuse[3] - 0.1);
          if FUseOwnerAlpha then SetOwnerAlphaBlend(Diffuse[3]);
          FMaterialApplied := True;
        end;
        if GetUseEmission then
        begin
          if GetUseFrontFace then RCI.States.SetGLMaterialEmissionColor($404, Emission);
          if GetUseBackFace then RCI.States.SetGLMaterialEmissionColor($405, Emission);
          FMaterialApplied := True;
        end;
        if GetUseSpecular then
        begin
          if GetUseFrontFace then RCI.States.SetGLMaterialSpecularColor($404, Specular);
          if GetUseBackFace then RCI.States.SetGLMaterialSpecularColor($405, Specular);
          FMaterialApplied := True;
        end;
        if GetUseAlphaChannel then
        begin
          if GetUseFrontFace then RCI.States.SetGLMaterialAlphaChannel($404, AlphaChannel);
          if GetUseBackFace then RCI.States.SetGLMaterialAlphaChannel($405, AlphaChannel);
          FSavedChannelAlphaRef := RCI.States.AlphaReference;
          FSavedChannelAlphaFunc := RCI.States.AlphaFunction;
          if (stBlend in RCI.States.EnabledStates) and (stAlphaTest in RCI.States.EnabledStates) and not RCI.IgnoreBlendingRequests and
             (FSavedChannelAlphaRef + 0.1 > AlphaChannel) then RCI.States.SetGLAlphaFunction(FSavedChannelAlphaFunc, AlphaChannel - 0.1);
          if FUseOwnerAlpha then SetOwnerAlphaBlend(AlphaChannel);
          FMaterialApplied := True;
        end;
        if GetUseShininess then
        begin
          if GetUseFrontFace then RCI.States.SetGLMaterialShininess($404, Shininess);
          if GetUseBackFace then RCI.States.SetGLMaterialShininess($405, Shininess);
          FMaterialApplied := True;
        end;
        if GetUseColor then
        begin
          FSavedColorMaterial := stColorMaterial in RCI.States.EnabledStates;
          FSavedColorFace := RCI.States.ColorMaterialFace;
          FSavedColorMode := RCI.States.ColorMaterialMode;
          glGetFloatv($B00, @FSavedColor);
          RCI.States.SetGLState(stColorMaterial);
          RCI.States.SetGLColorMaterial($408, $1602);
          glColor4fv(@Color);
          FSavedColorAlphaRef := RCI.States.AlphaReference;
          FSavedColorAlphaFunc := RCI.States.AlphaFunction;
          if (stBlend in RCI.States.EnabledStates) and (stAlphaTest in RCI.States.EnabledStates) and not RCI.IgnoreBlendingRequests and
             (FSavedColorAlphaRef + 0.1 > Color[3]) then RCI.States.SetGLAlphaFunction(FSavedColorAlphaFunc, Color[3] - 0.1);
          if FUseOwnerAlpha then SetOwnerAlphaBlend(Color[3]);
          FMaterialApplied := True;
        end;
      end;
      if GetUseTexOffset or GetUseTexScale then
      begin
        if not GetUseTexOffset then TexOffset := NullVector;
        if not GetUseTexScale then TexScale := XYZVector;
        if VectorEquals(NullVector, TexOffset) and VectorEquals(XYZVector, TexScale) then
          Identity := True
        else
        begin
          Identity := False;
          Matrix := CreateScaleAndTranslationMatrix(VectorMake(TexScale, 1), VectorMake(TexOffset, 0));
        end;
        if not Identity then
        begin
          FMaterialApplied := True;
          RCI.States.SetGLTextureMatrix(Matrix);
        end;
      end;
    end
    else if FUseOwnerAlpha then SetOwnerAlphaBlend(1);
    if not VectorEquals(NullVector, FTexScrollCurrent) then
    begin
      Matrix := CreateTranslationMatrix(FTexScrollCurrent);
      RCI.States.MultGLTextureMatrix(Matrix);
      FMaterialApplied := True;
    end;
  end
  else if FUseOwnerAlpha then SetOwnerAlphaBlend(1);
end;
{ @end $6D1854 }

{ @routine $6D26B0 TXLifeColorEffect_DoUnApply }
procedure TXLifeColorEffect.DoUnApply(var RCI: TRenderContextInfo);
var
  Shader: TXLightShader;
begin
  if FMaterialApplied then
  begin
    if not VectorEquals(NullVector, FTexScrollCurrent) then RCI.States.ResetGLTextureMatrix;
    if Count > 0 then
    begin
      if GetUseTexOffset or GetUseTexScale then RCI.States.ResetGLTextureMatrix;
      if (GetUseJustColorIfNoLight and not (stLighting in RCI.States.EnabledStates)) or GetUseNoLighting then
      begin
        glColor4fv(@FSavedColor);
        RCI.States.SetGLColorMaterial(FSavedColorFace, FSavedColorMode);
        RCI.States.SetGLState(stColorMaterial, FSavedColorMaterial);
        RCI.States.SetGLAlphaFunction(FSavedColorAlphaFunc, FSavedColorAlphaRef);
      end
      else
      begin
        if GetUseAmbient then
        begin
          if GetUseFrontFace then RCI.States.SetGLMaterialAmbientColor($404, FSavedMaterials[0].Ambient);
          if GetUseBackFace then RCI.States.SetGLMaterialAmbientColor($405, FSavedMaterials[1].Ambient);
        end;
        if GetUseDiffuse then
        begin
          if GetUseFrontFace then RCI.States.SetGLMaterialDiffuseColor($404, FSavedMaterials[0].Diffuse);
          if GetUseBackFace then RCI.States.SetGLMaterialDiffuseColor($405, FSavedMaterials[1].Diffuse);
          RCI.States.SetGLAlphaFunction(FSavedDiffuseAlphaFunc, FSavedDiffuseAlphaRef);
        end;
        if GetUseEmission then
        begin
          if GetUseFrontFace then RCI.States.SetGLMaterialEmissionColor($404, FSavedMaterials[0].Emission);
          if GetUseBackFace then RCI.States.SetGLMaterialEmissionColor($405, FSavedMaterials[1].Emission);
        end;
        if GetUseSpecular then
        begin
          if GetUseFrontFace then RCI.States.SetGLMaterialSpecularColor($404, FSavedMaterials[0].Specular);
          if GetUseBackFace then RCI.States.SetGLMaterialSpecularColor($405, FSavedMaterials[1].Specular);
        end;
        if GetUseAlphaChannel then
        begin
          if GetUseFrontFace then RCI.States.SetGLMaterialDiffuseColor($404, FSavedMaterials[0].Diffuse);
          if GetUseBackFace then RCI.States.SetGLMaterialDiffuseColor($405, FSavedMaterials[1].Diffuse);
          RCI.States.SetGLAlphaFunction(FSavedChannelAlphaFunc, FSavedChannelAlphaRef);
        end;
        if GetUseShininess then
        begin
          if GetUseFrontFace then RCI.States.SetGLMaterialShininess($404, FSavedShininess[0]);
          if GetUseBackFace then RCI.States.SetGLMaterialShininess($405, FSavedShininess[1]);
        end;
        if GetUseColor then
        begin
          glColor4fv(@FSavedColor);
          RCI.States.SetGLColorMaterial(FSavedColorFace, FSavedColorMode);
          RCI.States.SetGLState(stColorMaterial, FSavedColorMaterial);
          RCI.States.SetGLAlphaFunction(FSavedColorAlphaFunc, FSavedColorAlphaRef);
        end;
      end;
    end;
    if GetUseIgnoreFog and FSavedFog then
    begin
      if RCI.FogDisabledCount > 0 then Dec(RCI.FogDisabledCount);
      if RCI.FogDisabledCount = 0 then RCI.States.SetGLState(stFog);
    end;
    if GetUseBlendMode and not RCI.IgnoreBlendingRequests then
    begin
      RCI.States.SetGLState(stBlend, FSavedBlend);
      RCI.States.SetGLState(stAlphaTest, FSavedAlphaTest);
      RCI.States.SetBlendFunc(FSavedBlendSource, FSavedBlendDest);
      RCI.States.SetGLAlphaFunction(FSavedBlendAlphaFunc, FSavedBlendAlphaRef);
    end;
    if FSavedZTest <> FZTest then RCI.States.SetGLState(stDepthTest, FSavedZTest);
    if FSavedZWrite <> FZWrite then RCI.States.SetDepthWriteMask(FSavedZWrite);
    if GetUseCullFace and ((stCullFace in RCI.States.EnabledStates) <> FSavedCull) then RCI.States.SetGLState(stCullFace, FSavedCull);
    if GetUseShaderID then
    begin
      Shader := GetLightShader;
      if (Shader <> nil) and Shader.Enabled and Shader.GetGLSLSupport then
      begin
        RCI.States.UnApplyShader(Shader, @RCI);
        if FSavedShader <> nil then
        begin
          Shader.ShaderID := FSavedShaderID;
          Shader.SetShaderTarget(FSavedShaderTarget);
          RCI.States.ApplyShader(Shader, @RCI, Self);
        end;
      end;
    end;
  end;
  FMaterialApplied := False;
end;
{ @end $6D26B0 }

{ @routine $6D2ABC TXLifeColorEffect_PreRender }
procedure TXLifeColorEffect.PreRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  DoApply(RCI);
end;
{ @end $6D2ABC }

{ @routine $6D2AC4 TXLifeColorEffect_PostRender }
procedure TXLifeColorEffect.PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  DoUnApply(RCI);
end;
{ @end $6D2AC4 }

{ @routine $6D2ACC TXLifeColorEffect_BeforeDestroy }
procedure TXLifeColorEffect.BeforeDestroy;
begin
  if FUseOwnerAlpha then SetOwnerAlphaBlend(1);
  FreeCallbacks;
end;
{ @end $6D2ACC }

{ @routine $6D2AF0 TXLifeColorEffect_Get }
function TXLifeColorEffect.Get(Index: Integer): TXLifeColor;
begin
  if (Index >= 0) and (Index < FColors.Count) then
    Result := TXLifeColor(FColors[Index])
  else Result := nil;
end;
{ @end $6D2AF0 }

{ @routine $6D2B14 TXLifeColorEffect_Add }
function TXLifeColorEffect.Add: TXLifeColor;
begin
  Result := TXLifeColor.Create;
  FColors.Add(Result);
end;
{ @end $6D2B14 }

{ @routine $6D2B38 TXLifeColorEffect_Delete }
procedure TXLifeColorEffect.Delete(Index: Integer);
begin
  if (Index >= 0) and (Index < FColors.Count) then
    FColors.DeleteAndFree(Index);
end;
{ @end $6D2B38 }

function TXLifeColorEffect.Remove(Item: TXLifeColor): Integer;
begin
  Result := FColors.RemoveAndFree(Item);
end;

{ @routine $6D2B50 TXLifeColorEffect_Clear }
procedure TXLifeColorEffect.Clear;
begin
  FColors.Clean;
end;
{ @end $6D2B50 }

{ @routine $6D2B5C TXLifeColorEffect_Count }
function TXLifeColorEffect.Count: Integer;
begin
  Result := FColors.Count;
end;
{ @end $6D2B5C }

function TXLifeColorEffect.IndexOf(Item: TXLifeColor): Integer;
begin
  Result := FColors.IndexOf(Item);
end;

{ @routine $6D2B64 TXLifeColorEffect_GetLerpAlphaChannel }
function TXLifeColorEffect.GetLerpAlphaChannel: Single;
begin
  Result := OSWGeometry.Lerp(GetCurrAlphaChannel, GetNextAlphaChannel, FDeltaTime);
end;
{ @end $6D2B64 }

{ @routine $6D2B98 TXSecMaterialEffect_GetMaterialLibrary }
function TXSecMaterialEffect.GetMaterialLibrary: TOSWMaterialLibrary;
var
  Obj: TOSWBaseSceneObject;
begin
  Result := nil;
  Obj := OwnerBaseSceneObject;
  if Obj <> nil then
  begin
    if Obj is TXGameObject then Result := TXGameObject(Obj).FActor.GetMaterialLibrary
    else if Obj.InheritsFrom(TOSWCustomSceneObject) then Result := TOSWCustomSceneObject(Obj).Material.MaterialLibrary;
  end;
end;
{ @end $6D2B98 }

{ @routine $6D2BE8 TXSecMaterialEffect_SetLibMaterialName }
procedure TXSecMaterialEffect.SetLibMaterialName(const Value: AnsiString);
var
  Lib: TOSWMaterialLibrary;
begin
  FLibMaterialName := Value;
  Lib := GetMaterialLibrary;
  if Lib <> nil then FLibMaterial := Lib.Materials.GetLibMaterialByName(FLibMaterialName)
  else FLibMaterial := nil;
end;
{ @end $6D2BE8 }

procedure TXSecMaterialEffect.SetLibMaterial(Value: TOSWLibMaterial);
begin
  FLibMaterial := Value;
  if Value <> nil then FLibMaterialName := FLibMaterial.Name
  else FLibMaterialName := '';
end;

{ @routine $6D2C20 TXSecMaterialEffect_WriteToFiler }
procedure TXSecMaterialEffect.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteBoolean(FMultitexture);
  Writer.WriteInteger(Ord(FMapTexCoordMode));
  Writer.WriteString(FLibMaterialName);
  Writer.Write(FAmbient, SizeOf(FAmbient));
  Writer.Write(FDiffuse, SizeOf(FDiffuse));
  Writer.Write(FEmission, SizeOf(FEmission));
  Writer.Write(FSpecular, SizeOf(FSpecular));
  Writer.WriteSingle(FAlphaChannel);
  Writer.WriteInteger(FShininess);
  Writer.Write(FColor, SizeOf(FColor));
  Writer.WriteInteger(Ord(FBlendingMode));
  Writer.WriteInteger(Ord(FFaceCulling));
  Writer.WriteBoolean(FUseAmbient);
  Writer.WriteBoolean(FUseDiffuse);
  Writer.WriteBoolean(FUseEmission);
  Writer.WriteBoolean(FUseSpecular);
  Writer.WriteBoolean(FUseAlphaChannel);
  Writer.WriteBoolean(FUseShininess);
  Writer.WriteBoolean(FUseBlendMode);
  Writer.WriteBoolean(FUseColor);
  Writer.WriteBoolean(FUseJustColorIfNoLight);
  Writer.WriteBoolean(FUseFrontFace);
  Writer.WriteBoolean(FUseBackFace);
  Writer.WriteBoolean(FUseIgnoreFog);
  Writer.WriteBoolean(FUseNoLighting);
  Writer.WriteBoolean(FUseCullFace);
end;
{ @end $6D2C20 }

{ @routine $6D2D6C TXSecMaterialEffect_ReadFromFiler }
procedure TXSecMaterialEffect.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FMultitexture := Reader.ReadBoolean;
  FMapTexCoordMode := TMapTexCoordMode(Reader.ReadInteger);
  SetLibMaterialName(Reader.ReadString);
  Reader.Read(FAmbient, SizeOf(FAmbient));
  Reader.Read(FDiffuse, SizeOf(FDiffuse));
  Reader.Read(FEmission, SizeOf(FEmission));
  Reader.Read(FSpecular, SizeOf(FSpecular));
  FAlphaChannel := Reader.ReadSingle;
  FShininess := Reader.ReadInteger;
  Reader.Read(FColor, SizeOf(FColor));
  FBlendingMode := TBlendingMode(Reader.ReadInteger);
  FFaceCulling := TFaceCulling(Reader.ReadInteger);
  FUseAmbient := Reader.ReadBoolean;
  FUseDiffuse := Reader.ReadBoolean;
  FUseEmission := Reader.ReadBoolean;
  FUseSpecular := Reader.ReadBoolean;
  FUseAlphaChannel := Reader.ReadBoolean;
  FUseShininess := Reader.ReadBoolean;
  FUseBlendMode := Reader.ReadBoolean;
  FUseColor := Reader.ReadBoolean;
  FUseJustColorIfNoLight := Reader.ReadBoolean;
  FUseFrontFace := Reader.ReadBoolean;
  FUseBackFace := Reader.ReadBoolean;
  FUseIgnoreFog := Reader.ReadBoolean;
  FUseNoLighting := Reader.ReadBoolean;
  FUseCullFace := Reader.ReadBoolean;
end;
{ @end $6D2D6C }

{ @routine $6D2EEC TXSecMaterialEffect_Create }
constructor TXSecMaterialEffect.Create(AOwner: TOSWCollection);
begin
  FMultitexture := True;
  FMapTexCoordMode := mtcmDual;
  FLibMaterialName := '';
  FLibMaterial := nil;
  FAmbient := OSWTexture.clrGray20;
  FDiffuse := OSWTexture.clrGray80;
  FEmission := OSWTexture.clrBlack;
  FSpecular := OSWTexture.clrBlack;
  FAlphaChannel := 1;
  FShininess := 1;
  FColor := clrWhite;
  FBlendingMode := bmTransparency;
  FFaceCulling := fcCull;
  FUseAmbient := False;
  FUseDiffuse := True;
  FUseEmission := True;
  FUseSpecular := False;
  FUseAlphaChannel := False;
  FUseShininess := False;
  FUseBlendMode := False;
  FUseColor := False;
  FUseJustColorIfNoLight := True;
  FUseFrontFace := True;
  FUseBackFace := True;
  FUseIgnoreFog := False;
  FUseNoLighting := False;
  FUseCullFace := False;
  FMaterialApplied := False;
  FSavedCull := False;
  FSavedBlend := False;
  FSavedAlphaTest := False;
  FSavedBlendSource := bfOne;
  FSavedBlendDest := bfZero;
  FSavedBlendAlphaFunc := cfAlways;
  FSavedColorAlphaFunc := cfAlways;
  FSavedDiffuseAlphaFunc := cfAlways;
  FSavedChannelAlphaFunc := cfAlways;
  FSavedBlendAlphaRef := 0;
  FSavedColorAlphaRef := 0;
  FSavedDiffuseAlphaRef := 0;
  FSavedChannelAlphaRef := 0;
  FSavedFog := False;
  FillChar(FSavedMaterials, SizeOf(FSavedMaterials), 0);
  FillChar(FSavedShininess, SizeOf(FSavedShininess), 0);
  FSavedColorMaterial := False;
  FSavedColorMode := 0;
  FSavedColorFace := 0;
  FSavedColor := clrWhite;
  FSavedDepthFunc := Ord(cfNever);
  inherited Create(AOwner);
end;
{ @end $6D2EEC }

{ @routine $6D30B8 TXSecMaterialEffect_Assign }
procedure TXSecMaterialEffect.Assign(Source: TPersistent);
begin
  if Source is TXSecMaterialEffect then
  begin
    FMultitexture := TXSecMaterialEffect(Source).FMultitexture;
    FMapTexCoordMode := TXSecMaterialEffect(Source).FMapTexCoordMode;
    FLibMaterialName := TXSecMaterialEffect(Source).FLibMaterialName;
    FLibMaterial := TXSecMaterialEffect(Source).FLibMaterial;
    FAmbient := TXSecMaterialEffect(Source).FAmbient;
    FDiffuse := TXSecMaterialEffect(Source).FDiffuse;
    FEmission := TXSecMaterialEffect(Source).FEmission;
    FSpecular := TXSecMaterialEffect(Source).FSpecular;
    FAlphaChannel := TXSecMaterialEffect(Source).FAlphaChannel;
    FShininess := TXSecMaterialEffect(Source).FShininess;
    FColor := TXSecMaterialEffect(Source).FColor;
    FBlendingMode := TXSecMaterialEffect(Source).FBlendingMode;
    FFaceCulling := TXSecMaterialEffect(Source).FFaceCulling;
    FUseAmbient := TXSecMaterialEffect(Source).FUseAmbient;
    FUseDiffuse := TXSecMaterialEffect(Source).FUseDiffuse;
    FUseEmission := TXSecMaterialEffect(Source).FUseEmission;
    FUseSpecular := TXSecMaterialEffect(Source).FUseSpecular;
    FUseAlphaChannel := TXSecMaterialEffect(Source).FUseAlphaChannel;
    FUseShininess := TXSecMaterialEffect(Source).FUseShininess;
    FUseBlendMode := TXSecMaterialEffect(Source).FUseBlendMode;
    FUseColor := TXSecMaterialEffect(Source).FUseColor;
    FUseJustColorIfNoLight := TXSecMaterialEffect(Source).FUseJustColorIfNoLight;
    FUseFrontFace := TXSecMaterialEffect(Source).FUseFrontFace;
    FUseBackFace := TXSecMaterialEffect(Source).FUseBackFace;
    FUseIgnoreFog := TXSecMaterialEffect(Source).FUseIgnoreFog;
    FUseNoLighting := TXSecMaterialEffect(Source).FUseNoLighting;
    FUseCullFace := TXSecMaterialEffect(Source).FUseCullFace;
    FMaterialApplied := TXSecMaterialEffect(Source).FMaterialApplied;
    FSavedCull := TXSecMaterialEffect(Source).FSavedCull;
    FSavedBlend := TXSecMaterialEffect(Source).FSavedBlend;
    FSavedAlphaTest := TXSecMaterialEffect(Source).FSavedAlphaTest;
    FSavedBlendSource := TXSecMaterialEffect(Source).FSavedBlendSource;
    FSavedBlendDest := TXSecMaterialEffect(Source).FSavedBlendDest;
    FSavedBlendAlphaFunc := TXSecMaterialEffect(Source).FSavedBlendAlphaFunc;
    FSavedColorAlphaFunc := TXSecMaterialEffect(Source).FSavedColorAlphaFunc;
    FSavedDiffuseAlphaFunc := TXSecMaterialEffect(Source).FSavedDiffuseAlphaFunc;
    FSavedChannelAlphaFunc := TXSecMaterialEffect(Source).FSavedChannelAlphaFunc;
    FSavedBlendAlphaRef := TXSecMaterialEffect(Source).FSavedBlendAlphaRef;
    FSavedColorAlphaRef := TXSecMaterialEffect(Source).FSavedColorAlphaRef;
    FSavedDiffuseAlphaRef := TXSecMaterialEffect(Source).FSavedDiffuseAlphaRef;
    FSavedChannelAlphaRef := TXSecMaterialEffect(Source).FSavedChannelAlphaRef;
    FSavedFog := TXSecMaterialEffect(Source).FSavedFog;
    FSavedMaterials := TXSecMaterialEffect(Source).FSavedMaterials;
    FSavedShininess := TXSecMaterialEffect(Source).FSavedShininess;
    FSavedColorMaterial := TXSecMaterialEffect(Source).FSavedColorMaterial;
    FSavedColorMode := TXSecMaterialEffect(Source).FSavedColorMode;
    FSavedColorFace := TXSecMaterialEffect(Source).FSavedColorFace;
    FSavedColor := TXSecMaterialEffect(Source).FSavedColor;
    FSavedDepthFunc := TXSecMaterialEffect(Source).FSavedDepthFunc;
  end;
  inherited Assign(Source);
end;
{ @end $6D30B8 }

{ @routine $6D32F4 TXSecMaterialEffect_FriendlyName }
class function TXSecMaterialEffect.FriendlyName: AnsiString;
begin
  Result := 'SecMaterialEffect';
end;
{ @end $6D32F4 }

{ @routine $6D3324 TXSecMaterialEffect_FriendlyDescription }
class function TXSecMaterialEffect.FriendlyDescription: AnsiString;
begin
  Result := 'Secondary Material Effect';
end;
{ @end $6D3324 }

{ @routine $6D335C TXSecMaterialEffect_UniqueItem }
class function TXSecMaterialEffect.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $6D335C }

{ @routine $6D3360 TXSecMaterialEffect_SetBoolProperty }
procedure TXSecMaterialEffect.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'Multitexture') then
    FMultitexture := Value
  else if SameText(Key, 'UseAmbient') then
    FUseAmbient := Value
  else if SameText(Key, 'UseDiffuse') then
    FUseDiffuse := Value
  else if SameText(Key, 'UseEmission') then
    FUseEmission := Value
  else if SameText(Key, 'UseSpecular') then
    FUseSpecular := Value
  else if SameText(Key, 'UseAlphaChannel') then
    FUseAlphaChannel := Value
  else if SameText(Key, 'UseShininess') then
    FUseShininess := Value
  else if SameText(Key, 'UseBlendMode') then
    FUseBlendMode := Value
  else if SameText(Key, 'UseColor') then
    FUseColor := Value
  else if SameText(Key, 'UseJustColorIfNoLight') then
    FUseJustColorIfNoLight := Value
  else if SameText(Key, 'UseFrontFace') then
    FUseFrontFace := Value
  else if SameText(Key, 'UseBackFace') then
    FUseBackFace := Value
  else if SameText(Key, 'UseIgnoreFog') then
    FUseIgnoreFog := Value
  else if SameText(Key, 'UseNoLighting') then
    FUseNoLighting := Value
  else if SameText(Key, 'UseCullFace') then
    FUseCullFace := Value
  else if SameText(Key, 'RenderDeferred') or SameText(Key, 'Deferred') then
    SetDeferred(Value);
end;
{ @end $6D3360 }

{ @routine $6D3680 TXSecMaterialEffect_SetIntProperty }
procedure TXSecMaterialEffect.SetIntProperty(const Key: AnsiString; Value: Integer);
begin
  if SameText(Key, 'Shininess') then
    FShininess := Value;
end;
{ @end $6D3680 }

{ @routine $6D36B4 TXSecMaterialEffect_SetFloatProperty }
procedure TXSecMaterialEffect.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'AlphaChannel') then
    FAlphaChannel := Value;
end;
{ @end $6D36B4 }

{ @routine $6D36F4 TXSecMaterialEffect_SetVectorProperty }
procedure TXSecMaterialEffect.SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(Key, 'Ambient') then
    SetVector(FAmbient, X, Y, Z, W)
  else if SameText(Key, 'Diffuse') then
    SetVector(FDiffuse, X, Y, Z, W)
  else if SameText(Key, 'Emission') then
    SetVector(FEmission, X, Y, Z, W)
  else if SameText(Key, 'Specular') then
    SetVector(FSpecular, X, Y, Z, W)
  else if SameText(Key, 'Color') then
    SetVector(FColor, X, Y, Z, W);
end;
{ @end $6D36F4 }

{ @routine $6D381C TXSecMaterialEffect_SetAffineVectorProperty }
procedure TXSecMaterialEffect.SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single);
begin
  if SameText(Key, 'Ambient') then
    SetVector(FAmbient, X, Y, Z, 0)
  else if SameText(Key, 'Diffuse') then
    SetVector(FDiffuse, X, Y, Z, 0)
  else if SameText(Key, 'Emission') then
    SetVector(FEmission, X, Y, Z, 0)
  else if SameText(Key, 'Specular') then
    SetVector(FSpecular, X, Y, Z, 0)
  else if SameText(Key, 'Color') then
    SetVector(FColor, X, Y, Z, 0);
end;
{ @end $6D381C }

{ @routine $6D3940 TXSecMaterialEffect_SetStringProperty }
procedure TXSecMaterialEffect.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'LibMaterialName') then
    SetLibMaterialName(Value)
  else if SameText(Key, 'MapTexCoordMode') then
    FMapTexCoordMode := TMapTexCoordMode(GetEnumByName(cTMapTexCoordMode, Value, Ord(FMapTexCoordMode)))
  else if SameText(Key, 'BlendingMode') then
    FBlendingMode := TBlendingMode(GetEnumByName(cTBlendingMode, Value, Ord(FBlendingMode)))
  else if SameText(Key, 'FaceCulling') then
    FFaceCulling := TFaceCulling(GetEnumByName(cTFaceCulling, Value, Ord(FFaceCulling)));
end;
{ @end $6D3940 }

{ @routine $6D3A88 TXSecMaterialEffect_GetBoolProperty }
function TXSecMaterialEffect.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'Multitexture') then
    Result := FMultitexture
  else if SameText(Key, 'UseAmbient') then
    Result := FUseAmbient
  else if SameText(Key, 'UseDiffuse') then
    Result := FUseDiffuse
  else if SameText(Key, 'UseEmission') then
    Result := FUseEmission
  else if SameText(Key, 'UseSpecular') then
    Result := FUseSpecular
  else if SameText(Key, 'UseAlphaChannel') then
    Result := FUseAlphaChannel
  else if SameText(Key, 'UseShininess') then
    Result := FUseShininess
  else if SameText(Key, 'UseBlendMode') then
    Result := FUseBlendMode
  else if SameText(Key, 'UseColor') then
    Result := FUseColor
  else if SameText(Key, 'UseJustColorIfNoLight') then
    Result := FUseJustColorIfNoLight
  else if SameText(Key, 'UseFrontFace') then
    Result := FUseFrontFace
  else if SameText(Key, 'UseBackFace') then
    Result := FUseBackFace
  else if SameText(Key, 'UseIgnoreFog') then
    Result := FUseIgnoreFog
  else if SameText(Key, 'UseNoLighting') then
    Result := FUseNoLighting
  else if SameText(Key, 'UseCullFace') then
    Result := FUseCullFace
  else if SameText(Key, 'RenderDeferred') or SameText(Key, 'Deferred') then
    Result := FRenderDeferred
  else Result := False;
end;
{ @end $6D3A88 }

{ @routine $6D3DA0 TXSecMaterialEffect_GetIntProperty }
function TXSecMaterialEffect.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'Shininess') then
    Result := FShininess
  else Result := 0;
end;
{ @end $6D3DA0 }

{ @routine $6D3DD8 TXSecMaterialEffect_GetFloatProperty }
function TXSecMaterialEffect.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'AlphaChannel') then
    Result := FAlphaChannel
  else Result := 0;
end;
{ @end $6D3DD8 }

{ @routine $6D3E1C TXSecMaterialEffect_GetVectorProperty }
procedure TXSecMaterialEffect.GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single);
begin
  if SameText(Key, 'Ambient') then
    begin
      X := FAmbient[0];
      Y := FAmbient[1];
      Z := FAmbient[2];
      W := FAmbient[3];
    end
  else if SameText(Key, 'Diffuse') then
    begin
      X := FDiffuse[0];
      Y := FDiffuse[1];
      Z := FDiffuse[2];
      W := FDiffuse[3];
    end
  else if SameText(Key, 'Emission') then
    begin
      X := FEmission[0];
      Y := FEmission[1];
      Z := FEmission[2];
      W := FEmission[3];
    end
  else if SameText(Key, 'Specular') then
    begin
      X := FSpecular[0];
      Y := FSpecular[1];
      Z := FSpecular[2];
      W := FSpecular[3];
    end
  else if SameText(Key, 'Color') then
    begin
      X := FColor[0];
      Y := FColor[1];
      Z := FColor[2];
      W := FColor[3];
    end
  else begin
    X := 0;
    Y := 0;
    Z := 0;
    W := 0;
  end;
end;
{ @end $6D3E1C }

{ @routine $6D3F94 TXSecMaterialEffect_GetAffineVectorProperty }
procedure TXSecMaterialEffect.GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single);
begin
  if SameText(Key, 'Ambient') then
    begin
      X := FAmbient[0];
      Y := FAmbient[1];
      Z := FAmbient[2];
    end
  else if SameText(Key, 'Diffuse') then
    begin
      X := FDiffuse[0];
      Y := FDiffuse[1];
      Z := FDiffuse[2];
    end
  else if SameText(Key, 'Emission') then
    begin
      X := FEmission[0];
      Y := FEmission[1];
      Z := FEmission[2];
    end
  else if SameText(Key, 'Specular') then
    begin
      X := FSpecular[0];
      Y := FSpecular[1];
      Z := FSpecular[2];
    end
  else if SameText(Key, 'Color') then
    begin
      X := FColor[0];
      Y := FColor[1];
      Z := FColor[2];
    end
  else begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
end;
{ @end $6D3F94 }

{ @routine $6D40DC TXSecMaterialEffect_GetStringProperty }
function TXSecMaterialEffect.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'LibMaterialName') then
    Result := FLibMaterialName
  else if SameText(Key, 'MapTexCoordMode') then
    Result := cTMapTexCoordMode[FMapTexCoordMode]
  else if SameText(Key, 'BlendingMode') then
    Result := cTBlendingMode[Ord(FBlendingMode)]
  else if SameText(Key, 'FaceCulling') then
    Result := cTFaceCulling[Ord(FFaceCulling)]
  else Result := '';
end;
{ @end $6D40DC }

{ @routine $6D41E0 TXSecMaterialEffect_LoadFromStruct }
function TXSecMaterialEffect.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FMultitexture := Node.ReadAsBoolean('Multitexture', FMultitexture);
    FMapTexCoordMode := TMapTexCoordMode(GetEnumByName(cTMapTexCoordMode, Node.ReadAsString('MapTexCoordMode', ''), Ord(FMapTexCoordMode)));
    SetLibMaterialName(Node.ReadAsString('LibMaterialName', FLibMaterialName));
    FAmbient := Node.ReadAsVector('Ambient', FAmbient, 4);
    FDiffuse := Node.ReadAsVector('Diffuse', FDiffuse, 4);
    FEmission := Node.ReadAsVector('Emission', FEmission, 4);
    FSpecular := Node.ReadAsVector('Specular', FSpecular, 4);
    FAlphaChannel := Node.ReadAsSingle('AlphaChannel', FAlphaChannel);
    FShininess := Node.ReadAsInteger('Shininess', FShininess);
    FColor := Node.ReadAsVector('Color', FColor, 4);
    FBlendingMode := TBlendingMode(GetEnumByName(cTBlendingMode, Node.ReadAsString('BlendingMode', ''), Ord(FBlendingMode)));
    FFaceCulling := TFaceCulling(GetEnumByName(cTFaceCulling, Node.ReadAsString('FaceCulling', ''), Ord(FFaceCulling)));
    FUseAmbient := Node.ReadAsBoolean('UseAmbient', FUseAmbient);
    FUseDiffuse := Node.ReadAsBoolean('UseDiffuse', FUseDiffuse);
    FUseEmission := Node.ReadAsBoolean('UseEmission', FUseEmission);
    FUseSpecular := Node.ReadAsBoolean('UseSpecular', FUseSpecular);
    FUseAlphaChannel := Node.ReadAsBoolean('UseAlphaChannel', FUseAlphaChannel);
    FUseShininess := Node.ReadAsBoolean('UseShininess', FUseShininess);
    FUseBlendMode := Node.ReadAsBoolean('UseBlendMode', FUseBlendMode);
    FUseColor := Node.ReadAsBoolean('UseColor', FUseColor);
    FUseJustColorIfNoLight := Node.ReadAsBoolean('UseJustColorIfNoLight', FUseJustColorIfNoLight);
    FUseFrontFace := Node.ReadAsBoolean('UseFrontFace', FUseFrontFace);
    FUseBackFace := Node.ReadAsBoolean('UseBackFace', FUseBackFace);
    FUseIgnoreFog := Node.ReadAsBoolean('UseIgnoreFog', FUseIgnoreFog);
    FUseNoLighting := Node.ReadAsBoolean('UseNoLighting', FUseNoLighting);
    FUseCullFace := Node.ReadAsBoolean('UseCullFace', FUseCullFace);
    if Node.IsExists('RenderDeferred') then
      SetDeferred(Node.ReadAsBoolean('RenderDeferred', FRenderDeferred))
    else
      SetDeferred(Node.ReadAsBoolean('Deferred', FRenderDeferred));
    Result := True;
  end
  else Result := False;
end;
{ @end $6D41E0 }

{ @routine $6D47B0 TXSecMaterialEffect_SaveToStruct }
function TXSecMaterialEffect.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsBoolean('Multitexture', FMultitexture);
    Node.WriteAsString('MapTexCoordMode', cTMapTexCoordMode[FMapTexCoordMode]);
    Node.WriteAsString('LibMaterialName', FLibMaterialName);
    Node.WriteAsVector('Ambient', FAmbient, 4);
    Node.WriteAsVector('Diffuse', FDiffuse, 4);
    Node.WriteAsVector('Emission', FEmission, 4);
    Node.WriteAsVector('Specular', FSpecular, 4);
    Node.WriteAsSingle('AlphaChannel', FAlphaChannel);
    Node.WriteAsInteger('Shininess', FShininess);
    Node.WriteAsVector('Color', FColor, 4);
    Node.WriteAsString('BlendingMode', cTBlendingMode[Ord(FBlendingMode)]);
    Node.WriteAsString('FaceCulling', cTFaceCulling[Ord(FFaceCulling)]);
    Node.WriteAsBoolean('UseAmbient', FUseAmbient);
    Node.WriteAsBoolean('UseDiffuse', FUseDiffuse);
    Node.WriteAsBoolean('UseEmission', FUseEmission);
    Node.WriteAsBoolean('UseSpecular', FUseSpecular);
    Node.WriteAsBoolean('UseAlphaChannel', FUseAlphaChannel);
    Node.WriteAsBoolean('UseShininess', FUseShininess);
    Node.WriteAsBoolean('UseBlendMode', FUseBlendMode);
    Node.WriteAsBoolean('UseColor', FUseColor);
    Node.WriteAsBoolean('UseJustColorIfNoLight', FUseJustColorIfNoLight);
    Node.WriteAsBoolean('UseFrontFace', FUseFrontFace);
    Node.WriteAsBoolean('UseBackFace', FUseBackFace);
    Node.WriteAsBoolean('UseIgnoreFog', FUseIgnoreFog);
    Node.WriteAsBoolean('UseNoLighting', FUseNoLighting);
    Node.WriteAsBoolean('UseCullFace', FUseCullFace);
    Node.WriteAsBoolean('Deferred', FRenderDeferred);
    Result := True;
  end
  else Result := False;
end;
{ @end $6D47B0 }

function TXSecMaterialEffect.GetLightShader: TXLightShader;
var
  Obj: TOSWBaseSceneObject;
  Actor, Root: TXGameObject;
  Partition: TXSpacePartition;
begin
  Result := nil;
  Obj := OwnerBaseSceneObject;
  if Obj <> nil then
  begin
    if Obj is TXGameObject then Actor := TXGameObject(Obj) else Actor := nil;
    if Actor <> nil then Root := Actor.GetRootParent else Root := nil;
    if (Root <> nil) and (Root.FParent is TXSpacePartition) then Partition := TXSpacePartition(Root.FParent)
    else Partition := nil;
    if Partition <> nil then Result := TXShadowMap(Partition.FParent).LightShader;
  end;
end;

{ @routine $6D4C78 TXSecMaterialEffect_DoApply }
procedure TXSecMaterialEffect.DoApply(var RCI: TRenderContextInfo);
begin
  FMaterialApplied := False;
  if RCI.IgnoreMaterials then Exit;
  if IsMultiPass then
  begin
    FSavedDepthFunc := Ord(RCI.States.DepthFunc);
    RCI.States.SetDepthFunc(cfLEqual);
    FLibMaterial.Apply(RCI);
  end;
  if FUseCullFace then
  begin
    FSavedCull := stCullFace in RCI.States.EnabledStates;
    if stCullFace in RCI.States.EnabledStates then
    begin
      case FFaceCulling of
        fcBufferDefault: if not RCI.FaceCulling then RCI.States.UnSetGLState(stCullFace);
        fcCull: ;
        fcNoCull: RCI.States.UnSetGLState(stCullFace);
      end;
    end
    else
    begin
      case FFaceCulling of
        fcBufferDefault: if RCI.FaceCulling then RCI.States.SetGLState(stCullFace);
        fcCull: RCI.States.SetGLState(stCullFace);
        fcNoCull: ;
      end;
    end;
    FMaterialApplied := True;
  end;
  if FUseBlendMode and not RCI.IgnoreBlendingRequests then
  begin
    FSavedBlend := stBlend in RCI.States.EnabledStates;
    FSavedAlphaTest := stAlphaTest in RCI.States.EnabledStates;
    FSavedBlendSource := RCI.States.BlendSourceAlpha;
    FSavedBlendDest := RCI.States.BlendDestinationAlpha;
    FSavedBlendAlphaFunc := RCI.States.AlphaFunction;
    FSavedBlendAlphaRef := RCI.States.AlphaReference;
    case FBlendingMode of
      bmOpaque: begin
        RCI.States.UnSetGLState(stBlend);
        RCI.States.UnSetGLState(stAlphaTest);
      end;
      bmTransparency: begin
        RCI.States.SetGLState(stBlend);
        RCI.States.SetGLState(stAlphaTest);
        RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
      end;
      bmAdditive: begin
        RCI.States.SetGLState(stBlend);
        RCI.States.SetGLState(stAlphaTest);
        RCI.States.SetBlendFunc(bfSrcAlpha, bfOne);
      end;
      bmAlphaTest50: begin
        RCI.States.UnSetGLState(stBlend);
        RCI.States.UnSetGLState(stAlphaTest);
        RCI.States.SetGLState(stAlphaTest);
        RCI.States.SetGLAlphaFunction(cfGEqual, 0.5);
      end;
      bmAlphaTest100: begin
        RCI.States.UnSetGLState(stBlend);
        RCI.States.UnSetGLState(stAlphaTest);
        RCI.States.SetGLState(stAlphaTest);
        RCI.States.SetGLAlphaFunction(cfGEqual, 1);
      end;
      bmModulate: begin
        RCI.States.SetGLState(stBlend);
        RCI.States.SetGLState(stAlphaTest);
        RCI.States.SetBlendFunc(bfDstColor, bfZero);
      end;
    end;
    FMaterialApplied := True;
  end;
  if FUseIgnoreFog then
  begin
    FSavedFog := stFog in RCI.States.EnabledStates;
    if FSavedFog then
    begin
      RCI.States.UnSetGLState(stFog);
      RCI.FogDisabledCount := RCI.FogDisabledCount + 1;
      FMaterialApplied := True;
    end;
  end;
  FSavedMaterials[0].Emission := RCI.States.GetGLMaterialEmissionColor($404);
  FSavedMaterials[0].Ambient := RCI.States.GetGLMaterialAmbientColor($404);
  FSavedMaterials[0].Diffuse := RCI.States.GetGLMaterialDiffuseColor($404);
  FSavedMaterials[0].Specular := RCI.States.GetGLMaterialSpecularColor($404);
  FSavedMaterials[1].Emission := RCI.States.GetGLMaterialEmissionColor($405);
  FSavedMaterials[1].Ambient := RCI.States.GetGLMaterialAmbientColor($405);
  FSavedMaterials[1].Diffuse := RCI.States.GetGLMaterialDiffuseColor($405);
  FSavedMaterials[1].Specular := RCI.States.GetGLMaterialSpecularColor($405);
  FSavedShininess[0] := RCI.States.GetGLMaterialShininess($404);
  FSavedShininess[1] := RCI.States.GetGLMaterialShininess($405);
  if (FUseJustColorIfNoLight and not (stLighting in RCI.States.EnabledStates)) or FUseNoLighting then
  begin
    FSavedColorMaterial := stColorMaterial in RCI.States.EnabledStates;
    FSavedColorFace := RCI.States.ColorMaterialFace;
    FSavedColorMode := RCI.States.ColorMaterialMode;
    glGetFloatv($B00, @FSavedColor);
    RCI.States.SetGLState(stColorMaterial);
    RCI.States.SetGLColorMaterial($408, $1602);
    glColor4fv(@FColor);
    FSavedColorAlphaRef := RCI.States.AlphaReference;
    FSavedColorAlphaFunc := RCI.States.AlphaFunction;
    if (stBlend in RCI.States.EnabledStates) and (stAlphaTest in RCI.States.EnabledStates) and not RCI.IgnoreBlendingRequests and
       (FSavedColorAlphaRef + 0.1 > FColor[3]) then RCI.States.SetGLAlphaFunction(FSavedColorAlphaFunc, FColor[3] - 0.1);

    FMaterialApplied := True;
  end
  else
  begin
    if FUseAmbient then
    begin
      if FUseFrontFace then RCI.States.SetGLMaterialAmbientColor($404, FAmbient);
      if FUseBackFace then RCI.States.SetGLMaterialAmbientColor($405, FAmbient);
      FMaterialApplied := True;
    end;
    if FUseDiffuse then
    begin
      if FUseFrontFace then RCI.States.SetGLMaterialDiffuseColor($404, FDiffuse);
      if FUseBackFace then RCI.States.SetGLMaterialDiffuseColor($405, FDiffuse);
      FSavedDiffuseAlphaRef := RCI.States.AlphaReference;
      FSavedDiffuseAlphaFunc := RCI.States.AlphaFunction;
      if (stBlend in RCI.States.EnabledStates) and (stAlphaTest in RCI.States.EnabledStates) and not RCI.IgnoreBlendingRequests and
         (FSavedDiffuseAlphaRef + 0.1 > FDiffuse[3]) then RCI.States.SetGLAlphaFunction(FSavedDiffuseAlphaFunc, FDiffuse[3] - 0.1);

      FMaterialApplied := True;
    end;
    if FUseEmission then
    begin
      if FUseFrontFace then RCI.States.SetGLMaterialEmissionColor($404, FEmission);
      if FUseBackFace then RCI.States.SetGLMaterialEmissionColor($405, FEmission);
      FMaterialApplied := True;
    end;
    if FUseSpecular then
    begin
      if FUseFrontFace then RCI.States.SetGLMaterialSpecularColor($404, FSpecular);
      if FUseBackFace then RCI.States.SetGLMaterialSpecularColor($405, FSpecular);
      FMaterialApplied := True;
    end;
    if FUseAlphaChannel then
    begin
      if FUseFrontFace then RCI.States.SetGLMaterialAlphaChannel($404, FAlphaChannel);
      if FUseBackFace then RCI.States.SetGLMaterialAlphaChannel($405, FAlphaChannel);
      FSavedChannelAlphaRef := RCI.States.AlphaReference;
      FSavedChannelAlphaFunc := RCI.States.AlphaFunction;
      if (stBlend in RCI.States.EnabledStates) and (stAlphaTest in RCI.States.EnabledStates) and not RCI.IgnoreBlendingRequests and
         (FSavedChannelAlphaRef + 0.1 > FAlphaChannel) then RCI.States.SetGLAlphaFunction(FSavedChannelAlphaFunc, FAlphaChannel - 0.1);

      FMaterialApplied := True;
    end;
    if FUseShininess then
    begin
      if FUseFrontFace then RCI.States.SetGLMaterialShininess($404, FShininess);
      if FUseBackFace then RCI.States.SetGLMaterialShininess($405, FShininess);
      FMaterialApplied := True;
    end;
    if FUseColor then
    begin
      FSavedColorMaterial := stColorMaterial in RCI.States.EnabledStates;
      FSavedColorFace := RCI.States.ColorMaterialFace;
      FSavedColorMode := RCI.States.ColorMaterialMode;
      glGetFloatv($B00, @FSavedColor);
      RCI.States.SetGLState(stColorMaterial);
      RCI.States.SetGLColorMaterial($408, $1602);
      glColor4fv(@FColor);
      FSavedColorAlphaRef := RCI.States.AlphaReference;
      FSavedColorAlphaFunc := RCI.States.AlphaFunction;
      if (stBlend in RCI.States.EnabledStates) and (stAlphaTest in RCI.States.EnabledStates) and not RCI.IgnoreBlendingRequests and
         (FSavedColorAlphaRef + 0.1 > FColor[3]) then RCI.States.SetGLAlphaFunction(FSavedColorAlphaFunc, FColor[3] - 0.1);

      FMaterialApplied := True;
    end;
  end;
  if IsMultiTexture then
  begin
    FLibMaterial.Material.GetTexture.ApplyAsTexture2(RCI, FLibMaterial);
    xglPushState;
    xglSetMapTexCoordMode(FMapTexCoordMode);
  end;
end;
{ @end $6D4C78 }

{ @routine $6D549C TXSecMaterialEffect_DoUnApply }
procedure TXSecMaterialEffect.DoUnApply(var RCI: TRenderContextInfo);
begin
  if FMaterialApplied then
  begin
    if IsMultiTexture then
    begin
      xglPopState;
      FLibMaterial.Material.GetTexture.UnApplyAsTexture2(RCI, FLibMaterial);
    end;
    if (FUseJustColorIfNoLight and not (stLighting in RCI.States.EnabledStates)) or FUseNoLighting then
    begin
      glColor4fv(@FSavedColor);
      RCI.States.SetGLColorMaterial(FSavedColorFace, FSavedColorMode);
      RCI.States.SetGLState(stColorMaterial, FSavedColorMaterial);
      RCI.States.SetGLAlphaFunction(FSavedColorAlphaFunc, FSavedColorAlphaRef);
    end
    else
    begin
      if FUseAmbient then
      begin
        if FUseFrontFace then RCI.States.SetGLMaterialAmbientColor($404, FSavedMaterials[0].Ambient);
        if FUseBackFace then RCI.States.SetGLMaterialAmbientColor($405, FSavedMaterials[1].Ambient);
      end;
      if FUseDiffuse then
      begin
        if FUseFrontFace then RCI.States.SetGLMaterialDiffuseColor($404, FSavedMaterials[0].Diffuse);
        if FUseBackFace then RCI.States.SetGLMaterialDiffuseColor($405, FSavedMaterials[1].Diffuse);
        RCI.States.SetGLAlphaFunction(FSavedDiffuseAlphaFunc, FSavedDiffuseAlphaRef);
      end;
      if FUseEmission then
      begin
        if FUseFrontFace then RCI.States.SetGLMaterialEmissionColor($404, FSavedMaterials[0].Emission);
        if FUseBackFace then RCI.States.SetGLMaterialEmissionColor($405, FSavedMaterials[1].Emission);
      end;
      if FUseSpecular then
      begin
        if FUseFrontFace then RCI.States.SetGLMaterialSpecularColor($404, FSavedMaterials[0].Specular);
        if FUseBackFace then RCI.States.SetGLMaterialSpecularColor($405, FSavedMaterials[1].Specular);
      end;
      if FUseAlphaChannel then
      begin
        if FUseFrontFace then RCI.States.SetGLMaterialDiffuseColor($404, FSavedMaterials[0].Diffuse);
        if FUseBackFace then RCI.States.SetGLMaterialDiffuseColor($405, FSavedMaterials[1].Diffuse);
        RCI.States.SetGLAlphaFunction(FSavedChannelAlphaFunc, FSavedChannelAlphaRef);
      end;
      if FUseShininess then
      begin
        if FUseFrontFace then RCI.States.SetGLMaterialShininess($404, FSavedShininess[0]);
        if FUseBackFace then RCI.States.SetGLMaterialShininess($405, FSavedShininess[1]);
      end;
      if FUseColor then
      begin
        glColor4fv(@FSavedColor);
        RCI.States.SetGLColorMaterial(FSavedColorFace, FSavedColorMode);
        RCI.States.SetGLState(stColorMaterial, FSavedColorMaterial);
        RCI.States.SetGLAlphaFunction(FSavedColorAlphaFunc, FSavedColorAlphaRef);
      end;
    end;
    if FUseIgnoreFog and FSavedFog then
    begin
      if RCI.FogDisabledCount > 0 then Dec(RCI.FogDisabledCount);
      if RCI.FogDisabledCount = 0 then RCI.States.SetGLState(stFog);
    end;
    if FUseBlendMode and not RCI.IgnoreBlendingRequests then
    begin
      RCI.States.SetGLState(stBlend, FSavedBlend);
      RCI.States.SetGLState(stAlphaTest, FSavedAlphaTest);
      RCI.States.SetBlendFunc(FSavedBlendSource, FSavedBlendDest);
      RCI.States.SetGLAlphaFunction(FSavedBlendAlphaFunc, FSavedBlendAlphaRef);
    end;
    if FUseCullFace and ((stCullFace in RCI.States.EnabledStates) <> FSavedCull) then RCI.States.SetGLState(stCullFace, FSavedCull);
    if IsMultiPass then
    begin
      FLibMaterial.UnApply(RCI);
      RCI.States.SetDepthFunc(TComparisonFunction(FSavedDepthFunc));
      if RCI.CurrentLibMaterial <> nil then TOSWLibMaterial(RCI.CurrentLibMaterial).Apply(RCI)
      else if (OwnerBaseSceneObject <> nil) and OwnerBaseSceneObject.InheritsFrom(TOSWCustomSceneObject) then
        TOSWCustomSceneObject(OwnerBaseSceneObject).Material.Apply(RCI);
    end;
  end;
  FMaterialApplied := False;
end;
{ @end $6D549C }

{ @routine $6D5830 TXSecMaterialEffect_IsMultiPass }
function TXSecMaterialEffect.IsMultiPass: Boolean;
begin
  Result := not FMultitexture and (FLibMaterial <> nil);
end;
{ @end $6D5830 }

{ @routine $6D5844 TXSecMaterialEffect_IsMultiTexture }
function TXSecMaterialEffect.IsMultiTexture: Boolean;
begin
  Result := FMultitexture and (FLibMaterial <> nil);
end;
{ @end $6D5844 }

{ @routine $6D5858 TXSecMaterialEffect_PreRender }
procedure TXSecMaterialEffect.PreRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  if FMultitexture then DoApply(RCI);
end;
{ @end $6D5858 }

{ @routine $6D5868 TXSecMaterialEffect_PostRender }
procedure TXSecMaterialEffect.PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
var
  Obj: TOSWBaseSceneObject;
begin
  if FMultitexture then DoUnApply(RCI)
  else if not RCI.IgnoreMaterials then
  begin
    DoApply(RCI);
    Obj := OwnerBaseSceneObject;
    if Obj <> nil then Obj.DoRender(RCI, True, False);
    DoUnApply(RCI);
  end;
end;
{ @end $6D5868 }

{ @routine $6D58B8 TXRenderDeferredEffect_Create }
constructor TXRenderDeferredEffect.Create(AOwner: TOSWCollection);
begin
  SetDeferred(True);
  inherited Create(AOwner);
end;
{ @end $6D58B8 }

{ @routine $6D58FC TXRenderDeferredEffect_FriendlyName }
class function TXRenderDeferredEffect.FriendlyName: AnsiString;
begin
  Result := 'RenderDeferredEffect';
end;
{ @end $6D58FC }

{ @routine $6D5930 TXRenderDeferredEffect_FriendlyDescription }
class function TXRenderDeferredEffect.FriendlyDescription: AnsiString;
begin
  Result := 'Render Deferred Effect';
end;
{ @end $6D5930 }

{ @routine $6D5964 TXRenderDeferredEffect_UniqueItem }
class function TXRenderDeferredEffect.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $6D5964 }

{ @routine $6D5968 TXTLFAnimationEffect_Create }
constructor TXTLFAnimationEffect.Create(AOwner: TOSWCollection);
var
  DynamicCount: Integer;
begin
  FEnabled := True;
  if OwnerBaseSceneObject <> nil then
  begin
    OwnerBaseSceneObject.SetUseIdentityMatrix(False);
    if OwnerBaseSceneObject is TXGameObject then
    begin
      DynamicCount := 0;
      TXGameObject(OwnerBaseSceneObject).GetRootParent.SetupIdentityRecTransformation(DynamicCount);
    end;
  end;
  inherited Create(AOwner);
end;
{ @end $6D5968 }

{ @routine $6D59F8 TXTLFAnimationEffect_Assign }
procedure TXTLFAnimationEffect.Assign(Source: TPersistent);
begin
  if Source is TXTLFAnimationEffect then FEnabled := TXTLFAnimationEffect(Source).FEnabled;
  inherited Assign(Source);
end;
{ @end $6D59F8 }

{ @routine $6D5A24 TXTLFAnimationEffect_FriendlyName }
class function TXTLFAnimationEffect.FriendlyName: AnsiString;
begin
  Result := 'TLFAnimationEffect';
end;
{ @end $6D5A24 }

{ @routine $6D5A54 TXTLFAnimationEffect_FriendlyDescription }
class function TXTLFAnimationEffect.FriendlyDescription: AnsiString;
begin
  Result := 'TLF Animation Effect';
end;
{ @end $6D5A54 }

{ @routine $6D5A88 TXTLFAnimationEffect_UniqueItem }
class function TXTLFAnimationEffect.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $6D5A88 }

{ @routine $6D5A8C TXTLFAnimationEffect_SetBoolProperty }
procedure TXTLFAnimationEffect.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  FEnabled := Value;
end;
{ @end $6D5A8C }

{ @routine $6D5A90 TXTLFAnimationEffect_GetBoolProperty }
function TXTLFAnimationEffect.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  Result := FEnabled;
end;
{ @end $6D5A90 }

{ @routine $6D5A94 TXTLFAnimationEffect_LoadFromStruct }
function TXTLFAnimationEffect.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FEnabled := Node.ReadAsBoolean('FullHierarchy', FEnabled);
    Result := True;
  end
  else Result := False;
end;
{ @end $6D5A94 }

{ @routine $6D5B34 TXTLFAnimationEffect_SaveToStruct }
function TXTLFAnimationEffect.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsBoolean('FullHierarchy', FEnabled);
    Result := True;
  end
  else Result := False;
end;
{ @end $6D5B34 }

{ @routine $6D5D0C TXTLFAnimationEffect_PreRender }
procedure TXTLFAnimationEffect.PreRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
var
  GameObject: TXGameObject;
  Blend: Single;
  First, Second, AnimationMatrix: TMatrix;

  // @nested $6D5C0C DoFullHierarchy
  procedure DoFullHierarchy(Parent: TOSWBaseSceneObject); // @addr $6D5C0C
  var
    I: Integer;
    Child: TOSWBaseSceneObject;
    Local: TMatrix;
  begin
    for I := 1 to Parent.GetCount - 1 do
    begin
      Child := Parent.Get(I);
      VectorScale(Child.LeftVector, Child.FScale.FCoords[0], Local[0]);
      VectorScale(Child.FUp.FCoords, Child.FScale.FCoords[1], Local[1]);
      VectorScale(Child.FDirection.FCoords, Child.FScale.FCoords[2], Local[2]);
      SetVector(Local[3], Child.FPosition.FCoords);
      Child.SetUseIdentityMatrix(False);
      Child.ForceLocalMatrix(MatrixMultiply(MatrixMultiply(GameObject.GetMatrix, AnimationMatrix), Local));
      if FEnabled then DoFullHierarchy(Child);
    end;
  end;

begin
  if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
  begin
    GameObject := TXGameObject(OwnerBaseSceneObject);
    if (GameObject.FActor.FMasterObject.FActorType = aarTransform) and
       (GameObject.FActor.FMasterObject.FRootFrame.SkeletonCount > 0) then
      with GameObject.FActor do
      begin
        if FTransitionFrame > -1 then
        begin
          Blend := ClampValue((FEndFrame - (FTransitionFrame + FFrameDelta)) /
            (FEndFrame - FStartFrame), 0, 1);
          First := FMasterObject.GetTransformationFrameListMatrix(FCurrentFrame);
          Second := FMasterObject.GetTransformationFrameListMatrix(FTransitionFrame);
          MatrixLerp(First, Second, Blend, AnimationMatrix);
        end
        else AnimationMatrix := FMasterObject.GetTransformationFrameListMatrix(FCurrentFrame);
        DoFullHierarchy(GameObject);
      end;
  end;
end;
{ @end $6D5D0C }

{ @routine $6D5E54 TXAlphaFadeAroundEffect_IsFilterTest }
function TXAlphaFadeAroundEffect.IsFilterTest(Obj: TOSWBaseSceneObject): Boolean;
var
  RaceTag: Integer;
begin
  if (Obj = nil) or (Obj = OwnerBaseSceneObject) then
  begin
    Result := False;
    Exit;
  end;
  if Obj is TXGameObject then
  begin
    if TXGameObject(Obj).GetRace <> nil then RaceTag := TXRace(TXGameObject(Obj).GetRace).FTag else RaceTag := 0;
    if (not FFilterVisible or Obj.FVisible) and
      ((FFilterBoundMin = 0) or (Obj.BoundingSphereRadius > FFilterBoundMin)) and
      ((FFilterBoundMax = 0) or (Obj.BoundingSphereRadius < FFilterBoundMax)) and
      (((FConditRaceTag = cfExclude) and (FFilterRaceTag.IndexOf(RaceTag) = -1)) or
       ((FConditRaceTag = cfInclude) and (FFilterRaceTag.IndexOf(RaceTag) <> -1))) and
      (((FConditPlrName = cfExclude) and (FFilterPlrName.IndexOf(TXGameObject(Obj).GetPlayerName) = -1)) or
       ((FConditPlrName = cfInclude) and (FFilterPlrName.IndexOf(TXGameObject(Obj).GetPlayerName) <> -1))) and
      (((FConditBasName = cfExclude) and (FFilterBasName.IndexOf(TXGameObject(Obj).GetBaseName) = -1)) or
       ((FConditBasName = cfInclude) and (FFilterBasName.IndexOf(TXGameObject(Obj).GetBaseName) <> -1))) then
      Result := True
    else Result := False;
  end
  else if (not FFilterVisible or Obj.FVisible) and
  ((FFilterBoundMin = 0) or (Obj.BoundingSphereRadius > FFilterBoundMin)) and
  ((FFilterBoundMax = 0) or (Obj.BoundingSphereRadius < FFilterBoundMax)) then
    Result := True
  else Result := False;
end;
{ @end $6D5E54 }

{ @routine $6D6030 TXAlphaFadeAroundEffect_GetDistXYZ }
function TXAlphaFadeAroundEffect.GetDistXYZ: Boolean;
begin
  Result := not FDistXZ;
end;
{ @end $6D6030 }

{ @routine $6D6038 TXAlphaFadeAroundEffect_SetDistXYZ }
procedure TXAlphaFadeAroundEffect.SetDistXYZ(Value: Boolean);
begin
  FDistXZ := not Value;
end;
{ @end $6D6038 }

{ @routine $6D6040 TXAlphaFadeAroundEffect_GetObjectEffect }
function TXAlphaFadeAroundEffect.GetObjectEffect(Obj: TOSWBaseSceneObject): TXLifeColorEffect;
var
  I: Integer;
begin
  if (Obj <> nil) and Obj.GetEffectsStored then
  begin
    I := Obj.Effects.IndexOfName(FKeyEff, TXLifeColorEffect);
    if (I >= 0) and (I < Obj.Effects.FCount) then Result := TXLifeColorEffect(Obj.Effects.GetEffect(I))
    else Result := nil;
  end
  else Result := nil;
end;
{ @end $6D6040 }

{ @routine $6D6098 TXAlphaFadeAroundEffect_GetOrCreateObjectEffect }
function TXAlphaFadeAroundEffect.GetOrCreateObjectEffect(Obj: TOSWBaseSceneObject; Alpha: Single): TXLifeColorEffect;
var
  I: Integer;
  Current: Single;
  StartColor, EndColor: TXLifeColor;
begin
  Result := GetObjectEffect(Obj);
  if Result = nil then
  begin
    if Obj.Effects.CanAdd(TXLifeColorEffect) then
    begin
      Result := TXLifeColorEffect(Obj.Effects.AddNew(TXLifeColorEffect));
      Result.SetName(FKeyEff);
      Result.SetUseAmbient(False);
      Result.SetUseDiffuse(False);
      Result.SetUseEmission(False);
      Result.SetUseSpecular(False);
      Result.SetUseShininess(False);
      Result.SetUseTexOffset(False);
      Result.SetUseTexScale(False);
      Result.SetUseShaderID(False);
      Result.SetUseColor(False);
      Result.SetUseJustColorIfNoLight(False);
      Result.SetUseIgnoreFog(False);
      Result.SetUseNoLighting(False);
      Result.SetUseCullFace(False);
      Result.SetUseAlphaChannel(True);
      Result.SetUseBlendMode(True);
      Result.SetUseFrontFace(True);
      Result.SetUseBackFace(True);
      Result.FBlendingMode := bmTransparency;
      Result.SetDeferred(True);
      Result.FLoop := False;
      Result.FLoopBackward := False;
      Result.FOnEndReachedFreeEffect := False;
      Result.FEnable := True;
      Result.FDeltaTime := 0;
      StartColor := Result.Add;
      StartColor.FAlphaChannel := FStartAlpha;
      StartColor.FTime := FLerpTime;
      EndColor := Result.Add;
      EndColor.FAlphaChannel := Alpha;
      EndColor.FTime := 0;
      Result.FCurrIndex := 0;
    end;
  end
  else if (Result.GetNextAlphaChannel <> Alpha) or Result.FOnEndReachedFreeEffect then
  begin
    Current := OSWGeometry.Lerp(Result.GetCurrAlphaChannel, Result.GetNextAlphaChannel, Result.FDeltaTime);
    Result.Clear;
    StartColor := Result.Add;
    StartColor.FAlphaChannel := Current;
    StartColor.FTime := FLerpTime;
    EndColor := Result.Add;
    EndColor.FAlphaChannel := Alpha;
    EndColor.FTime := 0;
    Result.FCurrIndex := 0;
    Result.FDeltaTime := 0;
    Result.FOnEndReachedFreeEffect := False;
  end;
  if FFadeChildren and (Obj <> nil) and (Result <> nil) then
  begin
    if Obj is TXGameObject then
    begin
      for I := 1 to Obj.GetCount - 1 do GetOrCreateObjectEffect(Obj.Get(I), Alpha);
    end
    else
    begin
      for I := 0 to Obj.GetCount - 1 do GetOrCreateObjectEffect(Obj.Get(I), Alpha);
    end;
  end;
end;
{ @end $6D6098 }

{ @routine $6D62EC TXAlphaFadeAroundEffect_FreeObjectEffect }
function TXAlphaFadeAroundEffect.FreeObjectEffect(Obj: TOSWBaseSceneObject): TXLifeColorEffect;
var
  I: Integer;
  Alpha: Single;
  Color: TXLifeColor;
begin
  Result := GetObjectEffect(Obj);
  if (Result <> nil) and not Result.FOnEndReachedFreeEffect then
  begin
    Alpha := OSWGeometry.Lerp(Result.GetCurrAlphaChannel, Result.GetNextAlphaChannel, Result.FDeltaTime);
    if Result.GetCurrLifeColor <> nil then Result.GetCurrLifeColor.FTime := 0;
    if Result.GetNextLifeColor <> nil then Result.GetNextLifeColor.FAlphaChannel := Alpha;
    Color := Result.Get(Result.Count - 1);
    if Color <> nil then Color.FTime := FLerpTime;
    Color := Result.Add;
    Color.FAlphaChannel := FStartAlpha;
    Color.FTime := 0;
    Result.FOnEndReachedFreeEffect := True;
  end;
  if FFadeChildren and (Obj <> nil) then
  begin
    if Obj is TXGameObject then
    begin
      for I := 1 to Obj.GetCount - 1 do FreeObjectEffect(Obj.Get(I));
    end
    else
    begin
      for I := 0 to Obj.GetCount - 1 do FreeObjectEffect(Obj.Get(I));
    end;
  end;
end;
{ @end $6D62EC }

{ @routine $6D6424 TXAlphaFadeAroundEffect_ObjectDistance }
function TXAlphaFadeAroundEffect.ObjectDistance(Obj: TOSWBaseSceneObject): Single;
var
  Owner: TOSWBaseSceneObject;
begin
  Owner := OwnerBaseSceneObject;
  if (Owner <> nil) and (Obj <> nil) then
  begin
    if FDistXZ then Result := VectorDistanceXZ(Owner.GetAbsolutePosition, Obj.GetAbsolutePosition)
    else Result := VectorDistance(Owner.GetAbsolutePosition, Obj.GetAbsolutePosition);
    if FDistBoundingObj then Result := Result - Obj.BoundingSphereRadius * FScaleBoundingObj;
    if FDistBoundingOwn then Result := Result - Owner.BoundingSphereRadius * FScaleBoundingOwn;
    if Result < FMinDist then Result := FMinDist;
  end
  else Result := FMaxDist * FMaxDist;
end;
{ @end $6D6424 }

{ @routine $6D64F8 TXAlphaFadeAroundEffect_ClearObjects }
procedure TXAlphaFadeAroundEffect.ClearObjects;
begin
  while FObjects.Count > 0 do ExcludeObject(0);
end;
{ @end $6D64F8 }

{ @routine $6D6514 TXAlphaFadeAroundEffect_AroundObjects }
procedure TXAlphaFadeAroundEffect.AroundObjects;
var
  I: Integer;
  Obj, Owner: TOSWBaseSceneObject;
  Distance: Single;
  Nearby: TPersistentObjectList;
begin
  for I := FObjects.Count - 1 downto 0 do
  begin
    Obj := TOSWBaseSceneObject(FObjects.List^[I]);
    Distance := ObjectDistance(Obj);
    if (Distance > FMaxDist) or not IsFilterTest(Obj) then ExcludeObject(I);
  end;
  Owner := OwnerBaseSceneObject;
  Nearby := TPersistentObjectList.Create;
  if (gProject <> nil) and (Owner <> nil) then
    gProject.GetSpacePartition.GetGameObjectsInRadius(Owner.GetAbsolutePosition[0], Owner.GetAbsolutePosition[2], FRadius,
      Nearby, False, False, nil, -1, nil, False, False, False, False, False, False);
  for I := 0 to Nearby.Count - 1 do
  begin
    Obj := TOSWBaseSceneObject(Nearby.List^[I]);
    Distance := ObjectDistance(Obj);
    if (Distance <= FMaxDist) and IsFilterTest(Obj) then IncludeObject(Obj);
  end;
  Nearby.Free;
end;
{ @end $6D6514 }

{ @routine $6D6638 TXAlphaFadeAroundEffect_ObjectAlpha }
function TXAlphaFadeAroundEffect.ObjectAlpha(Obj: TOSWBaseSceneObject): Single;
var
  Distance, T: Single;
begin
  if (OwnerBaseSceneObject <> nil) and (Obj <> nil) then
  begin
    Distance := ObjectDistance(Obj);
    if Distance > FMaxDist then Distance := FMaxDist;
    T := (Distance - FMinDist) / (FMaxDist - FMinDist);
    Result := ClampValue(OSWGeometry.Lerp(FMinAlpha, FMaxAlpha, T), FMinAlpha, FMaxAlpha);
  end
  else Result := FMaxAlpha;
end;
{ @end $6D6638 }

{ @routine $6D66BC TXAlphaFadeAroundEffect_IncludeObject }
function TXAlphaFadeAroundEffect.IncludeObject(Obj: TOSWBaseSceneObject): Boolean;
{ The caller ignores the result, which the native routine leaves unassigned. }
var
  Owner: TOSWBaseSceneObject;
  Effect: TXLifeColorEffect;
  Alpha: Single;
begin
  Owner := OwnerBaseSceneObject;
  if (Owner <> nil) and (Obj <> nil) then
  begin
    Alpha := ObjectAlpha(Obj);
    Effect := GetObjectEffect(Obj);
    if (Effect = nil) or (Effect.FFadeOwner = nil) or Effect.FOnEndReachedFreeEffect or
       (Effect.FFadeOwner = Owner) or (Effect.GetLerpAlphaChannel > Alpha) then
    begin
      Effect := GetOrCreateObjectEffect(Obj, Alpha);
      if Effect <> nil then Effect.FFadeOwner := Owner;
    end;
    if (Effect <> nil) and (FObjects.IndexOf(Obj) = -1) then
    begin
      FObjects.Add(Obj);
      Effect.RegisterFreeCallback(NotifyFree);
    end;
  end;
end;
{ @end $6D66BC }

function TXAlphaFadeAroundEffect.ExcludeObject(Obj: TOSWBaseSceneObject): Boolean;
begin
  ExcludeObject(FObjects.IndexOf(Obj));
end;

{ @routine $6D6770 TXAlphaFadeAroundEffect_ExcludeObject }
procedure TXAlphaFadeAroundEffect.ExcludeObject(Index: Integer);
var
  Obj: TOSWBaseSceneObject;
  UnusedLocal: array[0..3] of Byte;
  Effect: TXLifeColorEffect;
begin
  if (Index >= 0) and (Index < FObjects.Count) then
  begin
    Obj := TOSWBaseSceneObject(FObjects.List^[Index]);
    Effect := GetObjectEffect(Obj);
    if (Effect <> nil) and (OwnerBaseSceneObject = Effect.FFadeOwner) then
    begin
      FreeObjectEffect(Obj);
      Effect.FFadeOwner := nil;
    end;
    if Effect <> nil then Effect.UnregisterFreeCallback(NotifyFree);
    FObjects.Delete(Index);
  end;
end;
{ @end $6D6770 }

function TXAlphaFadeAroundEffect.GetObject(Index: Integer): TOSWBaseSceneObject;
begin
  if (Index >= 0) and (Index < FObjects.Count) then
    Result := TOSWBaseSceneObject(FObjects.List^[Index])
  else
    Result := nil;
end;

{ @routine $6D67DC TXAlphaFadeAroundEffect_GetCount }
function TXAlphaFadeAroundEffect.GetCount: Integer;
begin
  Result := FObjects.Count;
end;
{ @end $6D67DC }

{ @routine $6D67E4 TXAlphaFadeAroundEffect_NotifyFree }
procedure TXAlphaFadeAroundEffect.NotifyFree(Sender: TObject);
begin
  if Sender is TXLifeColorEffect then FObjects.Remove(TXLifeColorEffect(Sender).OwnerBaseSceneObject)
  else if Sender is TOSWBaseSceneObject then FObjects.Remove(Sender);
end;
{ @end $6D67E4 }

{ @routine $6D6830 TXAlphaFadeAroundEffect_Create }
constructor TXAlphaFadeAroundEffect.Create(AOwner: TOSWCollection);
begin
  FKeyEff := 'alphaFadeAround';
  FEnable := True;
  FDistXZ := True;
  FDistBoundingObj := True;
  FScaleBoundingObj := 0.5;
  FDistBoundingOwn := False;
  FScaleBoundingOwn := 1;
  FLerpTime := 0.1;
  FStartAlpha := 1;
  FMinAlpha := 0.3;
  FMaxAlpha := 1;
  FMinDist := 0;
  FMaxDist := 2;
  FRadius := 4;
  FFadeChildren := True;
  FFilterVisible := True;
  FFilterRaceTag := TIntegerList.Create;
  FConditRaceTag := cfExclude;
  FFilterPlrName := TStringList.Create;
  FConditPlrName := cfExclude;
  FFilterBasName := TStringList.Create;
  FConditBasName := cfExclude;
  FObjects := TPersistentObjectList.Create;
  FFilterBoundMin := 0;
  FFilterBoundMax := 0;
  inherited Create(AOwner);
end;
{ @end $6D6830 }

{ @routine $6D6938 TXAlphaFadeAroundEffect_Destroy }
destructor TXAlphaFadeAroundEffect.Destroy;
begin
  ClearObjects;
  FFilterRaceTag.Free;
  FFilterPlrName.Free;
  FFilterBasName.Free;
  FObjects.Free;
  inherited Destroy;
end;
{ @end $6D6938 }

{ @routine $6D6984 TXAlphaFadeAroundEffect_Assign }
procedure TXAlphaFadeAroundEffect.Assign(Source: TPersistent);
begin
  if Source is TXAlphaFadeAroundEffect then
  begin
    with TXAlphaFadeAroundEffect(Source) do
    begin
      Self.FKeyEff := FKeyEff;
    Self.FEnable := FEnable;
    Self.FDistXZ := FDistXZ;
    Self.FDistBoundingObj := FDistBoundingObj;
    Self.FScaleBoundingObj := FScaleBoundingObj;
    Self.FDistBoundingOwn := FDistBoundingOwn;
    Self.FScaleBoundingOwn := FScaleBoundingOwn;
    Self.FLerpTime := FLerpTime;
    Self.FStartAlpha := FStartAlpha;
    Self.FMinAlpha := FMinAlpha;
    Self.FMaxAlpha := FMaxAlpha;
    Self.FMinDist := FMinDist;
    Self.FMaxDist := FMaxDist;
    Self.FRadius := FRadius;
    Self.FFadeChildren := FFadeChildren;
    Self.FFilterVisible := FFilterVisible;
    Self.FFilterRaceTag.Assign(FFilterRaceTag);
    Self.FConditRaceTag := FConditRaceTag;
    Self.FFilterPlrName.Assign(FFilterPlrName);
    Self.FConditPlrName := FConditPlrName;
    Self.FFilterBasName.Assign(FFilterBasName);
    Self.FConditBasName := FConditBasName;
    Self.ClearObjects;
    Self.FFilterBoundMin := FFilterBoundMin;
    Self.FFilterBoundMax := FFilterBoundMax;
    end;
  end;
  inherited Assign(Source);
end;
{ @end $6D6984 }

{ @routine $6D6A5C TXAlphaFadeAroundEffect_FriendlyName }
class function TXAlphaFadeAroundEffect.FriendlyName: AnsiString;
begin
  Result := 'AlphaFadeAroundEffect';
end;
{ @end $6D6A5C }

{ @routine $6D6A90 TXAlphaFadeAroundEffect_FriendlyDescription }
class function TXAlphaFadeAroundEffect.FriendlyDescription: AnsiString;
begin
  Result := 'Alpha Fade Around Effect';
end;
{ @end $6D6A90 }

{ @routine $6D6AC8 TXAlphaFadeAroundEffect_UniqueItem }
class function TXAlphaFadeAroundEffect.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $6D6AC8 }

{ @routine $6D6ACC TXAlphaFadeAroundEffect_SetBoolProperty }
procedure TXAlphaFadeAroundEffect.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'Enable') then
    FEnable := Value
  else if SameText(Key, 'FadeChildren') then
    FFadeChildren := Value
  else if SameText(Key, 'FilterVisible') then
    FFilterVisible := Value
  else if SameText(Key, 'DistXZ') then
    FDistXZ := Value
  else if SameText(Key, 'DistXYZ') then
    SetDistXYZ(Value)
  else if SameText(Key, 'DistBoundingObj') then
    FDistBoundingObj := Value
  else if SameText(Key, 'DistBoundingOwn') then
    FDistBoundingOwn := Value;
end;
{ @end $6D6ACC }

{ @routine $6D6C04 TXAlphaFadeAroundEffect_SetIntProperty }
procedure TXAlphaFadeAroundEffect.SetIntProperty(const Key: AnsiString; Value: Integer);
begin
  if SameText(Key, 'FilterRaceTagAdd') and (FFilterRaceTag.IndexOf(Value) = -1) then
    FFilterRaceTag.Add(Value)
  else if SameText(Key, 'FilterRaceTagRemove') then
    FFilterRaceTag.Remove(Value)
  else if SameText(Key, 'FilterRaceTagDelete') and ((Value >= 0) and (Value < FFilterRaceTag.Count)) then
    FFilterRaceTag.Delete(Value)
  else if SameText(Key, 'FilterPlrNameDelete') and ((Value >= 0) and (Value < FFilterPlrName.Count)) then
    FFilterPlrName.Delete(Value)
  else if SameText(Key, 'FilterBasNameDelete') and ((Value >= 0) and (Value < FFilterBasName.Count)) then
    FFilterBasName.Delete(Value);
end;
{ @end $6D6C04 }

{ @routine $6D6D64 TXAlphaFadeAroundEffect_SetFloatProperty }
procedure TXAlphaFadeAroundEffect.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'LerpTime') then
    FLerpTime := Value
  else if SameText(Key, 'StartAlpha') then
    FStartAlpha := Value
  else if SameText(Key, 'MinAlpha') then
    FMinAlpha := Value
  else if SameText(Key, 'MaxAlpha') then
    FMaxAlpha := Value
  else if SameText(Key, 'MinDist') then
    FMinDist := Value
  else if SameText(Key, 'MaxDist') then
    FMaxDist := Value
  else if SameText(Key, 'Radius') then
    FRadius := Value
  else if SameText(Key, 'ScaleBoundingObj') then
    FScaleBoundingObj := Value
  else if SameText(Key, 'ScaleBoundingOwn') then
    FScaleBoundingOwn := Value
  else if SameText(Key, 'FilterBoundMin') then
    FFilterBoundMin := Value
  else if SameText(Key, 'FilterBoundMax') then
    FFilterBoundMax := Value;
end;
{ @end $6D6D64 }

{ @routine $6D6F70 TXAlphaFadeAroundEffect_SetStringProperty }
procedure TXAlphaFadeAroundEffect.SetStringProperty(const Key: AnsiString; Value: AnsiString);
var Index: Integer;
begin
  if SameText(Key, 'KeyEff') then
    FKeyEff := Value
  else if SameText(Key, 'ConditRaceTag') then
    FConditRaceTag := TXConditionFilter(GetEnumByName(cTXConditionFilter, Value, Ord(FConditRaceTag)))
  else if SameText(Key, 'FilterPlrNameAdd') and (FFilterPlrName.IndexOf(Value) = -1) then
    FFilterPlrName.Add(Value)
  else if SameText(Key, 'FilterPlrNameRemove') then
    begin
      Index := FFilterPlrName.IndexOf(Value);
      if (Index >= 0) and (Index < FFilterPlrName.Count) then FFilterPlrName.Delete(Index);
    end
  else if SameText(Key, 'ConditPlrName') then
    FConditPlrName := TXConditionFilter(GetEnumByName(cTXConditionFilter, Value, Ord(FConditPlrName)))
  else if SameText(Key, 'FilterBasNameAdd') and (FFilterBasName.IndexOf(Value) = -1) then
    FFilterBasName.Add(Value)
  else if SameText(Key, 'FilterBasNameRemove') then
    begin
      Index := FFilterBasName.IndexOf(Value);
      if (Index >= 0) and (Index < FFilterBasName.Count) then FFilterBasName.Delete(Index);
    end
  else if SameText(Key, 'ConditBasName') then
    FConditBasName := TXConditionFilter(GetEnumByName(cTXConditionFilter, Value, Ord(FConditBasName)));
end;
{ @end $6D6F70 }

{ @routine $6D7200 TXAlphaFadeAroundEffect_GetBoolProperty }
function TXAlphaFadeAroundEffect.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'Enable') then
    Result := FEnable
  else if SameText(Key, 'FadeChildren') then
    Result := FFadeChildren
  else if SameText(Key, 'FilterVisible') then
    Result := FFilterVisible
  else if SameText(Key, 'DistXZ') then
    Result := FDistXZ
  else if SameText(Key, 'DistXYZ') then
    Result := GetDistXYZ
  else if SameText(Key, 'DistBoundingObj') then
    Result := FDistBoundingObj
  else if SameText(Key, 'DistBoundingOwn') then
    Result := FDistBoundingOwn
  else Result := False;
end;
{ @end $6D7200 }

{ @routine $6D7334 TXAlphaFadeAroundEffect_GetIntProperty }
function TXAlphaFadeAroundEffect.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'ClearObjects') then
    ClearObjects
  else if SameText(Key, 'GetCount') then
    Result := GetCount
  else Result := 0;
end;
{ @end $6D7334 }

{ @routine $6D73A4 TXAlphaFadeAroundEffect_GetFloatProperty }
function TXAlphaFadeAroundEffect.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'LerpTime') then
    Result := FLerpTime
  else if SameText(Key, 'StartAlpha') then
    Result := FStartAlpha
  else if SameText(Key, 'MinAlpha') then
    Result := FMinAlpha
  else if SameText(Key, 'MaxAlpha') then
    Result := FMaxAlpha
  else if SameText(Key, 'MinDist') then
    Result := FMinDist
  else if SameText(Key, 'MaxDist') then
    Result := FMaxDist
  else if SameText(Key, 'Radius') then
    Result := FRadius
  else if SameText(Key, 'ScaleBoundingObj') then
    Result := FScaleBoundingObj
  else if SameText(Key, 'ScaleBoundingOwn') then
    Result := FScaleBoundingOwn
  else if SameText(Key, 'FilterBoundMin') then
    Result := FFilterBoundMin
  else if SameText(Key, 'FilterBoundMax') then
    Result := FFilterBoundMax
  else Result := 0;
end;
{ @end $6D73A4 }

{ @routine $6D75B8 TXAlphaFadeAroundEffect_GetStringProperty }
function TXAlphaFadeAroundEffect.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'KeyEff') then
    Result := FKeyEff
  else if SameText(Key, 'ConditRaceTag') then
    Result := cTXConditionFilter[FConditRaceTag]
  else if SameText(Key, 'ConditPlrName') then
    Result := cTXConditionFilter[FConditPlrName]
  else if SameText(Key, 'ConditBasName') then
    Result := cTXConditionFilter[FConditBasName]
  else Result := '';
end;
{ @end $6D75B8 }

{ @routine $6D76B0 TXAlphaFadeAroundEffect_LoadFromStruct }
function TXAlphaFadeAroundEffect.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FKeyEff := Node.ReadAsString('KeyEff', FKeyEff);
    FEnable := Node.ReadAsBoolean('Enable', FEnable);
    FDistXZ := Node.ReadAsBoolean('DistXZ', FDistXZ);
    FDistBoundingObj := Node.ReadAsBoolean('DistBoundingObj', FDistBoundingObj);
    FScaleBoundingObj := Node.ReadAsSingle('ScaleBoundingObj', FScaleBoundingObj);
    FDistBoundingOwn := Node.ReadAsBoolean('DistBoundingOwn', FDistBoundingOwn);
    FScaleBoundingOwn := Node.ReadAsSingle('ScaleBoundingOwn', FScaleBoundingOwn);
    FLerpTime := Node.ReadAsSingle('LerpTime', FLerpTime);
    FStartAlpha := Node.ReadAsSingle('StartAlpha', FStartAlpha);
    FMinAlpha := Node.ReadAsSingle('MinAlpha', FMinAlpha);
    FMaxAlpha := Node.ReadAsSingle('MaxAlpha', FMaxAlpha);
    FMinDist := Node.ReadAsSingle('MinDist', FMinDist);
    FMaxDist := Node.ReadAsSingle('MaxDist', FMaxDist);
    FRadius := Node.ReadAsSingle('Radius', FRadius);
    FFadeChildren := Node.ReadAsBoolean('FadeChildren', FFadeChildren);
    FFilterVisible := Node.ReadAsBoolean('FilterVisible', FFilterVisible);
    Node.ReadAsIntegerList('FilterRaceTag', FFilterRaceTag);
    FConditRaceTag := TXConditionFilter(GetEnumByName(cTXConditionFilter, Node.ReadAsString('ConditRaceTag', ''), Ord(FConditRaceTag)));
    Node.ReadAsStrings('FilterPlrName', FFilterPlrName, False);
    FConditPlrName := TXConditionFilter(GetEnumByName(cTXConditionFilter, Node.ReadAsString('ConditPlrName', ''), Ord(FConditPlrName)));
    Node.ReadAsStrings('FilterBasName', FFilterBasName, False);
    FConditBasName := TXConditionFilter(GetEnumByName(cTXConditionFilter, Node.ReadAsString('ConditBasName', ''), Ord(FConditBasName)));
    FFilterBoundMin := Node.ReadAsSingle('FilterBoundMin', FFilterBoundMin);
    FFilterBoundMax := Node.ReadAsSingle('FilterBoundMax', FFilterBoundMax);
    Result := True;
  end
  else Result := False;
end;
{ @end $6D76B0 }

{ @routine $6D7B50 TXAlphaFadeAroundEffect_SaveToStruct }
function TXAlphaFadeAroundEffect.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsString('KeyEff', FKeyEff);
    Node.WriteAsBoolean('Enable', FEnable);
    Node.WriteAsBoolean('DistXZ', FDistXZ);
    Node.WriteAsBoolean('DistBoundingObj', FDistBoundingObj);
    Node.WriteAsSingle('ScaleBoundingObj', FScaleBoundingObj);
    Node.WriteAsBoolean('DistBoundingOwn', FDistBoundingOwn);
    Node.WriteAsSingle('ScaleBoundingOwn', FScaleBoundingOwn);
    Node.WriteAsSingle('LerpTime', FLerpTime);
    Node.WriteAsSingle('StartAlpha', FStartAlpha);
    Node.WriteAsSingle('MinAlpha', FMinAlpha);
    Node.WriteAsSingle('MaxAlpha', FMaxAlpha);
    Node.WriteAsSingle('MinDist', FMinDist);
    Node.WriteAsSingle('MaxDist', FMaxDist);
    Node.WriteAsSingle('Radius', FRadius);
    Node.WriteAsBoolean('FadeChildren', FFadeChildren);
    Node.WriteAsBoolean('FilterVisible', FFilterVisible);
    Node.WriteAsIntegerList('FilterRaceTag', FFilterRaceTag);
    Node.WriteAsString('ConditRaceTag', cTXConditionFilter[FConditRaceTag]);
    Node.WriteAsStrings('FilterPlrName', FFilterPlrName, False);
    Node.WriteAsString('ConditPlrName', cTXConditionFilter[FConditPlrName]);
    Node.WriteAsStrings('FilterBasName', FFilterBasName, False);
    Node.WriteAsString('ConditBasName', cTXConditionFilter[FConditBasName]);
    Node.WriteAsSingle('FilterBoundMin', FFilterBoundMin);
    Node.WriteAsSingle('FilterBoundMax', FFilterBoundMax);
    Result := True;
  end
  else Result := False;
end;
{ @end $6D7B50 }

{ @routine $6D7F94 TXAlphaFadeAroundEffect_PreRender }
procedure TXAlphaFadeAroundEffect.PreRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  if (OwnerBaseSceneObject <> nil) and FEnable then AroundObjects;
end;
{ @end $6D7F94 }

{ @routine $6D7FB4 TXAlphaFadeAroundEffect_BeforeDestroy }
procedure TXAlphaFadeAroundEffect.BeforeDestroy;
begin
  ClearObjects;
end;
{ @end $6D7FB4 }

{ @routine $6D7FBC TXHighlightEffect_GetMaterialName }
function TXHighlightEffect.GetMaterialName: AnsiString;
begin
  if (FMaterialIndex >= 0) and (FMaterialIndex < FHighlightRender.FMaterialLibrary.Materials.Count) then
  begin
    if FHighlightRender.FMaterialLibrary.Materials.GetItems(FMaterialIndex).Material.LibMaterial = nil then
      Result := FHighlightRender.FMaterialLibrary.Materials.GetItems(FMaterialIndex).Name
    else Result := FHighlightRender.FMaterialLibrary.Materials.GetItems(FMaterialIndex).Material.LibMaterial.Material.LibMaterialName;
  end
  else Result := '';
end;
{ @end $6D7FBC }

{ @routine $6D8050 TXHighlightEffect_SetMaterialName }
procedure TXHighlightEffect.SetMaterialName(const Value: AnsiString);
begin
  FMaterialIndex := FHighlightRender.FMaterialLibrary.Materials.GetIndexMaterialByName(Value);
end;
{ @end $6D8050 }

{ @routine $6D8070 TXHighlightEffect_WriteToFiler }
procedure TXHighlightEffect.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteInteger(FMaterialIndex);
  Writer.WriteBoolean(FVisible);
end;
{ @end $6D8070 }

{ @routine $6D80A0 TXHighlightEffect_ReadFromFiler }
procedure TXHighlightEffect.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FMaterialIndex := Reader.ReadInteger;
  FVisible := Reader.ReadBoolean;
  if (FHighlightRender = nil) and (gProject <> nil) then FHighlightRender := gProject.RenderTree.FHighlightRender;
end;
{ @end $6D80A0 }

{ @routine $6D80F4 TXHighlightEffect_Create }
constructor TXHighlightEffect.Create(AOwner: TOSWCollection);
begin
  FVisible := True;
  FMaterialIndex := -1;
  FHighlightRender := nil;
  inherited Create(AOwner);
end;
{ @end $6D80F4 }

{ @routine $6D813C TXHighlightEffect_Assign }
procedure TXHighlightEffect.Assign(Source: TPersistent);
begin
  if Source is TXHighlightEffect then
  begin
    FVisible := TXHighlightEffect(Source).FVisible;
    FMaterialIndex := TXHighlightEffect(Source).FMaterialIndex;
    FHighlightRender := TXHighlightEffect(Source).FHighlightRender;
  end;
  inherited Assign(Source);
end;
{ @end $6D813C }

{ @routine $6D8174 TXHighlightEffect_FriendlyName }
class function TXHighlightEffect.FriendlyName: AnsiString;
begin
  Result := 'HighlightEffect';
end;
{ @end $6D8174 }

{ @routine $6D81A0 TXHighlightEffect_FriendlyDescription }
class function TXHighlightEffect.FriendlyDescription: AnsiString;
begin
  Result := 'Highlight Effect';
end;
{ @end $6D81A0 }

{ @routine $6D81D0 TXHighlightEffect_UniqueItem }
class function TXHighlightEffect.UniqueItem: Boolean;
begin
  Result := False;
end;
{ @end $6D81D0 }

{ @routine $6D81D4 TXHighlightEffect_SetBoolProperty }
procedure TXHighlightEffect.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'Visible') then
    FVisible := Value;
end;
{ @end $6D81D4 }

{ @routine $6D8204 TXHighlightEffect_SetIntProperty }
procedure TXHighlightEffect.SetIntProperty(const Key: AnsiString; Value: Integer);
begin
  if SameText(Key, 'MaterialIndex') then
    FMaterialIndex := Value
  else if SameText(Key, 'HighlightRender') then
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    FHighlightRender := TXHighlightRender(ScriptHandleToObj(Value, TXHighlightRender));
    {$ELSE}
    FHighlightRender := TXHighlightRender(PtrInt(Value));
    {$ENDIF}{$ENDIF}
end;
{ @end $6D8204 }

{ @routine $6D826C TXHighlightEffect_SetStringProperty }
procedure TXHighlightEffect.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'MaterialName') then
    SetMaterialName(Value);
end;
{ @end $6D826C }

{ @routine $6D82E4 TXHighlightEffect_GetBoolProperty }
function TXHighlightEffect.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'Visible') then
    Result := FVisible
  else Result := False;
end;
{ @end $6D82E4 }

{ @routine $6D8318 TXHighlightEffect_GetIntProperty }
function TXHighlightEffect.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'MaterialIndex') then
    Result := FMaterialIndex
  else if SameText(Key, 'HighlightRender') then
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Result := ScriptObjToHandle(FHighlightRender)
    {$ELSE}
    Result := Integer(FHighlightRender)
    {$ENDIF}{$ENDIF}
  else Result := 0;
end;
{ @end $6D8318 }

{ @routine $6D8380 TXHighlightEffect_GetStringProperty }
function TXHighlightEffect.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'MaterialName') then
    Result := GetMaterialName
  else Result := '';
end;
{ @end $6D8380 }

{ @routine $6D83C8 TXHighlightEffect_LoadFromStruct }
function TXHighlightEffect.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    SetName(Node.ReadAsString('Name', FName));
    SetMaterialName(Node.ReadAsString('MaterialName', GetMaterialName));
    FMaterialIndex := Node.ReadAsInteger('MaterialIndex', FMaterialIndex);
    FVisible := Node.ReadAsBoolean('Visible', FVisible);
    Result := True;
  end
  else Result := False;
end;
{ @end $6D83C8 }

{ @routine $6D84D4 TXHighlightEffect_SaveToStruct }
function TXHighlightEffect.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsString('MaterialName', GetMaterialName);
    Node.WriteAsBoolean('Visible', FVisible);
    Result := True;
  end
  else Result := False;
end;
{ @end $6D84D4 }

{ @routine $6D85EC TXHighlightEffect_PostRender }
procedure TXHighlightEffect.PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  if not RCI.IgnoreMaterials and (RCI.DrawState <> dsPrinting) and FVisible and (FHighlightRender <> nil) then
    FHighlightRender.AddMaterialInd(OwnerBaseSceneObject, FMaterialIndex);
end;
{ @end $6D85EC }

// @unit-initialization $6D86B8
// @unit-finalization $6D8620
initialization
  RegisterOSWCollectionItemClass(TXAlphaFadeAnimationEffect);
  RegisterOSWCollectionItemClass(TXZBufferEffect);
  RegisterOSWCollectionItemClass(TXLifeColorEffect);
  RegisterOSWCollectionItemClass(TXSecMaterialEffect);
  RegisterOSWCollectionItemClass(TXRenderDeferredEffect);
  RegisterOSWCollectionItemClass(TXTLFAnimationEffect);
  RegisterOSWCollectionItemClass(TXAlphaFadeAroundEffect);
  RegisterOSWCollectionItemClass(TXHighlightEffect);
finalization
  UnregisterOSWCollectionItemClass(TXAlphaFadeAnimationEffect);
  UnregisterOSWCollectionItemClass(TXZBufferEffect);
  UnregisterOSWCollectionItemClass(TXLifeColorEffect);
  UnregisterOSWCollectionItemClass(TXSecMaterialEffect);
  UnregisterOSWCollectionItemClass(TXRenderDeferredEffect);
  UnregisterOSWCollectionItemClass(TXTLFAnimationEffect);
  UnregisterOSWCollectionItemClass(TXAlphaFadeAroundEffect);
  UnregisterOSWCollectionItemClass(TXHighlightEffect);
end.

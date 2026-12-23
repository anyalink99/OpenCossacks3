unit XObjectEffect;
{$I oc3.inc}

{ Object effects of game objects: alpha fades, z-buffer, life colours, secondary material,
  deferred rendering, TLF animation, alpha fade around and highlight. }

interface

uses
  SysUtils, Classes, OSWVectorTypes, OSWGeometry, OSWPersistentClasses, OSWVectorLists, OSWMisc,
  OSWCollection, OSWScene, OSWTexture, OSWState, OSWOpenGL, OSWXOpenGL, OSWSerializer, OSWUtils,
  OSWVectorFileObjects, XGameObject, XLODProxyActor, XLODActor, XBaseActor, XMeshObjectsLibrary,
  XProject, XSpacePartition, XShadowMap, XLightShader, XDateTimeManager, XRace, XRenderer, XHighlight;

type
  { VMT 0x6C8650, instance size 0xB0. Fields recovered from the class's filer/XML/property routines. }
  TXAlphaFadeAnimationEffect = class(TOSWObjectPrePostEffect)
  public
    FOnInStartReachedState: AnsiString;          { 10 }
    FOnInEndReachedState: AnsiString;            { 14 }
    FOnOutStartReachedState: AnsiString;         { 18 }
    FOnOutEndReachedState: AnsiString;           { 1C }
    FOnInEndReachedDisable: Boolean;             { 20 }
    FOnInEndReachedFreeEffect: Boolean;          { 21 }
    FOnInEndReachedFreeOwner: Boolean;           { 22 }
    FOnOutEndReachedDisable: Boolean;            { 23 }
    FOnOutEndReachedFreeEffect: Boolean;         { 24 }
    FOnOutEndReachedFreeOwner: Boolean;          { 25 }
    FOnInEndReachedInvisible: Boolean;           { 26 }
    FOnOutEndReachedInvisible: Boolean;          { 27 }
    FInEnabled: Boolean;                         { 28 }
    FOutEnabled: Boolean;                        { 29 }
    FInStartTime: Single;                        { 2C }
    FInEndTime: Single;                          { 30 }
    FInStartAlpha: Single;                       { 34 }
    FInEndAlpha: Single;                         { 38 }
    FOutStartTime: Single;                       { 3C }
    FOutEndTime: Single;                         { 40 }
    FOutStartAlpha: Single;                      { 44 }
    FOutEndAlpha: Single;                        { 48 }
    FIgnoreFrameBlend: Boolean;                  { 4C }
    FAnimNameOnly: AnsiString;                   { 50 }
    FAnimIndOnly: Integer;                       { 54 }
    FAnimStartFrame: Integer;                    { 58 }
    FAnimEndFrame: Integer;                      { 5C }
    FUseZWrite: Boolean;                         { 60 }
    FUseBlend: Boolean;                          { 61 }
    FUseAlpha: Boolean;                          { 62 }
    FUseColor: Boolean;                          { 63 }
    FUseCull: Boolean;                           { 64 }
    FUseOwnerAlpha: Boolean;                     { 65 }
    FColor: TVector;                             { 68 }
    FSavedZWrite: ByteBool;                      { 78 }
    FSavedBlend: Boolean;                        { 79 }
    FSavedCull: Boolean;                         { 7A }
    FSavedAlphaTest: Boolean;                    { 7B }
    FSavedBlendSrc: TBlendFunction;              { 7C }
    FSavedBlendDst: TBlendFunction;              { 7D }
    FSavedAlphaFunc: TComparisonFunction;        { 7E }
    FSavedAlphaRef: Single;                      { 80 }
    FSavedColorMaterial: Boolean;                { 84 }
    FSavedColorMode: LongWord;                   { 88 }
    FSavedColorFace: LongWord;                   { 8C }
    FSavedColor: TVector;                        { 90 }
    FSavedFrontAlpha: Single;                    { A0 }
    FSavedBackAlpha: Single;                     { A4 }
    FDepthApplied: Boolean;                      { A8 }
    FCullApplied: Boolean;                       { A9 }
    FBlendApplied: Boolean;                      { AA }
    FAlphaApplied: Boolean;                      { AB }
    FColorApplied: Boolean;                      { AC }
    constructor Create(AOwner: TOSWCollection); override;                        { 0x6C949C }
    destructor Destroy; override;                                                { 0x6C9618 }
    procedure Assign(Source: TPersistent); override;                             { 0x6C98DC }
    procedure WriteToFiler(Writer: TWriter); override;                           { 0x6C9128 }
    procedure ReadFromFiler(Reader: TReader); override;                          { 0x6C92A0 }
    class function FriendlyName: AnsiString; override;                           { 0x6C9A78 }
    class function FriendlyDescription: AnsiString; override;                    { 0x6C9AB0 }
    class function UniqueItem: Boolean; override;                                { 0x6C9AFC }
    procedure Sub_004CC5F8(const ProgressTime: TProgressTimes); override;        { 0x6C9724 DoProgress }
    procedure Sub_004CC784(const AName: AnsiString; Value: Boolean); override;   { 0x6C9B00 }
    procedure Sub_004CC790(const AName: AnsiString; Value: Integer); override;   { 0x6C9EE0 }
    procedure Sub_004CC788(const AName: AnsiString; Value: Single); override;    { 0x6C9F70 }
    procedure Sub_004CC794(const AName: AnsiString; const Value: AnsiString); override; { 0x6CA0F0 }
    procedure Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single); override; { 0x6CA258 }
    function Sub_004CC728(const AName: AnsiString): Boolean; override;           { 0x6CA29C }
    function Sub_004CC738(const AName: AnsiString): Integer; override;           { 0x6CA66C }
    function Sub_004CC72C(const AName: AnsiString): Single; override;            { 0x6CA6FC }
    function Sub_004CC73C(const AName: AnsiString): AnsiString; override;        { 0x6CA87C }
    procedure Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single); override; { 0x6CA9B0 }
    function Sub_004CC5FC(Node: TOSWParserStruct): Boolean; override;            { 0x6CAA00 LoadFromStruct }
    function Sub_004CC670(Node: TOSWParserStruct): Boolean; override;            { 0x6CB138 SaveToStruct }
    procedure Sub_004CC724; override;                                            { 0x6CBFA0 BeforeDestroy }
    function Sub_004CCB48: Boolean; override;                                    { 0x6CBBD4 IsDrawArrays }
    procedure Sub_004CCB50(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x6CBCC0 PreRender }
    procedure Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x6CBCDC PostRender }
    procedure Sub_004CCB5C(var rci: TRenderContextInfo); override;               { 0x6CBCF8 PostRenderDrawArrays }
    procedure Sub_004CCB60(var rci: TRenderContextInfo); override;               { 0x6CBF90 DoApplyDrawArrays }
    procedure Sub_004CCB64(var rci: TRenderContextInfo); override;               { 0x6CBF98 DoUnApplyDrawArrays }
    procedure Sub_006C910C(Value: Boolean);                                      { SetUseOwnerAlpha }
    function Sub_006C9644: Boolean;                                              { IsNeedFade }
    procedure Sub_006CB770(var rci: TRenderContextInfo);                         { DoApplyDepth }
    procedure Sub_006CB7B0(var rci: TRenderContextInfo);                         { DoApplyCull }
    procedure Sub_006CB7F0(var rci: TRenderContextInfo);                         { DoApplyBlend }
    procedure Sub_006CB898(var rci: TRenderContextInfo);                         { DoApplyAlpha }
    procedure Sub_006CB94C(var rci: TRenderContextInfo);                         { DoApplyColor }
    procedure Sub_006CBA2C(var rci: TRenderContextInfo);                         { DoApply }
    procedure Sub_006CBA6C(var rci: TRenderContextInfo);                         { DoUnApplyDepth }
    procedure Sub_006CBA98(var rci: TRenderContextInfo);                         { DoUnApplyCull }
    procedure Sub_006CBABC(var rci: TRenderContextInfo);                         { DoUnApplyBlend }
    procedure Sub_006CBB10(var rci: TRenderContextInfo);                         { DoUnApplyAlpha }
    procedure Sub_006CBB50(var rci: TRenderContextInfo);                         { DoUnApplyColor }
    procedure Sub_006CBB9C(var rci: TRenderContextInfo);                         { DoUnApply }
    function Sub_006CBBD8: Single;                                               { GetAlphaFade }
  end;

  { VMT 0x6C87CC, instance size 0x18 }
  TXZBufferEffect = class(TOSWObjectPrePostEffect)
  public
    FZWrite: Boolean;                            { 10 }
    FSavedZWrite: ByteBool;                      { 11 }
    FZTest: Boolean;                             { 12 }
    FSavedZTest: ByteBool;                       { 13 }
    FColorBuffer: Boolean;                       { 14 }
    FNoColorBuffer: Boolean;                     { 15 }
    constructor Create(AOwner: TOSWCollection); override;                        { 0x6CC03C }
    procedure Assign(Source: TPersistent); override;                             { 0x6CC084 }
    procedure WriteToFiler(Writer: TWriter); override;                           { 0x6CBFB4 }
    procedure ReadFromFiler(Reader: TReader); override;                          { 0x6CBFF8 }
    class function FriendlyName: AnsiString; override;                           { 0x6CC0C4 }
    class function FriendlyDescription: AnsiString; override;                    { 0x6CC0F0 }
    class function UniqueItem: Boolean; override;                                { 0x6CC124 }
    procedure Sub_004CC784(const AName: AnsiString; Value: Boolean); override;   { 0x6CC128 }
    function Sub_004CC728(const AName: AnsiString): Boolean; override;           { 0x6CC22C }
    function Sub_004CC5FC(Node: TOSWParserStruct): Boolean; override;            { 0x6CC32C }
    function Sub_004CC670(Node: TOSWParserStruct): Boolean; override;            { 0x6CC4A8 }
    procedure Sub_004CCB50(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x6CC608 }
    procedure Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x6CC688 }
  end;

  { VMT 0x6C88FC, instance size 0x80 (one key of a TXLifeColorEffect) }
  TXLifeColor = class(TObject)
  public
    FAmbient: TVector;                           { 04 }
    FDiffuse: TVector;                           { 14 }
    FEmission: TVector;                          { 24 }
    FSpecular: TVector;                          { 34 }
    FAlphaChannel: Single;                       { 44 }
    FShininess: Integer;                         { 48 }
    FTexOffset: TAffineVector;                   { 4C }
    FTexScale: TAffineVector;                    { 58 }
    FColor: TVector;                             { 64 }
    FTime: Single;                               { 74 }
    FPower: Single;                              { 78 }
    FSleep: Single;                              { 7C }
    constructor Create;                                                          { 0x6CCC24 }
    procedure Sub_006CC6E0(Writer: TWriter);                                     { WriteToFiler }
    procedure Sub_006CC784(Reader: TReader);                                     { ReadFromFiler }
    procedure Sub_006CC82C(Node: TOSWParserStruct);                              { LoadFromStruct }
    procedure Sub_006CCA7C(Node: TOSWParserStruct);                              { SaveToStruct }
    procedure Sub_006CCCF8(Source: TXLifeColor);                                 { Assign }
  end;

  { VMT 0x6C897C, instance size 0x144 }
  TXLifeColorEffect = class(TOSWObjectPrePostEffect)
  public
    FDeltaTime: Single;                          { 10 }
    FDeltaSleep: Single;                         { 14 }
    FLifeColors: TPersistentObjectList;          { 18 TXLifeColor }
    FUseFlags: Word;                             { 1C Use* bits (see the accessors) }
    FFaceFlags: Byte;                            { 1E bit 0 UseFrontFace, bit 1 UseBackFace }
    FShaderID: Integer;                          { 20 }
    FBlendingMode: TBlendingMode;                { 24 }
    FFaceCulling: TFaceCulling;                  { 25 }
    FCurrIndex: Integer;                         { 28 }
    FEnable: Boolean;                            { 2C }
    FLoop: Boolean;                              { 2D }
    FLoopBackward: Boolean;                      { 2E }
    FBounceBackward: Boolean;                    { 2F }
    FZWrite: Boolean;                            { 30 }
    FZTest: Boolean;                             { 31 }
    FTexScrollOffset: TAffineVector;             { 34 }
    FTexScrollCurrent: TAffineVector;            { 40 }
    FTexScrollTime: Single;                      { 4C }
    FTexScrollDelta: Single;                     { 50 }
    FOnStartReachedState: AnsiString;            { 54 }
    FOnEndReachedState: AnsiString;              { 58 }
    FOnEndReachedDisable: Boolean;               { 5C }
    FOnEndReachedFreeEffect: Boolean;            { 5D }
    FOnEndReachedFreeOwner: Boolean;             { 5E }
    FOnEndReachedInvisible: Boolean;             { 5F }
    FOnChangeReachedState: AnsiString;           { 60 }
    FReachObject: TXGameObject;                  { 64 }
    FSavedZWrite: ByteBool;                      { 68 }
    FSavedZTest: ByteBool;                       { 69 }
    FSavedColorMaterial: Boolean;                { 6A }
    FSavedFog: Boolean;                          { 6B }
    FSavedBlend: Boolean;                        { 6C }
    FSavedCull: Boolean;                         { 6D }
    FSavedAlphaTest: Boolean;                    { 6E }
    FSavedBlendSrc: TBlendFunction;              { 6F }
    FSavedBlendDst: TBlendFunction;              { 70 }
    FSavedAlphaFunc: TComparisonFunction;        { 71 }
    FSavedAlphaRef: Single;                      { 74 }
    FSavedColorAlphaFunc: TComparisonFunction;   { 78 }
    FSavedDiffuseAlphaFunc: TComparisonFunction; { 79 }
    FSavedChannelAlphaFunc: TComparisonFunction; { 7A }
    FSavedColorMode: LongWord;                   { 7C }
    FSavedColorFace: LongWord;                   { 80 }
    FSavedColor: TVector;                        { 84 }
    FSavedColorAlphaRef: Single;                 { 94 }
    FSavedDiffuseAlphaRef: Single;               { 98 }
    FSavedChannelAlphaRef: Single;               { 9C }
    FApplied: Boolean;                           { A0 }
    FSavedFrontEmission: TVector;                { A4 }
    FSavedFrontAmbient: TVector;                 { B4 }
    FSavedFrontDiffuse: TVector;                 { C4 }
    FSavedFrontSpecular: TVector;                { D4 }
    FSavedBackEmission: TVector;                 { E4 }
    FSavedBackAmbient: TVector;                  { F4 }
    FSavedBackDiffuse: TVector;                  { 104 }
    FSavedBackSpecular: TVector;                 { 114 }
    FSavedFrontShininess: Integer;               { 124 }
    FSavedBackShininess: Integer;                { 128 }
    FSavedShader: TXCustomShader;                { 12C }
    FSavedShaderTarget: TXShaderTarget;          { 130 }
    FSavedShaderID: Integer;                     { 134 }
    FCallbacks: array of TNotifyEvent;           { 138 }
    F13C: TOSWBaseSceneObject;                   { 13C owner of the TXAlphaFadeAroundEffect that drives it }
    FUseOwnerAlpha: Boolean;                     { 140 }
    constructor Create(AOwner: TOSWCollection); override;                        { 0x6CDDAC }
    destructor Destroy; override;                                                { 0x6CDF74 }
    procedure Assign(Source: TPersistent); override;                             { 0x6CE164 }
    procedure WriteToFiler(Writer: TWriter); override;                           { 0x6CCD98 }
    procedure ReadFromFiler(Reader: TReader); override;                          { 0x6CD054 }
    class function FriendlyName: AnsiString; override;                           { 0x6CE3A0 }
    class function FriendlyDescription: AnsiString; override;                    { 0x6CE3CC }
    class function UniqueItem: Boolean; override;                                { 0x6CE3F4 }
    procedure Sub_004CC5F8(const ProgressTime: TProgressTimes); override;        { 0x6CDFC0 DoProgress }
    procedure Sub_004CC784(const AName: AnsiString; Value: Boolean); override;   { 0x6CE3F8 }
    procedure Sub_004CC790(const AName: AnsiString; Value: Integer); override;   { 0x6CE9D8 }
    procedure Sub_004CC788(const AName: AnsiString; Value: Single); override;    { 0x6CEB84 }
    procedure Sub_004CC794(const AName: AnsiString; const Value: AnsiString); override; { 0x6CF0FC }
    procedure Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single); override; { 0x6CED64 }
    procedure Sub_004CC7C4(const AName: AnsiString; X, Y, Z: Single); override;  { 0x6CEF9C }
    function Sub_004CC728(const AName: AnsiString): Boolean; override;           { 0x6CF2C8 }
    function Sub_004CC738(const AName: AnsiString): Integer; override;           { 0x6CF87C }
    function Sub_004CC72C(const AName: AnsiString): Single; override;            { 0x6CFA58 }
    function Sub_004CC73C(const AName: AnsiString): AnsiString; override;        { 0x6D0084 }
    procedure Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single); override; { 0x6CFC40 }
    procedure Sub_004CC768(const AName: AnsiString; var X, Y, Z: Single); override; { 0x6CFEFC }
    function Sub_004CC5FC(Node: TOSWParserStruct): Boolean; override;            { 0x6D024C }
    function Sub_004CC670(Node: TOSWParserStruct): Boolean; override;            { 0x6D0DC4 }
    procedure Sub_004CC724; override;                                            { 0x6D2ACC BeforeDestroy }
    procedure Sub_004CCB50(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x6D2ABC }
    procedure Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x6D2AC4 }
    procedure Sub_006CCD78(Value: Boolean);                                      { SetUseOwnerAlpha }
    function Sub_006CD348: Boolean; procedure Sub_006CD350(Value: Boolean);      { UseAmbient }
    function Sub_006CD368: Boolean; procedure Sub_006CD370(Value: Boolean);      { UseDiffuse }
    function Sub_006CD388: Boolean; procedure Sub_006CD390(Value: Boolean);      { UseEmission }
    function Sub_006CD3A8: Boolean; procedure Sub_006CD3B0(Value: Boolean);      { UseSpecular }
    function Sub_006CD3C8: Boolean; procedure Sub_006CD3D0(Value: Boolean);      { UseAlphaChannel }
    function Sub_006CD3E8: Boolean; procedure Sub_006CD3F0(Value: Boolean);      { UseShininess }
    function Sub_006CD408: Boolean; procedure Sub_006CD410(Value: Boolean);      { UseTexOffset }
    function Sub_006CD428: Boolean; procedure Sub_006CD430(Value: Boolean);      { UseTexScale }
    function Sub_006CD448: Boolean; procedure Sub_006CD450(Value: Boolean);      { UseShaderID }
    function Sub_006CD468: Boolean; procedure Sub_006CD470(Value: Boolean);      { UseBlendMode }
    function Sub_006CD488: Boolean; procedure Sub_006CD490(Value: Boolean);      { UseColor }
    function Sub_006CD4A8: Boolean; procedure Sub_006CD4B0(Value: Boolean);      { UseJustColorIfNoLight }
    function Sub_006CD4C8: Boolean; procedure Sub_006CD4D0(Value: Boolean);      { UseFrontFace }
    function Sub_006CD4E4: Boolean; procedure Sub_006CD4EC(Value: Boolean);      { UseBackFace }
    function Sub_006CD500: Boolean; procedure Sub_006CD508(Value: Boolean);      { UseIgnoreFog }
    function Sub_006CD520: Boolean; procedure Sub_006CD528(Value: Boolean);      { UseNoLighting }
    function Sub_006CD540: Boolean; procedure Sub_006CD548(Value: Boolean);      { UseCullFace }
    procedure Sub_006CD560;                                                      { DoNextIndex }
    function Sub_006CD6BC: Integer;                                              { GetNextIndex }
    function Sub_006CD708: TXLifeColor;                                          { GetCurrLifeColor }
    function Sub_006CD744: TXLifeColor;                                          { GetNextLifeColor }
    function Sub_006CD774: TVector;                                              { GetCurrColorVector }
    function Sub_006CD7B4: TVector;                                              { GetNextColorVector }
    function Sub_006CD7F4: TVector;                                              { GetCurrAmbientVector }
    function Sub_006CD834: TVector;                                              { GetNextAmbientVector }
    function Sub_006CD874: TVector;                                              { GetCurrDiffuseVector }
    function Sub_006CD8B4: TVector;                                              { GetNextDiffuseVector }
    function Sub_006CD8F4: TVector;                                              { GetCurrEmissionVector }
    function Sub_006CD934: TVector;                                              { GetNextEmissionVector }
    function Sub_006CD974: TVector;                                              { GetCurrSpecularVector }
    function Sub_006CD9B4: TVector;                                              { GetNextSpecularVector }
    function Sub_006CD9F4: Single;                                               { GetCurrAlphaChannel }
    function Sub_006CDA30: Single;                                               { GetNextAlphaChannel }
    function Sub_006CDA6C: Integer;                                              { GetCurrShininess }
    function Sub_006CDA98: Integer;                                              { GetNextShininess }
    function Sub_006CDAC4: TAffineVector;                                        { GetCurrTexOffsetVector }
    function Sub_006CDB24: TAffineVector;                                        { GetNextTexOffsetVector }
    function Sub_006CDB84: TAffineVector;                                        { GetCurrTexScaleVector }
    function Sub_006CDBE4: TAffineVector;                                        { GetNextTexScaleVector }
    procedure Sub_006CDC44(Callback: TNotifyEvent);                              { RegisterFreeCallback }
    procedure Sub_006CDC90(Callback: TNotifyEvent);                              { UnRegisterFreeCallback }
    procedure Sub_006CDD50;                                                      { FreeCallbacks }
    function Sub_006D17F0: TXLightShader;                                        { GetLightShader }
    procedure Sub_006D1854(var rci: TRenderContextInfo);                         { DoApply }
    procedure Sub_006D26B0(var rci: TRenderContextInfo);                         { DoUnApply }
    function Sub_006D2AF0(Index: Integer): TXLifeColor;                          { Get }
    function Sub_006D2B14: TXLifeColor;                                          { Add }
    procedure Sub_006D2B38(Index: Integer);                                      { Delete }
    procedure Sub_006D2B50;                                                      { Clear }
    function Sub_006D2B5C: Integer;                                              { Count }
    function Sub_006D2B64: Single;                                               { GetLerpAlphaChannel }
  end;

  { VMT 0x6C8ADC, instance size 0x14C }
  TXSecMaterialEffect = class(TOSWObjectPrePostEffect)
  public
    FMultitexture: Boolean;                      { 10 }
    FMapTexCoordMode: TMapTexCoordMode;          { 11 }
    FLibMaterialName: AnsiString;                { 14 }
    FLibMaterial: TOSWLibMaterial;               { 18 }
    FAmbient: TVector;                           { 1C }
    FDiffuse: TVector;                           { 2C }
    FEmission: TVector;                          { 3C }
    FSpecular: TVector;                          { 4C }
    FAlphaChannel: Single;                       { 5C }
    FShininess: Integer;                         { 60 }
    FColor: TVector;                             { 64 }
    FBlendingMode: TBlendingMode;                { 74 }
    FFaceCulling: TFaceCulling;                  { 75 }
    FUseAmbient: Boolean;                        { 76 }
    FUseDiffuse: Boolean;                        { 77 }
    FUseEmission: Boolean;                       { 78 }
    FUseSpecular: Boolean;                       { 79 }
    FUseAlphaChannel: Boolean;                   { 7A }
    FUseShininess: Boolean;                      { 7B }
    FUseBlendMode: Boolean;                      { 7C }
    FUseColor: Boolean;                          { 7D }
    FUseJustColorIfNoLight: Boolean;             { 7E }
    FUseFrontFace: Boolean;                      { 7F }
    FUseBackFace: Boolean;                       { 80 }
    FUseIgnoreFog: Boolean;                      { 81 }
    FUseNoLighting: Boolean;                     { 82 }
    FUseCullFace: Boolean;                       { 83 }
    FApplied: Boolean;                           { 84 }
    FSavedCull: Boolean;                         { 85 }
    FSavedBlend: Boolean;                        { 86 }
    FSavedAlphaTest: Boolean;                    { 87 }
    FSavedBlendSrc: TBlendFunction;              { 88 }
    FSavedBlendDst: TBlendFunction;              { 89 }
    FSavedAlphaFunc: TComparisonFunction;        { 8A }
    FSavedColorAlphaFunc: TComparisonFunction;   { 8B }
    FSavedDiffuseAlphaFunc: TComparisonFunction; { 8C }
    FSavedChannelAlphaFunc: TComparisonFunction; { 8D }
    FSavedAlphaRef: Single;                      { 90 }
    FSavedColorAlphaRef: Single;                 { 94 }
    FSavedDiffuseAlphaRef: Single;               { 98 }
    FSavedChannelAlphaRef: Single;               { 9C }
    FSavedFog: Boolean;                          { A0 }
    FSavedFrontEmission: TVector;                { A4 }
    FSavedFrontAmbient: TVector;                 { B4 }
    FSavedFrontDiffuse: TVector;                 { C4 }
    FSavedFrontSpecular: TVector;                { D4 }
    FSavedBackEmission: TVector;                 { E4 }
    FSavedBackAmbient: TVector;                  { F4 }
    FSavedBackDiffuse: TVector;                  { 104 }
    FSavedBackSpecular: TVector;                 { 114 }
    FSavedFrontShininess: Integer;               { 124 }
    FSavedBackShininess: Integer;                { 128 }
    FSavedColorMaterial: Boolean;                { 12C }
    FSavedColorMode: LongWord;                   { 130 }
    FSavedColorFace: LongWord;                   { 134 }
    FSavedColor: TVector;                        { 138 }
    FSavedDepthFunc: Integer;                    { 148 }
    constructor Create(AOwner: TOSWCollection); override;                        { 0x6D2EEC }
    procedure Assign(Source: TPersistent); override;                             { 0x6D30B8 }
    procedure WriteToFiler(Writer: TWriter); override;                           { 0x6D2C20 }
    procedure ReadFromFiler(Reader: TReader); override;                          { 0x6D2D6C }
    class function FriendlyName: AnsiString; override;                           { 0x6D32F4 }
    class function FriendlyDescription: AnsiString; override;                    { 0x6D3324 }
    class function UniqueItem: Boolean; override;                                { 0x6D335C }
    procedure Sub_004CC784(const AName: AnsiString; Value: Boolean); override;   { 0x6D3360 }
    procedure Sub_004CC790(const AName: AnsiString; Value: Integer); override;   { 0x6D3680 }
    procedure Sub_004CC788(const AName: AnsiString; Value: Single); override;    { 0x6D36B4 }
    procedure Sub_004CC794(const AName: AnsiString; const Value: AnsiString); override; { 0x6D3940 }
    procedure Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single); override; { 0x6D36F4 }
    procedure Sub_004CC7C4(const AName: AnsiString; X, Y, Z: Single); override;  { 0x6D381C }
    function Sub_004CC728(const AName: AnsiString): Boolean; override;           { 0x6D3A88 }
    function Sub_004CC738(const AName: AnsiString): Integer; override;           { 0x6D3DA0 }
    function Sub_004CC72C(const AName: AnsiString): Single; override;            { 0x6D3DD8 }
    function Sub_004CC73C(const AName: AnsiString): AnsiString; override;        { 0x6D40DC }
    procedure Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single); override; { 0x6D3E1C }
    procedure Sub_004CC768(const AName: AnsiString; var X, Y, Z: Single); override; { 0x6D3F94 }
    function Sub_004CC5FC(Node: TOSWParserStruct): Boolean; override;            { 0x6D41E0 }
    function Sub_004CC670(Node: TOSWParserStruct): Boolean; override;            { 0x6D47B0 }
    procedure Sub_004CCB50(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x6D5858 }
    procedure Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x6D5868 }
    function Sub_006D2B98: TOSWMaterialLibrary;                                  { the owner's material library }
    procedure Sub_006D2BE8(const Value: AnsiString);                             { SetLibMaterialName }
    procedure Sub_006D4C78(var rci: TRenderContextInfo);                         { DoApply }
    procedure Sub_006D549C(var rci: TRenderContextInfo);                         { DoUnApply }
    function Sub_006D5830: Boolean;                                              { library material replaces the main one }
    function Sub_006D5844: Boolean;                                              { library material as second texture }
  end;

  { VMT 0x6C8C28, instance size 0x10 }
  TXRenderDeferredEffect = class(TOSWObjectPrePostEffect)
  public
    constructor Create(AOwner: TOSWCollection); override;                        { 0x6D58B8 }
    class function FriendlyName: AnsiString; override;                           { 0x6D58FC }
    class function FriendlyDescription: AnsiString; override;                    { 0x6D5930 }
    class function UniqueItem: Boolean; override;                                { 0x6D5964 }
  end;

  { VMT 0x6C8D68, instance size 0x14 }
  TXTLFAnimationEffect = class(TOSWObjectPrePostEffect)
  public
    FFullHierarchy: Boolean;                     { 10 }
    constructor Create(AOwner: TOSWCollection); override;                        { 0x6D5968 }
    procedure Assign(Source: TPersistent); override;                             { 0x6D59F8 }
    class function FriendlyName: AnsiString; override;                           { 0x6D5A24 }
    class function FriendlyDescription: AnsiString; override;                    { 0x6D5A54 }
    class function UniqueItem: Boolean; override;                                { 0x6D5A88 }
    procedure Sub_004CC784(const AName: AnsiString; Value: Boolean); override;   { 0x6D5A8C }
    function Sub_004CC728(const AName: AnsiString): Boolean; override;           { 0x6D5A90 }
    function Sub_004CC5FC(Node: TOSWParserStruct): Boolean; override;            { 0x6D5A94 }
    function Sub_004CC670(Node: TOSWParserStruct): Boolean; override;            { 0x6D5B34 }
    procedure Sub_004CCB50(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x6D5D0C }
  end;

  TXConditionFilter = (cfInclude, cfExclude);

  { VMT 0x6C8EA4, instance size 0x68 }
  TXAlphaFadeAroundEffect = class(TOSWObjectPrePostEffect)
  public
    FKeyEff: AnsiString;                         { 10 }
    FEnable: Boolean;                            { 14 }
    FDistXZ: Boolean;                            { 15 }
    FDistBoundingObj: Boolean;                   { 16 }
    FScaleBoundingObj: Single;                   { 18 }
    FDistBoundingOwn: Boolean;                   { 1C }
    FScaleBoundingOwn: Single;                   { 20 }
    FLerpTime: Single;                           { 24 }
    FStartAlpha: Single;                         { 28 }
    FMinAlpha: Single;                           { 2C }
    FMaxAlpha: Single;                           { 30 }
    FMinDist: Single;                            { 34 }
    FMaxDist: Single;                            { 38 }
    FRadius: Single;                             { 3C }
    FFadeChildren: Boolean;                      { 40 }
    FFilterVisible: Boolean;                     { 41 }
    FFilterRaceTag: TIntegerList;                { 44 }
    FConditRaceTag: TXConditionFilter;           { 48 }
    FFilterPlrName: TStringList;                 { 4C }
    FConditPlrName: TXConditionFilter;           { 50 }
    FFilterBasName: TStringList;                 { 54 }
    FConditBasName: TXConditionFilter;           { 58 }
    FObjects: TPersistentObjectList;             { 5C }
    FFilterBoundMin: Single;                     { 60 }
    FFilterBoundMax: Single;                     { 64 }
    function Sub_006D5E54(O: TOSWBaseSceneObject): Boolean;                      { IsFilterTest }
    function Sub_006D6030: Boolean;                                              { GetDistXYZ }
    procedure Sub_006D6038(Value: Boolean);                                      { SetDistXYZ }
    function Sub_006D6040(O: TOSWBaseSceneObject): TXLifeColorEffect;            { GetObjectEffect }
    function Sub_006D6098(O: TOSWBaseSceneObject; Alpha: Single): TXLifeColorEffect; { GetOrCreateObjectEffect }
    function Sub_006D62EC(O: TOSWBaseSceneObject): TXLifeColorEffect;            { FreeObjectEffect }
    function Sub_006D6424(O: TOSWBaseSceneObject): Single;                       { ObjectDistance }
    procedure Sub_006D64F8;                                                      { ClearObjects }
    procedure Sub_006D6514;                                                      { AroundObjects }
    function Sub_006D6638(O: TOSWBaseSceneObject): Single;                       { ObjectAlpha }
    function Sub_006D66BC(O: TOSWBaseSceneObject): Boolean;                      { IncludeObject }
    procedure Sub_006D6770(Index: Integer);                                      { ExcludeObject }
    function Sub_006D67DC: Integer;                                              { GetCount }
    procedure Sub_006D67E4(Sender: TObject);                                     { NotifyFree }
    constructor Create(AOwner: TOSWCollection); override;                        { 0x6D6830 }
    destructor Destroy; override;                                                { 0x6D6938 }
    procedure Assign(Source: TPersistent); override;                             { 0x6D6984 }
    class function FriendlyName: AnsiString; override;                           { 0x6D6A5C }
    class function FriendlyDescription: AnsiString; override;                    { 0x6D6A90 }
    class function UniqueItem: Boolean; override;                                { 0x6D6AC8 }
    procedure Sub_004CC784(const AName: AnsiString; Value: Boolean); override;   { 0x6D6ACC }
    procedure Sub_004CC790(const AName: AnsiString; Value: Integer); override;   { 0x6D6C04 }
    procedure Sub_004CC788(const AName: AnsiString; Value: Single); override;    { 0x6D6D64 }
    procedure Sub_004CC794(const AName: AnsiString; const Value: AnsiString); override; { 0x6D6F70 }
    function Sub_004CC728(const AName: AnsiString): Boolean; override;           { 0x6D7200 }
    function Sub_004CC738(const AName: AnsiString): Integer; override;           { 0x6D7334 }
    function Sub_004CC72C(const AName: AnsiString): Single; override;            { 0x6D73A4 }
    function Sub_004CC73C(const AName: AnsiString): AnsiString; override;        { 0x6D75B8 }
    function Sub_004CC5FC(Node: TOSWParserStruct): Boolean; override;            { 0x6D76B0 }
    function Sub_004CC670(Node: TOSWParserStruct): Boolean; override;            { 0x6D7B50 }
    procedure Sub_004CCB50(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x6D7F94 }
    procedure Sub_004CC724; override;                                            { 0x6D7FB4 BeforeDestroy }
  end;

  { VMT 0x6C8FF8, instance size 0x1C }
  TXHighlightEffect = class(TOSWObjectPostEffect)
  public
    FHighlightRender: TOSWBaseSceneObject;       { 10 TXHighlightRender }
    FMaterialIndex: Integer;                     { 14 }
    FVisible: Boolean;                           { 18 }
    function Sub_006D7FBC: AnsiString;                                           { GetMaterialName }
    procedure Sub_006D8050(const Value: AnsiString);                             { SetMaterialName }
    procedure WriteToFiler(Writer: TWriter); override;                           { 0x6D8070 }
    procedure ReadFromFiler(Reader: TReader); override;                          { 0x6D80A0 }
    constructor Create(AOwner: TOSWCollection); override;                        { 0x6D80F4 }
    procedure Assign(Source: TPersistent); override;                             { 0x6D813C }
    class function FriendlyName: AnsiString; override;                           { 0x6D8174 }
    class function FriendlyDescription: AnsiString; override;                    { 0x6D81A0 }
    class function UniqueItem: Boolean; override;                                { 0x6D81D0 }
    procedure Sub_004CC784(const AName: AnsiString; Value: Boolean); override;   { 0x6D81D4 }
    procedure Sub_004CC790(const AName: AnsiString; Value: Integer); override;   { 0x6D8204 }
    procedure Sub_004CC794(const AName: AnsiString; const Value: AnsiString); override; { 0x6D826C }
    function Sub_004CC728(const AName: AnsiString): Boolean; override;           { 0x6D82E4 }
    function Sub_004CC738(const AName: AnsiString): Integer; override;           { 0x6D8318 }
    function Sub_004CC73C(const AName: AnsiString): AnsiString; override;        { 0x6D8380 }
    function Sub_004CC5FC(Node: TOSWParserStruct): Boolean; override;            { 0x6D83C8 }
    function Sub_004CC670(Node: TOSWParserStruct): Boolean; override;            { 0x6D84D4 }
    procedure Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x6D85EC }
  end;

const
  cConditionFilterNames: array[TXConditionFilter] of AnsiString = ('cfInclude', 'cfExclude'); { 0x8FA4D4 }

implementation

uses
  D7Compare;

const
  cColorWhite: TVector = (1, 1, 1, 1);           { 0x8F590C }
  cClrGray20: TVector = (0.2, 0.2, 0.2, 1);      { 0x8F58DC }
  cClrGray80: TVector = (0.8, 0.8, 0.8, 1);      { 0x8F58FC }
  cClrBlack: TVector = (0, 0, 0, 1);             { 0x8F58CC }
  cNullVector: TAffineVector = (0, 0, 0);        { 0x8F4A98 }
  cXYZVector: TAffineVector = (1, 1, 1);         { 0x8F4A8C }
  cOneTenth: Extended = 0.1;                     { 0x6D26A4 }
  cMapTexCoordModeNames: array[TMapTexCoordMode] of AnsiString = ('mtcmUndefined', 'mtcmNull', 'mtcmMain',
    'mtcmDual', 'mtcmSecond', 'mtcmArbitrary');  { 0x8F4CE8 }

{ ============================================================ TXAlphaFadeAnimationEffect }

{ 0x6C910C }
procedure TXAlphaFadeAnimationEffect.Sub_006C910C(Value: Boolean);
begin
  if Value <> FUseOwnerAlpha then
  begin
    FUseOwnerAlpha := Value;
    if not FUseOwnerAlpha then
      Sub_004CCB84(1);
  end;
end;

{ 0x6C9128 }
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
  Writer.Write(FColor, 16);
  Writer.WriteBoolean(FUseOwnerAlpha);
end;

{ 0x6C92A0 }
procedure TXAlphaFadeAnimationEffect.ReadFromFiler(Reader: TReader);
var
  ArchiveVersion: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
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
  Reader.Read(FColor, 16);
  if ArchiveVersion <= 0 then
    Exit;
  Sub_006C910C(Reader.ReadBoolean);
end;

{ 0x6C949C }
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
  FColor := cColorWhite;
  FSavedZWrite := False;
  FSavedBlend := False;
  FSavedCull := False;
  FSavedAlphaTest := False;
  FSavedBlendSrc := bfOne;
  FSavedBlendDst := bfZero;
  FSavedAlphaFunc := cfAlways;
  FSavedAlphaRef := 0;
  FSavedColorMaterial := False;
  FSavedColorMode := 0;
  FSavedColorFace := 0;
  FSavedColor := cColorWhite;
  FSavedFrontAlpha := 0;
  FSavedBackAlpha := 0;
end;

{ 0x6C9618 }
destructor TXAlphaFadeAnimationEffect.Destroy;
begin
  Sub_004CC724;
  inherited Destroy;
end;

{ 0x6C9644 }
function TXAlphaFadeAnimationEffect.Sub_006C9644: Boolean;
var
  Owner: TXGameObject;
  A, B: Integer;
  N: Integer;
begin
  Owner := TXGameObject(Sub_004CC5C8);
  A := Owner.Sub_007C770C;
  B := Owner.Sub_007C76EC;
  Result := False;
  if A <= B then
    Exit;
  if FIgnoreFrameBlend and (Owner.FActor.FField0959 <> -1) then
    Exit;
  if (FAnimNameOnly <> '') and not SameText(Owner.FActor.Sub_0056A5A0, FAnimNameOnly) then
    Exit;
  N := FAnimIndOnly;
  if (N <> -1) and (N <> Owner.FActor.Member0060) then
    Exit;
  if (FAnimStartFrame <> -1) and (Owner.FActor.FCurrentFrame < FAnimStartFrame) then
    Exit;
  if (FAnimEndFrame <> -1) and (Owner.FActor.FCurrentFrame > FAnimEndFrame) then
    Exit;
  Result := True;
end;

{ 0x6C9724 }
procedure TXAlphaFadeAnimationEffect.Sub_004CC5F8(const ProgressTime: TProgressTimes);
var
  Owner: TXGameObject;
  T: Single;
begin
  if not Sub_006C9644 then
    Exit;
  Owner := TXGameObject(Sub_004CC5C8);
  T := Owner.FActor.Sub_0056A604;
  if FInEnabled and (FInEndTime > FInStartTime) then
  begin
    if (FOnInStartReachedState <> '') and (T = FInStartTime) then
      Owner.Sub_007CA310(FOnInStartReachedState);
    if (FOnInEndReachedState <> '') and (T = FInEndTime) then
      Owner.Sub_007CA310(FOnInEndReachedState);
    if T = FInEndTime then
    begin
      if FOnInEndReachedDisable then
        FInEnabled := False;
      if FOnInEndReachedInvisible then
        Sub_004CC5C8.SetVisible(False);
      if GProject <> nil then
      begin
        if FOnInEndReachedFreeEffect then
          GProject.Sub_00710238.QueueFree(Self);
        if FOnInEndReachedFreeOwner then
          GProject.Sub_00710238.QueueFree(Sub_004CC5C8);
      end;
    end;
  end
  else if FOutEnabled and (FOutEndTime > FOutStartTime) then
  begin
    if (FOnOutStartReachedState <> '') and (T = FOutStartTime) then
      Owner.Sub_007CA310(FOnOutStartReachedState);
    if (FOnOutEndReachedState <> '') and (T = FOutEndTime) then
      Owner.Sub_007CA310(FOnOutEndReachedState);
    if T = FOutEndTime then
    begin
      if FOnOutEndReachedDisable then
        FOutEnabled := False;
      if FOnOutEndReachedInvisible then
        Sub_004CC5C8.SetVisible(False);
      if GProject <> nil then
      begin
        if FOnOutEndReachedFreeEffect then
          GProject.Sub_00710238.QueueFree(Self);
        if FOnOutEndReachedFreeOwner then
          GProject.Sub_00710238.QueueFree(Sub_004CC5C8);
      end;
    end;
  end;
end;

{ 0x6C98DC }
procedure TXAlphaFadeAnimationEffect.Assign(Source: TPersistent);
var
  S: TXAlphaFadeAnimationEffect;
begin
  if Source is TXAlphaFadeAnimationEffect then
  begin
    S := TXAlphaFadeAnimationEffect(Source);
    FOnInStartReachedState := S.FOnInStartReachedState;
    FOnInEndReachedState := S.FOnInEndReachedState;
    FOnOutStartReachedState := S.FOnOutStartReachedState;
    FOnOutEndReachedState := S.FOnOutEndReachedState;
    FOnInEndReachedDisable := S.FOnInEndReachedDisable;
    FOnInEndReachedFreeEffect := S.FOnInEndReachedFreeEffect;
    FOnInEndReachedFreeOwner := S.FOnInEndReachedFreeOwner;
    FOnOutEndReachedDisable := S.FOnOutEndReachedDisable;
    FOnOutEndReachedFreeEffect := S.FOnOutEndReachedFreeEffect;
    FOnOutEndReachedFreeOwner := S.FOnOutEndReachedFreeOwner;
    FOnInEndReachedInvisible := S.FOnInEndReachedInvisible;
    FOnOutEndReachedInvisible := S.FOnOutEndReachedInvisible;
    FInEnabled := S.FInEnabled;
    FOutEnabled := S.FOutEnabled;
    FInStartTime := S.FInStartTime;
    FInEndTime := S.FInEndTime;
    FInStartAlpha := S.FInStartAlpha;
    FInEndAlpha := S.FInEndAlpha;
    FOutStartTime := S.FOutStartTime;
    FOutEndTime := S.FOutEndTime;
    FOutStartAlpha := S.FOutStartAlpha;
    FOutEndAlpha := S.FOutEndAlpha;
    FIgnoreFrameBlend := S.FIgnoreFrameBlend;
    FAnimNameOnly := S.FAnimNameOnly;
    FAnimIndOnly := S.FAnimIndOnly;
    FAnimStartFrame := S.FAnimStartFrame;
    FAnimEndFrame := S.FAnimEndFrame;
    FUseZWrite := S.FUseZWrite;
    FUseBlend := S.FUseBlend;
    FUseAlpha := S.FUseAlpha;
    FUseColor := S.FUseColor;
    FUseCull := S.FUseCull;
    Sub_006C910C(S.FUseOwnerAlpha);
    FColor := S.FColor;
    FSavedZWrite := S.FSavedZWrite;
    FSavedBlend := S.FSavedBlend;
    { the game does not copy FSavedCull (0x7A) }
    FSavedAlphaTest := S.FSavedAlphaTest;
    FSavedBlendSrc := S.FSavedBlendSrc;
    FSavedBlendDst := S.FSavedBlendDst;
    FSavedAlphaFunc := S.FSavedAlphaFunc;
    FSavedAlphaRef := S.FSavedAlphaRef;
    FSavedColorMaterial := S.FSavedColorMaterial;
    FSavedColorMode := S.FSavedColorMode;
    FSavedColorFace := S.FSavedColorFace;
    FSavedColor := S.FSavedColor;
    FSavedFrontAlpha := S.FSavedFrontAlpha;
    FSavedBackAlpha := S.FSavedBackAlpha;
  end;
  inherited Assign(Source);
end;

{ 0x6C9A78 }
class function TXAlphaFadeAnimationEffect.FriendlyName: AnsiString;
begin
  Result := 'AlphaFadeAnimationEffect';
end;

{ 0x6C9AB0 }
class function TXAlphaFadeAnimationEffect.FriendlyDescription: AnsiString;
begin
  Result := 'alpha fade animation using frame as lerp factor';
end;

{ 0x6C9AFC }
class function TXAlphaFadeAnimationEffect.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x6C9B00 }
procedure TXAlphaFadeAnimationEffect.Sub_004CC784(const AName: AnsiString; Value: Boolean);
begin
  if SameText(AName, 'InEnabled') then FInEnabled := Value
  else if SameText(AName, 'OutEnabled') then FOutEnabled := Value
  else if SameText(AName, 'ZWrite') or SameText(AName, 'UseZWrite') then FUseZWrite := Value
  else if SameText(AName, 'UseBlend') then FUseBlend := Value
  else if SameText(AName, 'UseAlpha') then FUseAlpha := Value
  else if SameText(AName, 'UseColor') then FUseColor := Value
  else if SameText(AName, 'UseCull') then FUseCull := Value
  else if SameText(AName, 'IgnoreFrameBlend') then FIgnoreFrameBlend := Value
  else if SameText(AName, 'RenderDeferred') or SameText(AName, 'Deferred') then Sub_004CC92C(Value)
  else if SameText(AName, 'OnInEndReachedDisable') then FOnInEndReachedDisable := Value
  else if SameText(AName, 'OnInEndReachedFreeEffect') then FOnInEndReachedFreeEffect := Value
  else if SameText(AName, 'OnInEndReachedFreeOwner') then FOnInEndReachedFreeOwner := Value
  else if SameText(AName, 'OnOutEndReachedDisable') then FOnOutEndReachedDisable := Value
  else if SameText(AName, 'OnOutEndReachedFreeEffect') then FOnOutEndReachedFreeEffect := Value
  else if SameText(AName, 'OnOutEndReachedFreeOwner') then FOnOutEndReachedFreeOwner := Value
  else if SameText(AName, 'OnInEndReachedInvisible') then FOnInEndReachedInvisible := Value
  else if SameText(AName, 'OnOutEndReachedInvisible') then FOnOutEndReachedInvisible := Value
  else if SameText(AName, 'UseOwnerAlpha') then Sub_006C910C(Value);
end;

{ 0x6C9EE0 }
procedure TXAlphaFadeAnimationEffect.Sub_004CC790(const AName: AnsiString; Value: Integer);
begin
  if SameText(AName, 'AnimIndOnly') then FAnimIndOnly := Value
  else if SameText(AName, 'AnimStartFrame') then FAnimStartFrame := Value
  else if SameText(AName, 'AnimEndFrame') then FAnimEndFrame := Value;
end;

{ 0x6C9F70 }
procedure TXAlphaFadeAnimationEffect.Sub_004CC788(const AName: AnsiString; Value: Single);
begin
  if SameText(AName, 'InStartTime') then FInStartTime := Value
  else if SameText(AName, 'InEndTime') then FInEndTime := Value
  else if SameText(AName, 'InStartAlpha') then FInStartAlpha := Value
  else if SameText(AName, 'InEndAlpha') then FInEndAlpha := Value
  else if SameText(AName, 'OutStartTime') then FOutStartTime := Value
  else if SameText(AName, 'OutEndTime') then FOutEndTime := Value
  else if SameText(AName, 'OutStartAlpha') then FOutStartAlpha := Value
  else if SameText(AName, 'OutEndAlpha') then FOutEndAlpha := Value;
end;

{ 0x6CA0F0 }
procedure TXAlphaFadeAnimationEffect.Sub_004CC794(const AName: AnsiString; const Value: AnsiString);
begin
  if SameText(AName, 'OnInStartReachedState') then FOnInStartReachedState := Value
  else if SameText(AName, 'OnInEndReachedState') then FOnInEndReachedState := Value
  else if SameText(AName, 'OnOutStartReachedState') then FOnOutStartReachedState := Value
  else if SameText(AName, 'OnOutEndReachedState') then FOnOutEndReachedState := Value
  else if SameText(AName, 'AnimNameOnly') then FAnimNameOnly := Value;
end;

{ 0x6CA258 }
procedure TXAlphaFadeAnimationEffect.Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(AName, 'Color') then
    Sub_004A225C(FColor, X, Y, Z, W);
end;

{ 0x6CA29C }
function TXAlphaFadeAnimationEffect.Sub_004CC728(const AName: AnsiString): Boolean;
begin
  if SameText(AName, 'InEnabled') then Result := FInEnabled
  else if SameText(AName, 'OutEnabled') then Result := FOutEnabled
  else if SameText(AName, 'ZWrite') or SameText(AName, 'UseZWrite') then Result := FUseZWrite
  else if SameText(AName, 'UseBlend') then Result := FUseBlend
  else if SameText(AName, 'UseAlpha') then Result := FUseAlpha
  else if SameText(AName, 'UseColor') then Result := FUseColor
  else if SameText(AName, 'UseCull') then Result := FUseCull
  else if SameText(AName, 'IgnoreFrameBlend') then Result := FIgnoreFrameBlend
  else if SameText(AName, 'RenderDeferred') or SameText(AName, 'Deferred') then Result := Deferred
  else if SameText(AName, 'OnInEndReachedDisable') then Result := FOnInEndReachedDisable
  else if SameText(AName, 'OnInEndReachedFreeEffect') then Result := FOnInEndReachedFreeEffect
  else if SameText(AName, 'OnInEndReachedFreeOwner') then Result := FOnInEndReachedFreeOwner
  else if SameText(AName, 'OnOutEndReachedDisable') then Result := FOnOutEndReachedDisable
  else if SameText(AName, 'OnOutEndReachedFreeEffect') then Result := FOnOutEndReachedFreeEffect
  else if SameText(AName, 'OnOutEndReachedFreeOwner') then Result := FOnOutEndReachedFreeOwner
  else if SameText(AName, 'OnInEndReachedInvisible') then Result := FOnInEndReachedInvisible
  else if SameText(AName, 'OnOutEndReachedInvisible') then Result := FOnOutEndReachedInvisible
  else if SameText(AName, 'UseOwnerAlpha') then Result := FUseOwnerAlpha
  else Result := False;
end;

{ 0x6CA66C }
function TXAlphaFadeAnimationEffect.Sub_004CC738(const AName: AnsiString): Integer;
begin
  if SameText(AName, 'AnimIndOnly') then Result := FAnimIndOnly
  else if SameText(AName, 'AnimStartFrame') then Result := FAnimStartFrame
  else if SameText(AName, 'AnimEndFrame') then Result := FAnimEndFrame
  else Result := 0;
end;

{ 0x6CA6FC: an unknown name leaves the result unassigned, as in the game }
function TXAlphaFadeAnimationEffect.Sub_004CC72C(const AName: AnsiString): Single;
begin
  if SameText(AName, 'InStartTime') then Result := FInStartTime
  else if SameText(AName, 'InEndTime') then Result := FInEndTime
  else if SameText(AName, 'InStartAlpha') then Result := FInStartAlpha
  else if SameText(AName, 'InEndAlpha') then Result := FInEndAlpha
  else if SameText(AName, 'OutStartTime') then Result := FOutStartTime
  else if SameText(AName, 'OutEndTime') then Result := FOutEndTime
  else if SameText(AName, 'OutStartAlpha') then Result := FOutStartAlpha
  else if SameText(AName, 'OutEndAlpha') then Result := FOutEndAlpha;
end;

{ 0x6CA87C }
function TXAlphaFadeAnimationEffect.Sub_004CC73C(const AName: AnsiString): AnsiString;
begin
  if SameText(AName, 'OnInStartReachedState') then Result := FOnInStartReachedState
  else if SameText(AName, 'OnInEndReachedState') then Result := FOnInEndReachedState
  else if SameText(AName, 'OnOutStartReachedState') then Result := FOnOutStartReachedState
  else if SameText(AName, 'OnOutEndReachedState') then Result := FOnOutEndReachedState
  else if SameText(AName, 'AnimNameOnly') then Result := FAnimNameOnly
  else Result := '';
end;

{ 0x6CA9B0 }
procedure TXAlphaFadeAnimationEffect.Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single);
begin
  if SameText(AName, 'Color') then
  begin
    X := FColor[0];
    Y := FColor[1];
    Z := FColor[2];
    W := FColor[3];
  end;
end;

{ 0x6CAA00 }
function TXAlphaFadeAnimationEffect.Sub_004CC5FC(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    SetName(Node.Sub_00896BAC('Name', Name));
    FOnInStartReachedState := Node.Sub_00896BAC('OnInStartReachedState', FOnInStartReachedState);
    FOnInEndReachedState := Node.Sub_00896BAC('OnInEndReachedState', FOnInEndReachedState);
    FOnOutStartReachedState := Node.Sub_00896BAC('OnOutStartReachedState', FOnOutStartReachedState);
    FOnOutEndReachedState := Node.Sub_00896BAC('OnOutEndReachedState', FOnOutEndReachedState);
    FOnInEndReachedDisable := Node.Sub_008967B4('OnInEndReachedDisable', FOnInEndReachedDisable);
    FOnInEndReachedFreeEffect := Node.Sub_008967B4('OnInEndReachedFreeEffect', FOnInEndReachedFreeEffect);
    FOnInEndReachedFreeOwner := Node.Sub_008967B4('OnInEndReachedFreeOwner', FOnInEndReachedFreeOwner);
    FOnOutEndReachedDisable := Node.Sub_008967B4('OnOutEndReachedDisable', FOnOutEndReachedDisable);
    FOnOutEndReachedFreeEffect := Node.Sub_008967B4('OnOutEndReachedFreeEffect', FOnOutEndReachedFreeEffect);
    FOnOutEndReachedFreeOwner := Node.Sub_008967B4('OnOutEndReachedFreeOwner', FOnOutEndReachedFreeOwner);
    FOnInEndReachedInvisible := Node.Sub_008967B4('OnInEndReachedInvisible', FOnInEndReachedInvisible);
    FOnOutEndReachedInvisible := Node.Sub_008967B4('OnOutEndReachedInvisible', FOnOutEndReachedInvisible);
    FInEnabled := Node.Sub_008967B4('InEnabled', FInEnabled);
    FOutEnabled := Node.Sub_008967B4('OutEnabled', FOutEnabled);
    FInStartTime := Node.Sub_00896B1C('InStartTime', FInStartTime);
    FInEndTime := Node.Sub_00896B1C('InEndTime', FInEndTime);
    FInStartAlpha := Node.Sub_00896B1C('InStartAlpha', FInStartAlpha);
    FInEndAlpha := Node.Sub_00896B1C('InEndAlpha', FInEndAlpha);
    FOutStartTime := Node.Sub_00896B1C('OutStartTime', FOutStartTime);
    FOutEndTime := Node.Sub_00896B1C('OutEndTime', FOutEndTime);
    FOutStartAlpha := Node.Sub_00896B1C('OutStartAlpha', FOutStartAlpha);
    FOutEndAlpha := Node.Sub_00896B1C('OutEndAlpha', FOutEndAlpha);
    FIgnoreFrameBlend := Node.Sub_008967B4('IgnoreFrameBlend', FIgnoreFrameBlend);
    FAnimNameOnly := Node.Sub_00896BAC('AnimNameOnly', FAnimNameOnly);
    FAnimIndOnly := Node.Sub_00896A8C('AnimIndOnly', FAnimIndOnly);
    FAnimStartFrame := Node.Sub_00896A8C('AnimStartFrame', FAnimStartFrame);
    FAnimEndFrame := Node.Sub_00896A8C('AnimEndFrame', FAnimEndFrame);
    FUseZWrite := Node.Sub_008967B4('ZWrite', FUseZWrite);
    FUseZWrite := Node.Sub_008967B4('UseZWrite', FUseZWrite);
    FUseBlend := Node.Sub_008967B4('UseBlend', FUseBlend);
    FUseAlpha := Node.Sub_008967B4('UseAlpha', FUseAlpha);
    FUseColor := Node.Sub_008967B4('UseColor', FUseColor);
    FUseCull := Node.Sub_008967B4('UseCull', FUseCull);
    Sub_006C910C(Node.Sub_008967B4('UseOwnerAlpha', FUseOwnerAlpha));
    FColor := Node.Sub_008968D4('Color', FColor, 4);
    if Node.Sub_0089847C('RenderDeferred') then
      Sub_004CC92C(Node.Sub_008967B4('RenderDeferred', Deferred))
    else
      Sub_004CC92C(Node.Sub_008967B4('Deferred', Deferred));
    Result := True;
  end
  else
    Result := False;
end;

{ 0x6CB138 }
function TXAlphaFadeAnimationEffect.Sub_004CC670(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    Node.Sub_008971C4('ClassName', ClassName);
    Node.Sub_008971C4('Name', Name);
    Node.Sub_008971C4('OnInStartReachedState', FOnInStartReachedState);
    Node.Sub_008971C4('OnInEndReachedState', FOnInEndReachedState);
    Node.Sub_008971C4('OnOutStartReachedState', FOnOutStartReachedState);
    Node.Sub_008971C4('OnOutEndReachedState', FOnOutEndReachedState);
    Node.Sub_00896E90('OnInEndReachedDisable', FOnInEndReachedDisable);
    Node.Sub_00896E90('OnInEndReachedFreeEffect', FOnInEndReachedFreeEffect);
    Node.Sub_00896E90('OnInEndReachedFreeOwner', FOnInEndReachedFreeOwner);
    Node.Sub_00896E90('OnOutEndReachedDisable', FOnOutEndReachedDisable);
    Node.Sub_00896E90('OnOutEndReachedFreeEffect', FOnOutEndReachedFreeEffect);
    Node.Sub_00896E90('OnOutEndReachedFreeOwner', FOnOutEndReachedFreeOwner);
    Node.Sub_00896E90('OnInEndReachedInvisible', FOnInEndReachedInvisible);
    Node.Sub_00896E90('OnOutEndReachedInvisible', FOnOutEndReachedInvisible);
    Node.Sub_00896E90('InEnabled', FInEnabled);
    Node.Sub_00896E90('OutEnabled', FOutEnabled);
    Node.Sub_0089713C('InStartTime', FInStartTime);
    Node.Sub_0089713C('InEndTime', FInEndTime);
    Node.Sub_0089713C('InStartAlpha', FInStartAlpha);
    Node.Sub_0089713C('InEndAlpha', FInEndAlpha);
    Node.Sub_0089713C('OutStartTime', FOutStartTime);
    Node.Sub_0089713C('OutEndTime', FOutEndTime);
    Node.Sub_0089713C('OutStartAlpha', FOutStartAlpha);
    Node.Sub_0089713C('OutEndAlpha', FOutEndAlpha);
    Node.Sub_00896E90('IgnoreFrameBlend', FIgnoreFrameBlend);
    Node.Sub_008971C4('AnimNameOnly', FAnimNameOnly);
    Node.Sub_008970B0('AnimIndOnly', FAnimIndOnly);
    Node.Sub_008970B0('AnimStartFrame', FAnimStartFrame);
    Node.Sub_008970B0('AnimEndFrame', FAnimEndFrame);
    Node.Sub_00896E90('UseZWrite', FUseZWrite);
    Node.Sub_00896E90('UseBlend', FUseBlend);
    Node.Sub_00896E90('UseAlpha', FUseAlpha);
    Node.Sub_00896E90('UseColor', FUseColor);
    Node.Sub_00896E90('UseCull', FUseCull);
    Node.Sub_00896E90('UseOwnerAlpha', FUseOwnerAlpha);
    Node.Sub_00896F1C('Color', FColor, 4);
    Node.Sub_00896E90('Deferred', Deferred);
    Result := True;
  end
  else
    Result := False;
end;

{ 0x6CB770 }
procedure TXAlphaFadeAnimationEffect.Sub_006CB770(var rci: TRenderContextInfo);
begin
  if not FDepthApplied then
  begin
    FSavedZWrite := ByteBool(rci.GLStates.DepthWriteMask);
    if Boolean(FSavedZWrite) <> FUseZWrite then
    begin
      rci.GLStates.Sub_0088FAF8(FUseZWrite);
      FDepthApplied := True;
    end;
  end;
end;

{ 0x6CB7B0 }
procedure TXAlphaFadeAnimationEffect.Sub_006CB7B0(var rci: TRenderContextInfo);
begin
  if not FCullApplied and FUseCull then
  begin
    FSavedCull := stCullFace in rci.GLStates.States;
    if not FSavedCull then
    begin
      rci.GLStates.Sub_0088F0F0(stCullFace);
      FCullApplied := True;
    end;
  end;
end;

{ 0x6CB7F0 }
procedure TXAlphaFadeAnimationEffect.Sub_006CB7F0(var rci: TRenderContextInfo);
begin
  if not FBlendApplied and FUseBlend and not rci.ignoreBlendingRequests then
  begin
    FSavedBlend := stBlend in rci.GLStates.States;
    if not FSavedBlend then
    begin
      FSavedAlphaTest := stAlphaTest in rci.GLStates.States;
      FSavedBlendSrc := rci.GLStates.BlendSrcAlpha;
      FSavedBlendDst := rci.GLStates.BlendDstAlpha;
      FSavedAlphaFunc := rci.GLStates.AlphaFunc;
      FSavedAlphaRef := rci.GLStates.AlphaRef;
      rci.GLStates.Sub_0088F0F0(stBlend);
      rci.GLStates.Sub_0088F148(stAlphaTest);
      rci.GLStates.Sub_0088FB78(bfSrcAlpha, bfOneMinusSrcAlpha);
      FBlendApplied := True;
    end;
  end;
end;

{ 0x6CB898 }
procedure TXAlphaFadeAnimationEffect.Sub_006CB898(var rci: TRenderContextInfo);
var
  A: Single;
begin
  if not FAlphaApplied and FUseAlpha then
  begin
    A := Sub_006CBBD8;
    if A >= 0 then
    begin
      FSavedFrontAlpha := rci.GLStates.Sub_0088F7A0($404);
      FSavedBackAlpha := rci.GLStates.Sub_0088F7A0($405);
      rci.GLStates.Sub_0088F6E0($404, A);
      rci.GLStates.Sub_0088F6E0($405, A);
      if FUseOwnerAlpha then
        Sub_004CCB84(A);
      FAlphaApplied := True;
    end
    else if FUseOwnerAlpha then
      Sub_004CCB84(1);
  end;
end;

{ 0x6CB94C }
procedure TXAlphaFadeAnimationEffect.Sub_006CB94C(var rci: TRenderContextInfo);
var
  A: Single;
  C: TVector;
begin
  if FUseColor then
  begin
    FSavedColorMaterial := stColorMaterial in rci.GLStates.States;
    FSavedColorFace := rci.GLStates.ColorMaterialFace;
    FSavedColorMode := rci.GLStates.ColorMaterialMode;
    glGetFloatv($B00, @FSavedColor);
    rci.GLStates.Sub_0088F0F0(stColorMaterial);
    rci.GLStates.Sub_0088FC8C($408, $1602);
    A := Sub_006CBBD8;
    if A >= 0 then
    begin
      if FUseOwnerAlpha then
        Sub_004CCB84(A);
      C := FColor;
      C[3] := A;
      glColor4fv(@C);
    end
    else if FUseOwnerAlpha then
      Sub_004CCB84(1);
    FColorApplied := True;
  end;
end;

{ 0x6CBA2C }
procedure TXAlphaFadeAnimationEffect.Sub_006CBA2C(var rci: TRenderContextInfo);
begin
  if not rci.ignoreMaterials then
  begin
    Sub_006CB770(rci);
    Sub_006CB7B0(rci);
    Sub_006CB7F0(rci);
    Sub_006CB898(rci);
    Sub_006CB94C(rci);
  end;
end;

{ 0x6CBA6C }
procedure TXAlphaFadeAnimationEffect.Sub_006CBA6C(var rci: TRenderContextInfo);
begin
  if FDepthApplied then
  begin
    if Boolean(FSavedZWrite) <> FUseZWrite then
      rci.GLStates.Sub_0088FAF8(Boolean(FSavedZWrite));
    FDepthApplied := False;
  end;
end;

{ 0x6CBA98 }
procedure TXAlphaFadeAnimationEffect.Sub_006CBA98(var rci: TRenderContextInfo);
begin
  if FCullApplied then
  begin
    rci.GLStates.Sub_0088F0E0(stCullFace, FSavedCull);
    FCullApplied := False;
  end;
end;

{ 0x6CBABC }
procedure TXAlphaFadeAnimationEffect.Sub_006CBABC(var rci: TRenderContextInfo);
begin
  if FBlendApplied then
  begin
    rci.GLStates.Sub_0088F0E0(stBlend, FSavedBlend);
    rci.GLStates.Sub_0088F0E0(stAlphaTest, FSavedAlphaTest);
    rci.GLStates.Sub_0088FB78(FSavedBlendSrc, FSavedBlendDst);
    rci.GLStates.Sub_0088FB34(FSavedAlphaFunc, FSavedAlphaRef);
    FBlendApplied := False;
  end;
end;

{ 0x6CBB10 }
procedure TXAlphaFadeAnimationEffect.Sub_006CBB10(var rci: TRenderContextInfo);
begin
  if FAlphaApplied then
  begin
    rci.GLStates.Sub_0088F6E0($404, FSavedFrontAlpha);
    rci.GLStates.Sub_0088F6E0($405, FSavedBackAlpha);
    FAlphaApplied := False;
  end;
end;

{ 0x6CBB50 }
procedure TXAlphaFadeAnimationEffect.Sub_006CBB50(var rci: TRenderContextInfo);
begin
  if FColorApplied then
  begin
    glColor4fv(@FSavedColor);
    rci.GLStates.Sub_0088FC8C(FSavedColorFace, FSavedColorMode);
    rci.GLStates.Sub_0088F0E0(stColorMaterial, FSavedColorMaterial);
    FColorApplied := False;
  end;
end;

{ 0x6CBB9C }
procedure TXAlphaFadeAnimationEffect.Sub_006CBB9C(var rci: TRenderContextInfo);
begin
  Sub_006CBB50(rci);
  Sub_006CBB10(rci);
  Sub_006CBABC(rci);
  Sub_006CBA98(rci);
  Sub_006CBA6C(rci);
end;

{ 0x6CBBD4 }
function TXAlphaFadeAnimationEffect.Sub_004CCB48: Boolean;
begin
  Result := True;
end;

{ 0x6CBBD8 }
function TXAlphaFadeAnimationEffect.Sub_006CBBD8: Single;
var
  Owner: TXGameObject;
  T: Single;
begin
  Owner := TXGameObject(Sub_004CC5C8);
  if Sub_006C9644 then
  begin
    T := Owner.FActor.Sub_0056A604;
    if FInEnabled and (FInEndTime > FInStartTime) and (T >= FInStartTime) and (T <= FInEndTime) then
      Result := Sub_004A2B6C(FInStartAlpha, FInEndAlpha, (T - FInStartTime) / (FInEndTime - FInStartTime))
    else if FOutEnabled and (FOutEndTime > FOutStartTime) and (T >= FOutStartTime) and (T <= FOutEndTime) then
      Result := Sub_004A2B6C(FOutStartAlpha, FOutEndAlpha, (T - FOutStartTime) / (FOutEndTime - FOutStartTime))
    else
      Result := -1;
  end
  else
    Result := -1;
end;

{ 0x6CBCC0 }
procedure TXAlphaFadeAnimationEffect.Sub_004CCB50(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  inherited Sub_004CCB50(SceneBuffer, rci);
  Sub_006CBA2C(rci);
end;

{ 0x6CBCDC }
procedure TXAlphaFadeAnimationEffect.Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  inherited Sub_004CCB54(SceneBuffer, rci);
  Sub_006CBB9C(rci);
end;

{ 0x6CBCF8 }
procedure TXAlphaFadeAnimationEffect.Sub_004CCB5C(var rci: TRenderContextInfo);
var
  Owner: TXGameObject;
  Data: TXMeshObjectsData;
  Meshes: TMeshObjectList;
  N, D, I, J: Integer;
  T, A: Single;
  V: TVector;
begin
  inherited Sub_004CCB5C(rci);
  if rci.ignoreMaterials then
    Exit;
  Data := Sub_00560AEC;
  if Data = nil then
    Exit;
  Data.FOwner.Sub_0055B8F4(Self);
  if Data.FColors = nil then
    Data.FColors := TVectorList.Create;
  Owner := TXGameObject(Sub_004CC5C8);
  Meshes := TXLODActor(Owner.Sub_007C76A8).Sub_00509C98;
  { both branches of the game read the first face group of the first mesh object }
  if Meshes.Field20 = 2 then
    N := TFGVertexIndexList(TMeshObject(Meshes.List^[0]).FFaceGroups.Sub_00509074(0)).FVertexIndices.Count
  else
    N := TFGVertexIndexList(TMeshObject(Meshes.List^[0]).FFaceGroups.Sub_00509074(0)).FVertexIndices.Count;
  if Data.FVertices.Count > Data.FColors.Count then
  begin
    D := Data.FColors.Count;
    Data.FColors.Count := Data.FVertices.Count;
    for I := D to Data.FColors.Count - 1 do
      Data.FColors.List^[I] := FColor;
  end;
  D := Data.FCount - N;
  if Sub_006C9644 then
  begin
    T := Owner.FActor.Sub_0056A604;
    if FInEnabled and (FInEndTime > FInStartTime) and (T >= FInStartTime) and (T <= FInEndTime) then
      A := Sub_004A2B6C(FInStartAlpha, FInEndAlpha, (T - FInStartTime) / (FInEndTime - FInStartTime))
    else if FOutEnabled and (FOutEndTime > FOutStartTime) and (T >= FOutStartTime) and (T <= FOutEndTime) then
      A := Sub_004A2B6C(FOutStartAlpha, FOutEndAlpha, (T - FOutStartTime) / (FOutEndTime - FOutStartTime))
    else
      A := 1;
    if FUseOwnerAlpha then
      Sub_004CCB84(A);
    if TXLODActor(Owner.Sub_007C76A8).GotColors then
    begin
      for J := 0 to N - 1 do
      begin
        Data.FColors.List^[D][3] := Data.FColors.List^[D][3] * A;
        Inc(D);
      end;
    end
    else
    begin
      V := FColor;
      V[3] := A;
      for J := 0 to N - 1 do
      begin
        Data.FColors.List^[D] := V;
        Inc(D);
      end;
    end;
  end
  else if not TXLODActor(Owner.Sub_007C76A8).GotColors then
  begin
    if FUseOwnerAlpha then
      Sub_004CCB84(1);
    for J := 0 to N - 1 do
    begin
      Data.FColors.List^[D] := FColor;
      Inc(D);
    end;
  end;
end;

{ 0x6CBF90 }
procedure TXAlphaFadeAnimationEffect.Sub_004CCB60(var rci: TRenderContextInfo);
begin
  Sub_006CBA2C(rci);
end;

{ 0x6CBF98 }
procedure TXAlphaFadeAnimationEffect.Sub_004CCB64(var rci: TRenderContextInfo);
begin
  Sub_006CBB9C(rci);
end;

{ 0x6CBFA0 }
procedure TXAlphaFadeAnimationEffect.Sub_004CC724;
begin
  if FUseOwnerAlpha then
    Sub_004CCB84(1);
end;

{ ============================================================ TXZBufferEffect }

{ 0x6CBFB4 }
procedure TXZBufferEffect.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteBoolean(FZWrite);
  Writer.WriteBoolean(FZTest);
  Writer.WriteBoolean(FColorBuffer);
  Writer.WriteBoolean(FNoColorBuffer);
end;

{ 0x6CBFF8 }
procedure TXZBufferEffect.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FZWrite := Reader.ReadBoolean;
  FZTest := Reader.ReadBoolean;
  FColorBuffer := Reader.ReadBoolean;
  FNoColorBuffer := Reader.ReadBoolean;
end;

{ 0x6CC03C: the fields are set before the inherited constructor runs }
constructor TXZBufferEffect.Create(AOwner: TOSWCollection);
begin
  FZWrite := True;
  FZTest := True;
  FColorBuffer := True;
  FNoColorBuffer := False;
  inherited Create(AOwner);
end;

{ 0x6CC084 }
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

{ 0x6CC0C4 }
class function TXZBufferEffect.FriendlyName: AnsiString;
begin
  Result := 'ZBufferEffect';
end;

{ 0x6CC0F0 }
class function TXZBufferEffect.FriendlyDescription: AnsiString;
begin
  Result := 'depth buffer functions';
end;

{ 0x6CC124 }
class function TXZBufferEffect.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x6CC128 }
procedure TXZBufferEffect.Sub_004CC784(const AName: AnsiString; Value: Boolean);
begin
  if SameText(AName, 'ZWrite') then FZWrite := Value
  else if SameText(AName, 'ZTest') then FZTest := Value
  else if SameText(AName, 'ColorBuffer') then FColorBuffer := Value
  else if SameText(AName, 'NoColorBuffer') then FNoColorBuffer := Value
  else if SameText(AName, 'RenderDeferred') or SameText(AName, 'Deferred') then Sub_004CC92C(Value);
end;

{ 0x6CC22C }
function TXZBufferEffect.Sub_004CC728(const AName: AnsiString): Boolean;
begin
  if SameText(AName, 'ZWrite') then Result := FZWrite
  else if SameText(AName, 'ZTest') then Result := FZTest
  else if SameText(AName, 'ColorBuffer') then Result := FColorBuffer
  else if SameText(AName, 'NoColorBuffer') then Result := FNoColorBuffer
  else if SameText(AName, 'RenderDeferred') or SameText(AName, 'Deferred') then Result := Deferred
  else Result := False;
end;

{ 0x6CC32C }
function TXZBufferEffect.Sub_004CC5FC(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    SetName(Node.Sub_00896BAC('Name', Name));
    FZWrite := Node.Sub_008967B4('ZWrite', FZWrite);
    FZTest := Node.Sub_008967B4('ZTest', FZTest);
    FColorBuffer := Node.Sub_008967B4('ColorBuffer', FColorBuffer);
    FNoColorBuffer := Node.Sub_008967B4('NoColorBuffer', FNoColorBuffer);
    if Node.Sub_0089847C('RenderDeferred') then
      Sub_004CC92C(Node.Sub_008967B4('RenderDeferred', Deferred))
    else
      Sub_004CC92C(Node.Sub_008967B4('Deferred', Deferred));
    Result := True;
  end
  else
    Result := False;
end;

{ 0x6CC4A8 }
function TXZBufferEffect.Sub_004CC670(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    Node.Sub_008971C4('ClassName', ClassName);
    Node.Sub_008971C4('Name', Name);
    Node.Sub_00896E90('ZWrite', FZWrite);
    Node.Sub_00896E90('ZTest', FZTest);
    Node.Sub_00896E90('ColorBuffer', FColorBuffer);
    Node.Sub_00896E90('NoColorBuffer', FNoColorBuffer);
    Node.Sub_00896E90('Deferred', Deferred);
    Result := True;
  end
  else
    Result := False;
end;

{ 0x6CC608 }
procedure TXZBufferEffect.Sub_004CCB50(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  if (rci.ignoreMaterials or FColorBuffer) and (not rci.ignoreMaterials or FNoColorBuffer) then
  begin
    FSavedZWrite := ByteBool(rci.GLStates.DepthWriteMask);
    FSavedZTest := ByteBool(stDepthTest in rci.GLStates.States);
    if Boolean(FSavedZWrite) <> FZWrite then
      rci.GLStates.Sub_0088FAF8(FZWrite);
    if Boolean(FSavedZTest) <> FZTest then
      rci.GLStates.Sub_0088F0E0(stDepthTest, FZTest);
  end;
end;

{ 0x6CC688 }
procedure TXZBufferEffect.Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  if (rci.ignoreMaterials or FColorBuffer) and (not rci.ignoreMaterials or FNoColorBuffer) then
  begin
    if Boolean(FSavedZTest) <> FZTest then
      rci.GLStates.Sub_0088F0E0(stDepthTest, Boolean(FSavedZTest));
    if Boolean(FSavedZWrite) <> FZWrite then
      rci.GLStates.Sub_0088FAF8(Boolean(FSavedZWrite));
  end;
end;

{ ============================================================ TXLifeColor }

{ 0x6CC6E0 }
procedure TXLifeColor.Sub_006CC6E0(Writer: TWriter);
begin
  Writer.Write(FAmbient, 16);
  Writer.Write(FDiffuse, 16);
  Writer.Write(FEmission, 16);
  Writer.Write(FSpecular, 16);
  Writer.WriteSingle(FAlphaChannel);
  Writer.WriteInteger(FShininess);
  Writer.Write(FTexOffset, 12);
  Writer.Write(FTexScale, 12);
  Writer.Write(FColor, 16);
  Writer.WriteSingle(FTime);
  Writer.WriteSingle(FPower);
  Writer.WriteSingle(FSleep);
end;

{ 0x6CC784 }
procedure TXLifeColor.Sub_006CC784(Reader: TReader);
begin
  Reader.Read(FAmbient, 16);
  Reader.Read(FDiffuse, 16);
  Reader.Read(FEmission, 16);
  Reader.Read(FSpecular, 16);
  FAlphaChannel := Reader.ReadSingle;
  FShininess := Reader.ReadInteger;
  Reader.Read(FTexOffset, 12);
  Reader.Read(FTexScale, 12);
  Reader.Read(FColor, 16);
  FTime := Reader.ReadSingle;
  FPower := Reader.ReadSingle;
  FSleep := Reader.ReadSingle;
end;

{ 0x6CC82C }
procedure TXLifeColor.Sub_006CC82C(Node: TOSWParserStruct);
begin
  FAmbient := Node.Sub_00896CD4('Ambient', FAmbient, 4);
  FDiffuse := Node.Sub_00896CD4('Diffuse', FDiffuse, 4);
  FEmission := Node.Sub_00896CD4('Emission', FEmission, 4);
  FSpecular := Node.Sub_00896CD4('Specular', FSpecular, 4);
  FAlphaChannel := Node.Sub_00896B1C('AlphaChannel', FAlphaChannel);
  FShininess := Node.Sub_00896A8C('Shininess', FShininess);
  FTexOffset := Node.Sub_008974F4('TexOffset', FTexOffset, 3);
  FTexScale := Node.Sub_008974F4('TexScale', FTexScale, 3);
  FColor := Node.Sub_00896CD4('Color', FColor, 4);
  FTime := Node.Sub_00896B1C('Time', FTime);
  FPower := Node.Sub_00896B1C('Power', FPower);
  FSleep := Node.Sub_00896B1C('Sleep', FSleep);
end;

{ 0x6CCA7C }
procedure TXLifeColor.Sub_006CCA7C(Node: TOSWParserStruct);
begin
  Node.Sub_008972DC('Ambient', FAmbient, 4);
  Node.Sub_008972DC('Diffuse', FDiffuse, 4);
  Node.Sub_008972DC('Emission', FEmission, 4);
  Node.Sub_008972DC('Specular', FSpecular, 4);
  Node.Sub_0089713C('AlphaChannel', FAlphaChannel);
  Node.Sub_008970B0('Shininess', FShininess);
  Node.Sub_00897600('TexOffset', FTexOffset, 3);
  Node.Sub_00897600('TexScale', FTexScale, 3);
  Node.Sub_008972DC('Color', FColor, 4);
  Node.Sub_0089713C('Time', FTime);
  Node.Sub_0089713C('Power', FPower);
  Node.Sub_0089713C('Sleep', FSleep);
end;

{ 0x6CCC24 }
constructor TXLifeColor.Create;
begin
  FAmbient := cClrGray20;
  FDiffuse := cClrGray80;
  FEmission := cClrBlack;
  FSpecular := cClrBlack;
  FAlphaChannel := 1.0;
  FShininess := 1;
  FTexOffset := cNullVector;
  FTexScale := cXYZVector;
  FColor := cColorWhite;
  FTime := 0;
  FPower := 1.0;
  FSleep := 0;
  inherited Create;
end;

{ 0x6CCCF8 }
procedure TXLifeColor.Sub_006CCCF8(Source: TXLifeColor);
begin
  if Source <> nil then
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

{ ============================================================ TXLifeColorEffect }

{ 0x6CCD78 }
procedure TXLifeColorEffect.Sub_006CCD78(Value: Boolean);
begin
  if Value <> FUseOwnerAlpha then
  begin
    FUseOwnerAlpha := Value;
    if not FUseOwnerAlpha then
      Sub_004CCB84(1);
  end;
end;

{ 0x6CCD98 }
procedure TXLifeColorEffect.WriteToFiler(Writer: TWriter);
var
  I: Integer;
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(1);
  Writer.WriteSingle(FDeltaTime);
  Writer.WriteSingle(FDeltaSleep);
  Writer.WriteInteger(FLifeColors.Count);
  for I := 0 to FLifeColors.Count - 1 do
    TXLifeColor(FLifeColors.List^[I]).Sub_006CC6E0(Writer);
  Writer.Write(FUseFlags, 2);
  Writer.Write(FFaceFlags, 1);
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
  Writer.Write(FTexScrollOffset, 12);
  Writer.Write(FTexScrollCurrent, 12);
  Writer.WriteSingle(FTexScrollTime);
  Writer.WriteSingle(FTexScrollDelta);
  Writer.WriteString(FOnStartReachedState);
  Writer.WriteString(FOnEndReachedState);
  Writer.WriteBoolean(FOnEndReachedDisable);
  Writer.WriteBoolean(FOnEndReachedFreeEffect);
  Writer.WriteBoolean(FOnEndReachedFreeOwner);
  Writer.WriteBoolean(FOnEndReachedInvisible);
  Writer.WriteString(FOnChangeReachedState);
  if FReachObject <> nil then
  begin
    Writer.WriteBoolean(FReachObject.FActive);
    Writer.WriteInteger(FReachObject.FUniqueID);
    Writer.WriteString(FReachObject.Sub_007C7E58);
    Writer.WriteString(FReachObject.Sub_007C7D48);
    if not FReachObject.FActive then
    begin
      Writer.WriteInteger(FReachObject.Sub_007CFD08.FUniqueID);
      Writer.WriteString(FReachObject.Sub_007CFD08.Sub_007C7E58);
      Writer.WriteString(FReachObject.Sub_007CFD08.Sub_007C7D48);
    end
    else
    begin
      Writer.WriteInteger(0);
      Writer.WriteString('');
      Writer.WriteString('');
    end;
  end
  else
  begin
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

{ 0x6CD054 }
procedure TXLifeColorEffect.ReadFromFiler(Reader: TReader);
var
  ArchiveVersion, I, N, UID, RootUID: Integer;
  IsParent: Boolean;
  PlayerName, CustomName, RootPlayerName, RootCustomName: AnsiString;
  Root: TXGameObject;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  FDeltaTime := Reader.ReadSingle;
  FDeltaSleep := Reader.ReadSingle;
  Sub_006D2B50;
  N := Reader.ReadInteger;
  for I := 0 to N - 1 do
    Sub_006D2B14.Sub_006CC784(Reader);
  Reader.Read(FUseFlags, 2);
  Reader.Read(FFaceFlags, 1);
  FShaderID := Reader.ReadInteger;
  FBlendingMode := TBlendingMode(Byte(Reader.ReadInteger));
  FFaceCulling := TFaceCulling(Byte(Reader.ReadInteger));
  FCurrIndex := Reader.ReadInteger;
  FEnable := Reader.ReadBoolean;
  FLoop := Reader.ReadBoolean;
  FLoopBackward := Reader.ReadBoolean;
  FBounceBackward := Reader.ReadBoolean;
  FZWrite := Reader.ReadBoolean;
  FZTest := Reader.ReadBoolean;
  Reader.Read(FTexScrollOffset, 12);
  Reader.Read(FTexScrollCurrent, 12);
  FTexScrollTime := Reader.ReadSingle;
  FTexScrollDelta := Reader.ReadSingle;
  FOnStartReachedState := Reader.ReadString;
  FOnEndReachedState := Reader.ReadString;
  FOnEndReachedDisable := Reader.ReadBoolean;
  FOnEndReachedFreeEffect := Reader.ReadBoolean;
  FOnEndReachedFreeOwner := Reader.ReadBoolean;
  FOnEndReachedInvisible := Reader.ReadBoolean;
  FOnChangeReachedState := Reader.ReadString;
  FReachObject := nil;
  IsParent := Reader.ReadBoolean;
  UID := Reader.ReadInteger;
  PlayerName := Reader.ReadString;
  CustomName := Reader.ReadString;
  RootUID := Reader.ReadInteger;
  RootPlayerName := Reader.ReadString;
  RootCustomName := Reader.ReadString;
  if (Sub_004CC5C8 <> nil) and (Sub_004CC5C8 is TXGameObject) then
  begin
    if IsParent then
    begin
      if UID > 0 then
        FReachObject := TXGameObject(GProject.Sub_00710238.Sub_00828528(UID))
      else if CustomName <> '' then
        FReachObject := TXGameObject(GProject.FPlayers.Sub_0078F998(PlayerName, CustomName));
    end
    else
    begin
      if RootUID > 0 then
        Root := TXGameObject(GProject.Sub_00710238.Sub_00828528(RootUID))
      else if RootCustomName <> '' then
        Root := TXGameObject(GProject.FPlayers.Sub_0078F998(RootPlayerName, RootCustomName))
      else
        Root := nil;
      if (Root <> nil) and (CustomName <> '') then
        FReachObject := Root.Sub_007CCD38(CustomName, True);
    end;
  end;
  F13C := nil;
  if ArchiveVersion > 0 then
    Sub_006CCD78(Reader.ReadBoolean);
end;

{ 0x6CD348.. 0x6CD548: the Use* flag accessors }
function TXLifeColorEffect.Sub_006CD348: Boolean; begin Result := (FUseFlags and $0001) <> 0; end;
procedure TXLifeColorEffect.Sub_006CD350(Value: Boolean);
begin if Value then FUseFlags := FUseFlags or $0001 else FUseFlags := FUseFlags and $FFFE; end;
function TXLifeColorEffect.Sub_006CD368: Boolean; begin Result := (FUseFlags and $0002) <> 0; end;
procedure TXLifeColorEffect.Sub_006CD370(Value: Boolean);
begin if Value then FUseFlags := FUseFlags or $0002 else FUseFlags := FUseFlags and $FFFD; end;
function TXLifeColorEffect.Sub_006CD388: Boolean; begin Result := (FUseFlags and $0004) <> 0; end;
procedure TXLifeColorEffect.Sub_006CD390(Value: Boolean);
begin if Value then FUseFlags := FUseFlags or $0004 else FUseFlags := FUseFlags and $FFFB; end;
function TXLifeColorEffect.Sub_006CD3A8: Boolean; begin Result := (FUseFlags and $0008) <> 0; end;
procedure TXLifeColorEffect.Sub_006CD3B0(Value: Boolean);
begin if Value then FUseFlags := FUseFlags or $0008 else FUseFlags := FUseFlags and $FFF7; end;
function TXLifeColorEffect.Sub_006CD3C8: Boolean; begin Result := (FUseFlags and $0010) <> 0; end;
procedure TXLifeColorEffect.Sub_006CD3D0(Value: Boolean);
begin if Value then FUseFlags := FUseFlags or $0010 else FUseFlags := FUseFlags and $FFEF; end;
function TXLifeColorEffect.Sub_006CD3E8: Boolean; begin Result := (FUseFlags and $0020) <> 0; end;
procedure TXLifeColorEffect.Sub_006CD3F0(Value: Boolean);
begin if Value then FUseFlags := FUseFlags or $0020 else FUseFlags := FUseFlags and $FFDF; end;
function TXLifeColorEffect.Sub_006CD408: Boolean; begin Result := (FUseFlags and $0040) <> 0; end;
procedure TXLifeColorEffect.Sub_006CD410(Value: Boolean);
begin if Value then FUseFlags := FUseFlags or $0040 else FUseFlags := FUseFlags and $FFBF; end;
function TXLifeColorEffect.Sub_006CD428: Boolean; begin Result := (FUseFlags and $0080) <> 0; end;
procedure TXLifeColorEffect.Sub_006CD430(Value: Boolean);
begin if Value then FUseFlags := FUseFlags or $0080 else FUseFlags := FUseFlags and $FF7F; end;
function TXLifeColorEffect.Sub_006CD448: Boolean; begin Result := (FUseFlags and $0100) <> 0; end;
procedure TXLifeColorEffect.Sub_006CD450(Value: Boolean);
begin if Value then FUseFlags := FUseFlags or $0100 else FUseFlags := FUseFlags and $FEFF; end;
function TXLifeColorEffect.Sub_006CD468: Boolean; begin Result := (FUseFlags and $0800) <> 0; end;
procedure TXLifeColorEffect.Sub_006CD470(Value: Boolean);
begin if Value then FUseFlags := FUseFlags or $0800 else FUseFlags := FUseFlags and $F7FF; end;
function TXLifeColorEffect.Sub_006CD488: Boolean; begin Result := (FUseFlags and $1000) <> 0; end;
procedure TXLifeColorEffect.Sub_006CD490(Value: Boolean);
begin if Value then FUseFlags := FUseFlags or $1000 else FUseFlags := FUseFlags and $EFFF; end;
function TXLifeColorEffect.Sub_006CD4A8: Boolean; begin Result := (FUseFlags and $2000) <> 0; end;
procedure TXLifeColorEffect.Sub_006CD4B0(Value: Boolean);
begin if Value then FUseFlags := FUseFlags or $2000 else FUseFlags := FUseFlags and $DFFF; end;
function TXLifeColorEffect.Sub_006CD4C8: Boolean; begin Result := (FFaceFlags and $01) <> 0; end;
procedure TXLifeColorEffect.Sub_006CD4D0(Value: Boolean);
begin if Value then FFaceFlags := FFaceFlags or $01 else FFaceFlags := FFaceFlags and $FE; end;
function TXLifeColorEffect.Sub_006CD4E4: Boolean; begin Result := (FFaceFlags and $02) <> 0; end;
procedure TXLifeColorEffect.Sub_006CD4EC(Value: Boolean);
begin if Value then FFaceFlags := FFaceFlags or $02 else FFaceFlags := FFaceFlags and $FD; end;
function TXLifeColorEffect.Sub_006CD500: Boolean; begin Result := (FUseFlags and $0200) <> 0; end;
procedure TXLifeColorEffect.Sub_006CD508(Value: Boolean);
begin if Value then FUseFlags := FUseFlags or $0200 else FUseFlags := FUseFlags and $FDFF; end;
function TXLifeColorEffect.Sub_006CD520: Boolean; begin Result := (FUseFlags and $0400) <> 0; end;
procedure TXLifeColorEffect.Sub_006CD528(Value: Boolean);
begin if Value then FUseFlags := FUseFlags or $0400 else FUseFlags := FUseFlags and $FBFF; end;
function TXLifeColorEffect.Sub_006CD540: Boolean; begin Result := (FUseFlags and $4000) <> 0; end;
procedure TXLifeColorEffect.Sub_006CD548(Value: Boolean);
begin if Value then FUseFlags := FUseFlags or $4000 else FUseFlags := FUseFlags and $BFFF; end;

{ 0x6CD560 }
procedure TXLifeColorEffect.Sub_006CD560;
var
  Old: Integer;
  T: TXGameObject;
begin
  Old := FCurrIndex;
  FCurrIndex := Sub_006CD6BC;
  if (Sub_006D2B5C > 1) and FLoop then
  begin
    if FLoopBackward then
      FBounceBackward := not FBounceBackward;
    if FBounceBackward and (FCurrIndex = 0) then
      FCurrIndex := Sub_006D2B5C - 1
    else if not FBounceBackward and (Sub_006D2B5C - 1 = FCurrIndex) then
      FCurrIndex := 0;
  end;
  if Old <> FCurrIndex then
  begin
    T := nil;
    if FReachObject <> nil then
      T := FReachObject
    else if (Sub_004CC5C8 <> nil) and (Sub_004CC5C8 is TXGameObject) then
      T := TXGameObject(Sub_004CC5C8);
    if T <> nil then
    begin
      if FOnChangeReachedState <> '' then
        T.Sub_007CA310(FOnChangeReachedState);
      if (FCurrIndex = 0) and (FOnStartReachedState <> '') then
        T.Sub_007CA310(FOnStartReachedState)
      else if (Sub_006D2B5C - 1 = FCurrIndex) and (FOnEndReachedState <> '') then
        T.Sub_007CA310(FOnEndReachedState);
    end;
    if Sub_006D2B5C - 1 = FCurrIndex then
    begin
      if FOnEndReachedDisable then
        FEnable := False;
      if FOnEndReachedInvisible then
        Sub_004CC5C8.SetVisible(False);
      if GProject <> nil then
      begin
        if FOnEndReachedFreeEffect then
          GProject.Sub_00710238.QueueFree(Self);
        if FOnEndReachedFreeOwner then
          GProject.Sub_00710238.QueueFree(Sub_004CC5C8);
      end;
    end;
  end;
end;

{ 0x6CD6BC }
function TXLifeColorEffect.Sub_006CD6BC: Integer;
begin
  if Sub_006D2B5C = 1 then
    Result := 0
  else if Sub_006D2B5C > 1 then
  begin
    if FBounceBackward then
      Result := FCurrIndex - 1
    else
      Result := FCurrIndex + 1;
    Result := Sub_004A6E54(Result, 0, Sub_006D2B5C - 1);
  end
  else
    Result := -1;
end;

{ 0x6CD708 }
function TXLifeColorEffect.Sub_006CD708: TXLifeColor;
var
  I: Integer;
begin
  I := Sub_004A6E54(FCurrIndex, 0, Sub_006D2B5C - 1);
  if (I >= 0) and (I < Sub_006D2B5C) then
    Result := TXLifeColor(FLifeColors.List^[I])
  else
    Result := nil;
end;

{ 0x6CD744 }
function TXLifeColorEffect.Sub_006CD744: TXLifeColor;
var
  I: Integer;
begin
  I := Sub_006CD6BC;
  if (I >= 0) and (I < Sub_006D2B5C) then
    Result := TXLifeColor(FLifeColors.List^[I])
  else
    Result := nil;
end;

{ 0x6CD774.. 0x6CDBE4: current / next key values (the current getters prefer the current key, the next getters
  the next key; white, 1, 0 or the null vector when there is no key) }
function TXLifeColorEffect.Sub_006CD774: TVector;
var A, B: TXLifeColor;
begin
  A := Sub_006CD708; B := Sub_006CD744;
  if A <> nil then Result := A.FColor else if B <> nil then Result := B.FColor else Result := cColorWhite;
end;

function TXLifeColorEffect.Sub_006CD7B4: TVector;
var A, B: TXLifeColor;
begin
  A := Sub_006CD708; B := Sub_006CD744;
  if B <> nil then Result := B.FColor else if A <> nil then Result := A.FColor else Result := cColorWhite;
end;

function TXLifeColorEffect.Sub_006CD7F4: TVector;
var A, B: TXLifeColor;
begin
  A := Sub_006CD708; B := Sub_006CD744;
  if A <> nil then Result := A.FAmbient else if B <> nil then Result := B.FAmbient else Result := cColorWhite;
end;

function TXLifeColorEffect.Sub_006CD834: TVector;
var A, B: TXLifeColor;
begin
  A := Sub_006CD708; B := Sub_006CD744;
  if B <> nil then Result := B.FAmbient else if A <> nil then Result := A.FAmbient else Result := cColorWhite;
end;

function TXLifeColorEffect.Sub_006CD874: TVector;
var A, B: TXLifeColor;
begin
  A := Sub_006CD708; B := Sub_006CD744;
  if A <> nil then Result := A.FDiffuse else if B <> nil then Result := B.FDiffuse else Result := cColorWhite;
end;

function TXLifeColorEffect.Sub_006CD8B4: TVector;
var A, B: TXLifeColor;
begin
  A := Sub_006CD708; B := Sub_006CD744;
  if B <> nil then Result := B.FDiffuse else if A <> nil then Result := A.FDiffuse else Result := cColorWhite;
end;

function TXLifeColorEffect.Sub_006CD8F4: TVector;
var A, B: TXLifeColor;
begin
  A := Sub_006CD708; B := Sub_006CD744;
  if A <> nil then Result := A.FEmission else if B <> nil then Result := B.FEmission else Result := cColorWhite;
end;

function TXLifeColorEffect.Sub_006CD934: TVector;
var A, B: TXLifeColor;
begin
  A := Sub_006CD708; B := Sub_006CD744;
  if B <> nil then Result := B.FEmission else if A <> nil then Result := A.FEmission else Result := cColorWhite;
end;

function TXLifeColorEffect.Sub_006CD974: TVector;
var A, B: TXLifeColor;
begin
  A := Sub_006CD708; B := Sub_006CD744;
  if A <> nil then Result := A.FSpecular else if B <> nil then Result := B.FSpecular else Result := cColorWhite;
end;

function TXLifeColorEffect.Sub_006CD9B4: TVector;
var A, B: TXLifeColor;
begin
  A := Sub_006CD708; B := Sub_006CD744;
  if B <> nil then Result := B.FSpecular else if A <> nil then Result := A.FSpecular else Result := cColorWhite;
end;

function TXLifeColorEffect.Sub_006CD9F4: Single;
var A, B: TXLifeColor;
begin
  A := Sub_006CD708; B := Sub_006CD744;
  if A <> nil then Result := A.FAlphaChannel else if B <> nil then Result := B.FAlphaChannel else Result := 1;
end;

function TXLifeColorEffect.Sub_006CDA30: Single;
var A, B: TXLifeColor;
begin
  A := Sub_006CD708; B := Sub_006CD744;
  if B <> nil then Result := B.FAlphaChannel else if A <> nil then Result := A.FAlphaChannel else Result := 1;
end;

function TXLifeColorEffect.Sub_006CDA6C: Integer;
var A, B: TXLifeColor;
begin
  A := Sub_006CD708; B := Sub_006CD744;
  if A <> nil then Result := A.FShininess else if B <> nil then Result := B.FShininess else Result := 0;
end;

function TXLifeColorEffect.Sub_006CDA98: Integer;
var A, B: TXLifeColor;
begin
  A := Sub_006CD708; B := Sub_006CD744;
  if B <> nil then Result := B.FShininess else if A <> nil then Result := A.FShininess else Result := 0;
end;

function TXLifeColorEffect.Sub_006CDAC4: TAffineVector;
var A, B: TXLifeColor;
begin
  A := Sub_006CD708; B := Sub_006CD744;
  if A <> nil then Result := A.FTexOffset else if B <> nil then Result := B.FTexOffset else Result := cNullVector;
end;

function TXLifeColorEffect.Sub_006CDB24: TAffineVector;
var A, B: TXLifeColor;
begin
  A := Sub_006CD708; B := Sub_006CD744;
  if B <> nil then Result := B.FTexOffset else if A <> nil then Result := A.FTexOffset else Result := cNullVector;
end;

function TXLifeColorEffect.Sub_006CDB84: TAffineVector;
var A, B: TXLifeColor;
begin
  A := Sub_006CD708; B := Sub_006CD744;
  if A <> nil then Result := A.FTexScale else if B <> nil then Result := B.FTexScale else Result := cNullVector;
end;

function TXLifeColorEffect.Sub_006CDBE4: TAffineVector;
var A, B: TXLifeColor;
begin
  A := Sub_006CD708; B := Sub_006CD744;
  if B <> nil then Result := B.FTexScale else if A <> nil then Result := A.FTexScale else Result := cNullVector;
end;

{ 0x6CDC44 }
procedure TXLifeColorEffect.Sub_006CDC44(Callback: TNotifyEvent);
var
  N: Integer;
begin
  N := Length(FCallbacks);
  SetLength(FCallbacks, N + 1);
  FCallbacks[N] := Callback;
end;

{ 0x6CDC90 }
procedure TXLifeColorEffect.Sub_006CDC90(Callback: TNotifyEvent);
var
  I, J, N: Integer;
  Key, Item: TMethod;
begin
  Key := TMethod(Callback);
  N := Length(FCallbacks);
  for I := 0 to N - 1 do
  begin
    Item := TMethod(FCallbacks[I]);
    if CompareMem(@Item, @Key, 8) then
    begin
      for J := I + 1 to N - 1 do
        FCallbacks[J - 1] := FCallbacks[J];
      SetLength(FCallbacks, N - 1);
      Break;
    end;
  end;
end;

{ 0x6CDD50 }
procedure TXLifeColorEffect.Sub_006CDD50;
begin
  while Length(FCallbacks) > 0 do
  begin
    FCallbacks[High(FCallbacks)](Self);
    SetLength(FCallbacks, Length(FCallbacks) - 1);
  end;
end;

{ PORT: the reached object (OnReachedObject, +64) is a game object given by the scripts; its states are set when the
  colour index changes (0x6CD560); the game does not forget it when it is destroyed, so a destroyed one was called
  from freed memory (the original's heap kept the old contents). Every destroyed scene object is forgotten by every
  life colour effect (OSWScene.PortAddSceneObjectDestroyedHook); the effect then sets the states of its owner, as
  without a reached object. }
var
  PortLifeColorEffects: TList = nil;

procedure PortLifeColorForget(Obj: TObject);
var
  I: Integer;
begin
  if PortLifeColorEffects <> nil then
    for I := 0 to PortLifeColorEffects.Count - 1 do
      if Pointer(TXLifeColorEffect(PortLifeColorEffects[I]).FReachObject) = Pointer(Obj) then
        TXLifeColorEffect(PortLifeColorEffects[I]).FReachObject := nil;
end;

{ 0x6CDDAC: the fields are set before the inherited constructor runs }
constructor TXLifeColorEffect.Create(AOwner: TOSWCollection);
begin
  if PortLifeColorEffects = nil then
  begin
    PortLifeColorEffects := TList.Create;
    PortAddSceneObjectDestroyedHook(PortLifeColorForget);
  end;
  PortLifeColorEffects.Add(Self);
  FDeltaTime := 0;
  FDeltaSleep := 0;
  FLifeColors := TPersistentObjectList.Create;
  FUseFlags := $2006;
  FFaceFlags := $03;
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
  FTexScrollOffset := cNullVector;
  FTexScrollCurrent := cNullVector;
  FTexScrollTime := 0;
  FTexScrollDelta := 0;
  FOnStartReachedState := '';
  FOnEndReachedState := '';
  FOnEndReachedDisable := False;
  FOnEndReachedFreeEffect := False;
  FOnEndReachedFreeOwner := False;
  FOnEndReachedInvisible := False;
  FOnChangeReachedState := '';
  FReachObject := nil;
  FSavedZWrite := False;
  FSavedZTest := False;
  FSavedColorMaterial := False;
  FSavedFog := False;
  FSavedBlend := False;
  FSavedCull := False;
  FSavedAlphaTest := False;
  FSavedBlendSrc := bfOne;
  FSavedBlendDst := bfZero;
  FSavedAlphaFunc := cfAlways;
  FSavedColorAlphaFunc := cfAlways;
  FSavedDiffuseAlphaFunc := cfAlways;
  FSavedChannelAlphaFunc := cfAlways;
  FSavedColorMode := 0;
  FSavedColorFace := 0;
  FSavedColor := cColorWhite;
  FSavedAlphaRef := 0;
  FSavedColorAlphaRef := 0;
  FSavedDiffuseAlphaRef := 0;
  FSavedChannelAlphaRef := 0;
  FApplied := False;
  FillChar(FSavedFrontEmission, 128, 0);
  FillChar(FSavedFrontShininess, 8, 0);
  FSavedShader := nil;
  FSavedShaderTarget := TXShaderTarget(1);
  FSavedShaderID := -1;
  F13C := nil;
  FUseOwnerAlpha := True;
  inherited Create(AOwner);
end;

{ 0x6CDF74 }
destructor TXLifeColorEffect.Destroy;
begin
  if PortLifeColorEffects <> nil then
    PortLifeColorEffects.Remove(Self);
  Sub_006D2B50;
  FLifeColors.Free;
  Sub_004CC724;
  FCallbacks := nil;
  inherited Destroy;
end;

{ 0x6CDFC0 }
procedure TXLifeColorEffect.Sub_004CC5F8(const ProgressTime: TProgressTimes);
var
  Ok: Boolean;
  A, B: TXLifeColor;
begin
  if not FEnable then
    Exit;
  if Sub_006D2B5C > 0 then
  begin
    A := Sub_006CD708;
    B := Sub_006CD744;
    Ok := (Sub_006D2B5C > 1) and (A <> nil) and (B <> nil) and (B <> A);
    if FDeltaTime < 1 then
    begin
      if Ok and (A.FTime > 0) then
        FDeltaTime := Sub_00872CE4.GetCurrentIntervalFactor * ProgressTime.deltaTime / A.FTime + FDeltaTime
      else
        FDeltaTime := 1;
    end;
    if FDeltaTime >= 1 then
    begin
      if Ok and (A.FSleep > 0) then
        FDeltaSleep := Sub_00872CE4.GetCurrentIntervalFactor * ProgressTime.deltaTime / A.FSleep + FDeltaSleep
      else
        FDeltaSleep := 1;
      if FDeltaSleep >= 1 then
      begin
        Sub_006CD560;
        FDeltaTime := 0;
        FDeltaSleep := 0;
      end;
    end;
  end;
  if not Sub_004A3858(cNullVector, FTexScrollOffset) then
  begin
    if FTexScrollTime > 0 then
      FTexScrollDelta := Sub_00872CE4.GetCurrentIntervalFactor * ProgressTime.deltaTime / FTexScrollTime + FTexScrollDelta
    else
      FTexScrollDelta := 1;
    if FTexScrollDelta >= 1 then
    begin
      FTexScrollCurrent := Sub_004A2338(FTexScrollCurrent, FTexScrollOffset);
      FTexScrollCurrent := Sub_004A6A20(FTexScrollCurrent);
      FTexScrollDelta := 0;
    end;
  end;
end;

{ 0x6CE164 }
procedure TXLifeColorEffect.Assign(Source: TPersistent);
var
  S: TXLifeColorEffect;
  I: Integer;
begin
  if Source is TXLifeColorEffect then
  begin
    S := TXLifeColorEffect(Source);
    FDeltaTime := S.FDeltaTime;
    FDeltaSleep := S.FDeltaSleep;
    Sub_006D2B50;
    for I := 0 to S.Sub_006D2B5C - 1 do
      Sub_006D2B14.Sub_006CCCF8(S.Sub_006D2AF0(I));
    FUseFlags := S.FUseFlags;
    FFaceFlags := S.FFaceFlags;
    FShaderID := S.FShaderID;
    FBlendingMode := S.FBlendingMode;
    FFaceCulling := S.FFaceCulling;
    FCurrIndex := S.FCurrIndex;
    FEnable := S.FEnable;
    FLoop := S.FLoop;
    FLoopBackward := S.FLoopBackward;
    FBounceBackward := S.FBounceBackward;
    FZWrite := S.FZWrite;
    FZTest := S.FZTest;
    FTexScrollOffset := S.FTexScrollOffset;
    FTexScrollCurrent := S.FTexScrollCurrent;
    FTexScrollTime := S.FTexScrollTime;
    FTexScrollDelta := S.FTexScrollDelta;
    FOnStartReachedState := S.FOnStartReachedState;
    FOnEndReachedState := S.FOnEndReachedState;
    FOnEndReachedDisable := S.FOnEndReachedDisable;
    FOnEndReachedFreeEffect := S.FOnEndReachedFreeEffect;
    FOnEndReachedFreeOwner := S.FOnEndReachedFreeOwner;
    FOnEndReachedInvisible := S.FOnEndReachedInvisible;
    FOnChangeReachedState := S.FOnChangeReachedState;
    FReachObject := S.FReachObject;
    FSavedZWrite := S.FSavedZWrite;
    FSavedZTest := S.FSavedZTest;
    FSavedColorMaterial := S.FSavedColorMaterial;
    FSavedFog := S.FSavedFog;
    FSavedBlend := S.FSavedBlend;
    FSavedCull := S.FSavedCull;
    FSavedAlphaTest := S.FSavedAlphaTest;
    FSavedBlendSrc := S.FSavedBlendSrc;
    FSavedBlendDst := S.FSavedBlendDst;
    FSavedAlphaFunc := S.FSavedAlphaFunc;
    FSavedColorAlphaFunc := S.FSavedColorAlphaFunc;
    FSavedDiffuseAlphaFunc := S.FSavedDiffuseAlphaFunc;
    FSavedChannelAlphaFunc := S.FSavedChannelAlphaFunc;
    FSavedColorMode := S.FSavedColorMode;
    FSavedColorFace := S.FSavedColorFace;
    FSavedColor := S.FSavedColor;
    FSavedAlphaRef := S.FSavedAlphaRef;
    FSavedColorAlphaRef := S.FSavedColorAlphaRef;
    FSavedDiffuseAlphaRef := S.FSavedDiffuseAlphaRef;
    FSavedChannelAlphaRef := S.FSavedChannelAlphaRef;
    FApplied := S.FApplied;
    Move(S.FSavedFrontEmission, FSavedFrontEmission, 128);
    FSavedFrontShininess := S.FSavedFrontShininess;
    FSavedBackShininess := S.FSavedBackShininess;
    FSavedShader := S.FSavedShader;
    FSavedShaderTarget := S.FSavedShaderTarget;
    FSavedShaderID := S.FSavedShaderID;
    Sub_006CCD78(S.FUseOwnerAlpha);
  end;
  inherited Assign(Source);
end;

{ 0x6CE3A0 }
class function TXLifeColorEffect.FriendlyName: AnsiString;
begin
  Result := 'LifeColorEffect';
end;

{ 0x6CE3CC }
class function TXLifeColorEffect.FriendlyDescription: AnsiString;
begin
  Result := 'Life Color';
end;

{ 0x6CE3F4 }
class function TXLifeColorEffect.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x6CE3F8 }
procedure TXLifeColorEffect.Sub_004CC784(const AName: AnsiString; Value: Boolean);
begin
  if SameText(AName, 'UseAmbient') then Sub_006CD350(Value)
  else if SameText(AName, 'UseDiffuse') then Sub_006CD370(Value)
  else if SameText(AName, 'UseEmission') then Sub_006CD390(Value)
  else if SameText(AName, 'UseSpecular') then Sub_006CD3B0(Value)
  else if SameText(AName, 'UseAlphaChannel') then Sub_006CD3D0(Value)
  else if SameText(AName, 'UseShininess') then Sub_006CD3F0(Value)
  else if SameText(AName, 'UseTexOffset') then Sub_006CD410(Value)
  else if SameText(AName, 'UseTexScale') then Sub_006CD430(Value)
  else if SameText(AName, 'UseShaderID') then Sub_006CD450(Value)
  else if SameText(AName, 'UseBlendMode') then Sub_006CD470(Value)
  else if SameText(AName, 'UseColor') then Sub_006CD490(Value)
  else if SameText(AName, 'UseJustColorIfNoLight') then Sub_006CD4B0(Value)
  else if SameText(AName, 'UseFrontFace') then Sub_006CD4D0(Value)
  else if SameText(AName, 'UseBackFace') then Sub_006CD4EC(Value)
  else if SameText(AName, 'UseIgnoreFog') then Sub_006CD508(Value)
  else if SameText(AName, 'UseNoLighting') then Sub_006CD528(Value)
  else if SameText(AName, 'UseCullFace') then Sub_006CD548(Value)
  else if SameText(AName, 'Enable') then FEnable := Value
  else if SameText(AName, 'Loop') then FLoop := Value
  else if SameText(AName, 'LoopBackward') then FLoopBackward := Value
  else if SameText(AName, 'BounceBackward') then FBounceBackward := Value
  else if SameText(AName, 'ZWrite') then FZWrite := Value
  else if SameText(AName, 'ZTest') then FZTest := Value
  else if SameText(AName, 'RenderDeferred') or SameText(AName, 'Deferred') then Sub_004CC92C(Value)
  else if SameText(AName, 'OnEndReachedDisable') then FOnEndReachedDisable := Value
  else if SameText(AName, 'OnEndReachedFreeEffect') then FOnEndReachedFreeEffect := Value
  else if SameText(AName, 'OnEndReachedFreeOwner') then FOnEndReachedFreeOwner := Value
  else if SameText(AName, 'OnEndReachedInvisible') then FOnEndReachedInvisible := Value
  else if SameText(AName, 'UseOwnerAlpha') then Sub_006CCD78(Value);
end;

{ 0x6CE9D8 }
procedure TXLifeColorEffect.Sub_004CC790(const AName: AnsiString; Value: Integer);
var
  Base, Extra: AnsiString;
  I: Integer;
  C: TXLifeColor;
begin
  if SameText(AName, 'Delete') then Sub_006D2B38(Value)
  else if SameText(AName, 'ShaderID') then FShaderID := Value
  else if SameText(AName, 'BlendingMode') then FBlendingMode := TBlendingMode(Byte(Value))
  else if SameText(AName, 'FaceCulling') then FFaceCulling := TFaceCulling(Byte(Value))
  else if SameText(AName, 'CurrIndex') then FCurrIndex := Value
  else if SameText(AName, 'OnReachedObject') then FReachObject := TXGameObject(PtrInt(Value))
  else
  begin
    I := OSWUtils.Sub_0089B208(AName, Base, Extra);
    if (I >= 0) and (I < Sub_006D2B5C) then
    begin
      C := Sub_006D2AF0(I);
      if C <> nil then
        if SameText(Base, 'Shininess') then
          C.FShininess := Value;
    end;
  end;
end;

{ 0x6CEB84 }
procedure TXLifeColorEffect.Sub_004CC788(const AName: AnsiString; Value: Single);
var
  Base, Extra: AnsiString;
  I: Integer;
  C: TXLifeColor;
begin
  if SameText(AName, 'DeltaTime') then FDeltaTime := Value
  else if SameText(AName, 'DeltaSleep') then FDeltaSleep := Value
  else if SameText(AName, 'TexScrollTime') then FTexScrollTime := Value
  else if SameText(AName, 'TexScrollDelta') then FTexScrollDelta := Value
  else
  begin
    I := OSWUtils.Sub_0089B208(AName, Base, Extra);
    if (I >= 0) and (I < Sub_006D2B5C) then
    begin
      C := Sub_006D2AF0(I);
      if C <> nil then
      begin
        if SameText(Base, 'AlphaChannel') then C.FAlphaChannel := Value
        else if SameText(Base, 'Time') then C.FTime := Value
        else if SameText(Base, 'Power') then C.FPower := Value
        else if SameText(Base, 'Sleep') then C.FSleep := Value;
      end;
    end;
  end;
end;

{ 0x6CED64 }
procedure TXLifeColorEffect.Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single);
var
  Base, Extra: AnsiString;
  I: Integer;
  C: TXLifeColor;
begin
  if SameText(AName, 'CurrColor') and (Sub_006CD708 <> nil) then
    Sub_004A225C(Sub_006CD708.FColor, X, Y, Z, W)
  else if SameText(AName, 'NextColor') and (Sub_006CD744 <> nil) then
    Sub_004A225C(Sub_006CD744.FColor, X, Y, Z, W)
  else
  begin
    I := OSWUtils.Sub_0089B208(AName, Base, Extra);
    if (I >= 0) and (I < Sub_006D2B5C) then
    begin
      C := Sub_006D2AF0(I);
      if C <> nil then
      begin
        if SameText(Base, 'Ambient') then Sub_004A225C(C.FAmbient, X, Y, Z, W)
        else if SameText(Base, 'Diffuse') then Sub_004A225C(C.FDiffuse, X, Y, Z, W)
        else if SameText(Base, 'Emission') then Sub_004A225C(C.FEmission, X, Y, Z, W)
        else if SameText(Base, 'Specular') then Sub_004A225C(C.FSpecular, X, Y, Z, W)
        else if SameText(Base, 'Color') then Sub_004A225C(C.FColor, X, Y, Z, W);
      end;
    end;
  end;
end;

{ 0x6CEF9C }
procedure TXLifeColorEffect.Sub_004CC7C4(const AName: AnsiString; X, Y, Z: Single);
var
  Base, Extra: AnsiString;
  I: Integer;
  C: TXLifeColor;
begin
  if SameText(AName, 'TexScrollOffset') then
    Sub_004A2188(FTexScrollOffset, X, Y, Z)
  else if SameText(AName, 'TexScrollCurrent') then
    Sub_004A2188(FTexScrollCurrent, X, Y, Z)
  else
  begin
    I := OSWUtils.Sub_0089B208(AName, Base, Extra);
    if (I >= 0) and (I < Sub_006D2B5C) then
    begin
      C := Sub_006D2AF0(I);
      if C <> nil then
      begin
        if SameText(Base, 'TexOffset') then Sub_004A2188(C.FTexOffset, X, Y, Z)
        else if SameText(Base, 'TexScale') then Sub_004A2188(C.FTexScale, X, Y, Z);
      end;
    end;
  end;
end;

{ 0x6CF0FC }
procedure TXLifeColorEffect.Sub_004CC794(const AName: AnsiString; const Value: AnsiString);
var
  Base, Extra: AnsiString;
  I: Integer;
begin
  if SameText(AName, 'Name') then SetName(Value)
  else if SameText(AName, 'OnStartReachedState') then FOnStartReachedState := Value
  else if SameText(AName, 'OnEndReachedState') then FOnEndReachedState := Value
  else if SameText(AName, 'OnChangeReachedState') then FOnChangeReachedState := Value
  else if SameText(AName, 'Add') then Sub_006D2B14
  else if SameText(AName, 'Clear') then Sub_006D2B50
  else
  begin
    I := OSWUtils.Sub_0089B208(AName, Base, Extra);
    if (I >= 0) and (I < Sub_006D2B5C) then
      if SameText(Base, 'Delete') then
        Sub_006D2B38(I);
  end;
end;

{ 0x6CF2C8 }
function TXLifeColorEffect.Sub_004CC728(const AName: AnsiString): Boolean;
begin
  if SameText(AName, 'UseAmbient') then Result := Sub_006CD348
  else if SameText(AName, 'UseDiffuse') then Result := Sub_006CD368
  else if SameText(AName, 'UseEmission') then Result := Sub_006CD388
  else if SameText(AName, 'UseSpecular') then Result := Sub_006CD3A8
  else if SameText(AName, 'UseAlphaChannel') then Result := Sub_006CD3C8
  else if SameText(AName, 'UseShininess') then Result := Sub_006CD3E8
  else if SameText(AName, 'UseTexOffset') then Result := Sub_006CD408
  else if SameText(AName, 'UseTexScale') then Result := Sub_006CD428
  else if SameText(AName, 'UseShaderID') then Result := Sub_006CD448
  else if SameText(AName, 'UseBlendMode') then Result := Sub_006CD468
  else if SameText(AName, 'UseColor') then Result := Sub_006CD488
  else if SameText(AName, 'UseJustColorIfNoLight') then Result := Sub_006CD4A8
  else if SameText(AName, 'UseFrontFace') then Result := Sub_006CD4C8
  else if SameText(AName, 'UseBackFace') then Result := Sub_006CD4E4
  else if SameText(AName, 'UseIgnoreFog') then Result := Sub_006CD500
  else if SameText(AName, 'UseNoLighting') then Result := Sub_006CD520
  else if SameText(AName, 'UseCullFace') then Result := Sub_006CD540
  else if SameText(AName, 'Enable') then Result := FEnable
  else if SameText(AName, 'Loop') then Result := FLoop
  else if SameText(AName, 'LoopBackward') then Result := FLoopBackward
  else if SameText(AName, 'BounceBackward') then Result := FBounceBackward
  else if SameText(AName, 'ZWrite') then Result := FZWrite
  else if SameText(AName, 'ZTest') then Result := FZTest
  else if SameText(AName, 'RenderDeferred') or SameText(AName, 'Deferred') then Result := Deferred
  else if SameText(AName, 'OnEndReachedDisable') then Result := FOnEndReachedDisable
  else if SameText(AName, 'OnEndReachedFreeEffect') then Result := FOnEndReachedFreeEffect
  else if SameText(AName, 'OnEndReachedFreeOwner') then Result := FOnEndReachedFreeOwner
  else if SameText(AName, 'OnEndReachedInvisible') then Result := FOnEndReachedInvisible
  else if SameText(AName, 'UseOwnerAlpha') then Result := FUseOwnerAlpha
  else Result := False;
end;

{ 0x6CF87C }
function TXLifeColorEffect.Sub_004CC738(const AName: AnsiString): Integer;
var
  Base, Extra: AnsiString;
  I: Integer;
  C: TXLifeColor;
begin
  Result := 0;
  if SameText(AName, 'Count') then Result := Sub_006D2B5C
  else if SameText(AName, 'ShaderID') then Result := FShaderID
  else if SameText(AName, 'BlendingMode') then Result := Ord(FBlendingMode)
  else if SameText(AName, 'FaceCulling') then Result := Ord(FFaceCulling)
  else if SameText(AName, 'CurrIndex') then Result := FCurrIndex
  else if SameText(AName, 'NextIndex') then Result := Sub_006CD6BC
  else if SameText(AName, 'OnReachedObject') then Result := Integer(PtrInt(FReachObject))
  else
  begin
    I := OSWUtils.Sub_0089B208(AName, Base, Extra);
    if (I >= 0) and (I < Sub_006D2B5C) then
    begin
      C := Sub_006D2AF0(I);
      if C <> nil then
        if SameText(Base, 'Shininess') then
          Result := C.FShininess;
    end;
  end;
end;

{ 0x6CFA58 }
function TXLifeColorEffect.Sub_004CC72C(const AName: AnsiString): Single;
var
  Base, Extra: AnsiString;
  I: Integer;
  C: TXLifeColor;
begin
  Result := 0;
  if SameText(AName, 'DeltaTime') then Result := FDeltaTime
  else if SameText(AName, 'DeltaSleep') then Result := FDeltaSleep
  else if SameText(AName, 'TexScrollTime') then Result := FTexScrollTime
  else if SameText(AName, 'TexScrollDelta') then Result := FTexScrollDelta
  else
  begin
    I := OSWUtils.Sub_0089B208(AName, Base, Extra);
    if (I >= 0) and (I < Sub_006D2B5C) then
    begin
      C := Sub_006D2AF0(I);
      if C <> nil then
      begin
        if SameText(Base, 'AlphaChannel') then Result := C.FAlphaChannel
        else if SameText(Base, 'Time') then Result := C.FTime
        else if SameText(Base, 'Power') then Result := C.FPower
        else if SameText(Base, 'Sleep') then Result := C.FSleep;
      end;
    end;
  end;
end;

{ 0x6CFC40 }
procedure TXLifeColorEffect.Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single);
var
  Base, Extra: AnsiString;
  I: Integer;
  C: TXLifeColor;
begin
  X := 0;
  Y := 0;
  Z := 0;
  W := 0;
  if SameText(AName, 'CurrColor') and (Sub_006CD708 <> nil) then
  begin
    X := Sub_006CD708.FColor[0]; Y := Sub_006CD708.FColor[1];
    Z := Sub_006CD708.FColor[2]; W := Sub_006CD708.FColor[3];
  end
  else if SameText(AName, 'NextColor') and (Sub_006CD744 <> nil) then
  begin
    X := Sub_006CD744.FColor[0]; Y := Sub_006CD744.FColor[1];
    Z := Sub_006CD744.FColor[2]; W := Sub_006CD744.FColor[3];
  end
  else
  begin
    I := OSWUtils.Sub_0089B208(AName, Base, Extra);
    if (I >= 0) and (I < Sub_006D2B5C) then
    begin
      C := Sub_006D2AF0(I);
      if C <> nil then
      begin
        if SameText(Base, 'Ambient') then
        begin X := C.FAmbient[0]; Y := C.FAmbient[1]; Z := C.FAmbient[2]; W := C.FAmbient[3]; end
        else if SameText(Base, 'Diffuse') then
        begin X := C.FDiffuse[0]; Y := C.FDiffuse[1]; Z := C.FDiffuse[2]; W := C.FDiffuse[3]; end
        else if SameText(Base, 'Emission') then
        begin X := C.FEmission[0]; Y := C.FEmission[1]; Z := C.FEmission[2]; W := C.FEmission[3]; end
        else if SameText(Base, 'Specular') then
        begin X := C.FSpecular[0]; Y := C.FSpecular[1]; Z := C.FSpecular[2]; W := C.FSpecular[3]; end
        else if SameText(Base, 'Color') then
        begin X := C.FColor[0]; Y := C.FColor[1]; Z := C.FColor[2]; W := C.FColor[3]; end;
      end;
    end;
  end;
end;

{ 0x6CFEFC }
procedure TXLifeColorEffect.Sub_004CC768(const AName: AnsiString; var X, Y, Z: Single);
var
  Base, Extra: AnsiString;
  I: Integer;
  C: TXLifeColor;
begin
  X := 0;
  Y := 0;
  Z := 0;
  if SameText(AName, 'TexScrollOffset') then
  begin X := FTexScrollOffset[0]; Y := FTexScrollOffset[1]; Z := FTexScrollOffset[2]; end
  else if SameText(AName, 'TexScrollCurrent') then
  begin X := FTexScrollCurrent[0]; Y := FTexScrollCurrent[1]; Z := FTexScrollCurrent[2]; end
  else
  begin
    I := OSWUtils.Sub_0089B208(AName, Base, Extra);
    if (I >= 0) and (I < Sub_006D2B5C) then
    begin
      C := Sub_006D2AF0(I);
      if C <> nil then
      begin
        if SameText(Base, 'TexOffset') then
        begin X := C.FTexOffset[0]; Y := C.FTexOffset[1]; Z := C.FTexOffset[2]; end
        else if SameText(Base, 'TexScale') then
        begin X := C.FTexScale[0]; Y := C.FTexScale[1]; Z := C.FTexScale[2]; end;
      end;
    end;
  end;
end;

{ 0x6D0084: 'Add' and 'Clear' act on the key list and return '' }
function TXLifeColorEffect.Sub_004CC73C(const AName: AnsiString): AnsiString;
var
  Base, Extra: AnsiString;
  I: Integer;
begin
  Result := '';
  if SameText(AName, 'Name') then Result := Name
  else if SameText(AName, 'OnStartReachedState') then Result := FOnStartReachedState
  else if SameText(AName, 'OnEndReachedState') then Result := FOnEndReachedState
  else if SameText(AName, 'OnChangeReachedState') then Result := FOnChangeReachedState
  else if SameText(AName, 'Add') then Sub_006D2B14
  else if SameText(AName, 'Clear') then Sub_006D2B50
  else
  begin
    I := OSWUtils.Sub_0089B208(AName, Base, Extra);
    if (I >= 0) and (I < Sub_006D2B5C) then
      if SameText(Base, 'Delete') then
        Sub_006D2B38(I);
  end;
end;

{ 0x6D024C }
function TXLifeColorEffect.Sub_004CC5FC(Node: TOSWParserStruct): Boolean;
var
  List: TOSWParserStruct;
  I, UID, RootUID: Integer;
  IsParent: Boolean;
  PlayerName, CustomName, RootPlayerName, RootCustomName: AnsiString;
  Root: TXGameObject;
begin
  if Node <> nil then
  begin
    SetName(Node.Sub_00896BAC('Name', Name));
    FDeltaTime := Node.Sub_00896B1C('DeltaTime', FDeltaTime);
    FDeltaSleep := Node.Sub_00896B1C('DeltaSleep', FDeltaSleep);
    List := Node.Sub_008959F8('LifeColors');
    if List <> nil then
    begin
      Sub_006D2B50;
      for I := 0 to List.Sub_008959B0 - 1 do
        Sub_006D2B14.Sub_006CC82C(List.Sub_00895D5C(I));
    end;
    Sub_006CD350(Node.Sub_008967B4('UseAmbient', Sub_006CD348));
    Sub_006CD370(Node.Sub_008967B4('UseDiffuse', Sub_006CD368));
    Sub_006CD390(Node.Sub_008967B4('UseEmission', Sub_006CD388));
    Sub_006CD3B0(Node.Sub_008967B4('UseSpecular', Sub_006CD3A8));
    Sub_006CD3D0(Node.Sub_008967B4('UseAlphaChannel', Sub_006CD3C8));
    Sub_006CD3F0(Node.Sub_008967B4('UseShininess', Sub_006CD3E8));
    Sub_006CD410(Node.Sub_008967B4('UseTexOffset', Sub_006CD408));
    Sub_006CD430(Node.Sub_008967B4('UseTexScale', Sub_006CD428));
    Sub_006CD450(Node.Sub_008967B4('UseShaderID', Sub_006CD448));
    Sub_006CD470(Node.Sub_008967B4('UseBlendMode', Sub_006CD468));
    Sub_006CD490(Node.Sub_008967B4('UseColor', Sub_006CD488));
    Sub_006CD4B0(Node.Sub_008967B4('UseJustColorIfNoLight', Sub_006CD4A8));
    Sub_006CD4D0(Node.Sub_008967B4('UseFrontFace', Sub_006CD4C8));
    Sub_006CD4EC(Node.Sub_008967B4('UseBackFace', Sub_006CD4E4));
    Sub_006CD508(Node.Sub_008967B4('UseIgnoreFog', Sub_006CD500));
    Sub_006CD528(Node.Sub_008967B4('UseNoLighting', Sub_006CD520));
    Sub_006CD548(Node.Sub_008967B4('UseCullFace', Sub_006CD540));
    FCurrIndex := Node.Sub_00896A8C('CurrIndex', FCurrIndex);
    FEnable := Node.Sub_008967B4('Enable', FEnable);
    FLoop := Node.Sub_008967B4('Loop', FLoop);
    FLoopBackward := Node.Sub_008967B4('LoopBackward', FLoopBackward);
    FBounceBackward := Node.Sub_008967B4('BounceBackward', FBounceBackward);
    FZWrite := Node.Sub_008967B4('ZWrite', FZWrite);
    FZTest := Node.Sub_008967B4('ZTest', FZTest);
    FTexScrollOffset := Node.Sub_008974F4('TexScrollOffset', FTexScrollOffset, 3);
    FTexScrollCurrent := Node.Sub_008974F4('TexScrollCurrent', FTexScrollCurrent, 3);
    FTexScrollTime := Node.Sub_00896B1C('TexScrollTime', FTexScrollTime);
    FTexScrollDelta := Node.Sub_00896B1C('TexScrollDelta', FTexScrollDelta);
    FOnStartReachedState := Node.Sub_00896BAC('OnStartReachedState', FOnStartReachedState);
    FOnEndReachedState := Node.Sub_00896BAC('OnEndReachedState', FOnEndReachedState);
    FOnEndReachedDisable := Node.Sub_008967B4('OnEndReachedDisable', FOnEndReachedDisable);
    FOnEndReachedFreeEffect := Node.Sub_008967B4('OnEndReachedFreeEffect', FOnEndReachedFreeEffect);
    FOnEndReachedFreeOwner := Node.Sub_008967B4('OnEndReachedFreeOwner', FOnEndReachedFreeOwner);
    FOnEndReachedInvisible := Node.Sub_008967B4('OnEndReachedInvisible', FOnEndReachedInvisible);
    FOnChangeReachedState := Node.Sub_00896BAC('OnChangeReachedState', FOnChangeReachedState);
    FReachObject := nil;
    IsParent := Node.Sub_008967B4('ReachObjIsParent', False);
    UID := Node.Sub_00896A8C('ReachObjUniqId', 0);
    PlayerName := Node.Sub_00896BAC('ReachObjPlayerName', '');
    CustomName := Node.Sub_00896BAC('ReachObjCustomName', '');
    RootUID := Node.Sub_00896A8C('RootUniqId', 0);
    RootPlayerName := Node.Sub_00896BAC('RootPlayerName', '');
    RootCustomName := Node.Sub_00896BAC('RootCustomName', '');
    if (Sub_004CC5C8 <> nil) and (Sub_004CC5C8 is TXGameObject) then
    begin
      if IsParent then
      begin
        if UID > 0 then
          FReachObject := TXGameObject(GProject.Sub_00710238.Sub_00828528(UID))
        else if CustomName <> '' then
          FReachObject := TXGameObject(GProject.FPlayers.Sub_0078F998(PlayerName, CustomName));
      end
      else
      begin
        if RootUID > 0 then
          Root := TXGameObject(GProject.Sub_00710238.Sub_00828528(RootUID))
        else if RootCustomName <> '' then
          Root := TXGameObject(GProject.FPlayers.Sub_0078F998(RootPlayerName, RootCustomName))
        else
          Root := nil;
        if (Root <> nil) and (CustomName <> '') then
          FReachObject := Root.Sub_007CCD38(CustomName, True);
      end;
    end;
    FShaderID := Node.Sub_00896A8C('ShaderID', FShaderID);
    FBlendingMode := TBlendingMode(Byte(Sub_00895358(cOSWBlendingModeNames, Node.Sub_00896BAC('BlendingMode', ''),
      Ord(FBlendingMode))));
    FFaceCulling := TFaceCulling(Byte(Sub_00895358(cOSWFaceCullingNames, Node.Sub_00896BAC('FaceCulling', ''),
      Ord(FFaceCulling))));
    if Node.Sub_0089847C('RenderDeferred') then
      Sub_004CC92C(Node.Sub_008967B4('RenderDeferred', Deferred))
    else
      Sub_004CC92C(Node.Sub_008967B4('Deferred', Deferred));
    Sub_006CCD78(Node.Sub_008967B4('UseOwnerAlpha', FUseOwnerAlpha));
    F13C := nil;
    Result := True;
  end
  else
    Result := False;
end;

{ 0x6D0DC4 }
function TXLifeColorEffect.Sub_004CC670(Node: TOSWParserStruct): Boolean;
var
  I: Integer;
  List: TOSWParserStruct;
begin
  if Node <> nil then
  begin
    Node.Sub_008971C4('ClassName', ClassName);
    Node.Sub_008971C4('Name', Name);
    Node.Sub_0089713C('DeltaTime', FDeltaTime);
    Node.Sub_0089713C('DeltaSleep', FDeltaSleep);
    List := Node.Sub_00895430('LifeColors');
    for I := 0 to FLifeColors.Count - 1 do
      TXLifeColor(FLifeColors.List^[I]).Sub_006CCA7C(List.Sub_00895430('*'));
    Node.Sub_00896E90('UseAmbient', Sub_006CD348);
    Node.Sub_00896E90('UseDiffuse', Sub_006CD368);
    Node.Sub_00896E90('UseEmission', Sub_006CD388);
    Node.Sub_00896E90('UseSpecular', Sub_006CD3A8);
    Node.Sub_00896E90('UseAlphaChannel', Sub_006CD3C8);
    Node.Sub_00896E90('UseShininess', Sub_006CD3E8);
    Node.Sub_00896E90('UseTexOffset', Sub_006CD408);
    Node.Sub_00896E90('UseTexScale', Sub_006CD428);
    Node.Sub_00896E90('UseShaderID', Sub_006CD448);
    Node.Sub_00896E90('UseBlendMode', Sub_006CD468);
    Node.Sub_00896E90('UseColor', Sub_006CD488);
    Node.Sub_00896E90('UseJustColorIfNoLight', Sub_006CD4A8);
    Node.Sub_00896E90('UseFrontFace', Sub_006CD4C8);
    Node.Sub_00896E90('UseBackFace', Sub_006CD4E4);
    Node.Sub_00896E90('UseIgnoreFog', Sub_006CD500);
    Node.Sub_00896E90('UseNoLighting', Sub_006CD520);
    Node.Sub_00896E90('UseCullFace', Sub_006CD540);
    Node.Sub_008970B0('CurrIndex', FCurrIndex);
    Node.Sub_00896E90('Enable', FEnable);
    Node.Sub_00896E90('Loop', FLoop);
    Node.Sub_00896E90('LoopBackward', FLoopBackward);
    Node.Sub_00896E90('BounceBackward', FBounceBackward);
    Node.Sub_00896E90('ZWrite', FZWrite);
    Node.Sub_00896E90('ZTest', FZTest);
    Node.Sub_00897600('TexScrollOffset', FTexScrollOffset, 3);
    Node.Sub_00897600('TexScrollCurrent', FTexScrollCurrent, 3);
    Node.Sub_0089713C('TexScrollTime', FTexScrollTime);
    Node.Sub_0089713C('TexScrollDelta', FTexScrollDelta);
    Node.Sub_008971C4('OnStartReachedState', FOnStartReachedState);
    Node.Sub_008971C4('OnEndReachedState', FOnEndReachedState);
    Node.Sub_00896E90('OnEndReachedDisable', FOnEndReachedDisable);
    Node.Sub_00896E90('OnEndReachedFreeEffect', FOnEndReachedFreeEffect);
    Node.Sub_00896E90('OnEndReachedFreeOwner', FOnEndReachedFreeOwner);
    Node.Sub_00896E90('OnEndReachedInvisible', FOnEndReachedInvisible);
    Node.Sub_008971C4('OnChangeReachedState', FOnChangeReachedState);
    if FReachObject <> nil then
    begin
      Node.Sub_00896E90('ReachObjIsParent', FReachObject.FActive);
      Node.Sub_008970B0('ReachObjUniqId', FReachObject.FUniqueID);
      Node.Sub_008971C4('ReachObjPlayerName', FReachObject.Sub_007C7E58);
      Node.Sub_008971C4('ReachObjCustomName', FReachObject.Sub_007C7D48);
      if not FReachObject.FActive then
      begin
        Node.Sub_008970B0('RootUniqId', FReachObject.Sub_007CFD08.FUniqueID);
        Node.Sub_008971C4('RootPlayerName', FReachObject.Sub_007CFD08.Sub_007C7E58);
        Node.Sub_008971C4('RootCustomName', FReachObject.Sub_007CFD08.Sub_007C7D48);
      end
      else
      begin
        Node.Sub_008970B0('RootUniqId', 0);
        Node.Sub_008971C4('RootPlayerName', '');
        Node.Sub_008971C4('RootCustomName', '');
      end;
    end
    else
    begin
      Node.Sub_00896E90('ReachObjIsParent', False);
      Node.Sub_008970B0('ReachObjUniqId', 0);
      Node.Sub_008971C4('ReachObjPlayerName', '');
      Node.Sub_008971C4('ReachObjCustomName', '');
      Node.Sub_008970B0('RootUniqId', 0);
      Node.Sub_008971C4('RootPlayerName', '');
      Node.Sub_008971C4('RootCustomName', '');
    end;
    Node.Sub_008970B0('ShaderID', FShaderID);
    Node.Sub_008971C4('BlendingMode', cOSWBlendingModeNames[FBlendingMode]);
    Node.Sub_008971C4('FaceCulling', cOSWFaceCullingNames[FFaceCulling]);
    Node.Sub_00896E90('Deferred', Deferred);
    Node.Sub_00896E90('UseOwnerAlpha', FUseOwnerAlpha);
    Result := True;
  end
  else
    Result := False;
end;

{ 0x6D17F0: the light shader of the shadow map above the owner's root's space partition }
function TXLifeColorEffect.Sub_006D17F0: TXLightShader;
var
  O: TOSWBaseSceneObject;
  Root: TXGameObject;
  SP: TXSpacePartition;
begin
  Result := nil;
  O := Sub_004CC5C8;
  if O <> nil then
  begin
    if O is TXGameObject then
      Root := TXGameObject(O).Sub_007CFD08
    else
      Root := nil;
    if (Root <> nil) and (Root.FParent is TXSpacePartition) then
      SP := TXSpacePartition(Root.FParent)
    else
      SP := nil;
    if SP <> nil then
      Result := TXShadowMap(SP.FParent).FLightShader;
  end;
end;

{ 0x6D1854 }
procedure TXLifeColorEffect.Sub_006D1854(var rci: TRenderContextInfo);
var
  T, AlphaC, AlphaN, Alpha: Single;
  ShinC, ShinN: Integer;
  CurrL, NextL: TXLifeColor;
  AmbC, AmbN, Amb, DifC, DifN, Dif, EmiC, EmiN, Emi, SpeC, SpeN, Spe, ColC, ColN, Col: TVector;
  OffC, OffN, Off, ScaC, ScaN, Sca: TAffineVector;
  M: TMatrix;
  Identity: Boolean;
  LS: TXLightShader;
begin
  FApplied := False;
  if FEnable and not rci.ignoreMaterials then
  begin
    if Sub_006CD448 then
    begin
      LS := Sub_006D17F0;
      if (LS <> nil) and LS.F30 and LS.GetGLSLSupport then
      begin
        FSavedShader := LS.GetAppliedShader;
        FSavedShaderID := LS.FShaderID;
        FSavedShaderTarget := LS.FShaderTarget;
        if FSavedShader <> nil then
          rci.GLStates.Sub_0088F244(LS, rci);
        LS.Sub_0085B184(FShaderID);
        rci.GLStates.Sub_0088F1B8(LS, rci, Self);
        FApplied := True;
      end;
    end;
    if Sub_006CD540 then
    begin
      FSavedCull := stCullFace in rci.GLStates.States;
      if stCullFace in rci.GLStates.States then
      begin
        case FFaceCulling of
          fcBufferDefault:
            if not rci.bufferFaceCull then
              rci.GLStates.Sub_0088F148(stCullFace);
          fcNoCull:
            rci.GLStates.Sub_0088F148(stCullFace);
        end;
      end
      else
      begin
        case FFaceCulling of
          fcBufferDefault:
            if rci.bufferFaceCull then
              rci.GLStates.Sub_0088F0F0(stCullFace);
          fcCull:
            rci.GLStates.Sub_0088F0F0(stCullFace);
        end;
      end;
      FApplied := True;
    end;
    FSavedZWrite := ByteBool(rci.GLStates.DepthWriteMask);
    FSavedZTest := ByteBool(stDepthTest in rci.GLStates.States);
    if Boolean(FSavedZWrite) <> FZWrite then
    begin
      rci.GLStates.Sub_0088FAF8(FZWrite);
      FApplied := True;
    end;
    if Boolean(FSavedZTest) <> FZTest then
    begin
      rci.GLStates.Sub_0088F0E0(stDepthTest, FZTest);
      FApplied := True;
    end;
    if Sub_006CD468 and not rci.ignoreBlendingRequests then
    begin
      FSavedBlend := stBlend in rci.GLStates.States;
      FSavedAlphaTest := stAlphaTest in rci.GLStates.States;
      FSavedBlendSrc := rci.GLStates.BlendSrcAlpha;
      FSavedBlendDst := rci.GLStates.BlendDstAlpha;
      FSavedAlphaFunc := rci.GLStates.AlphaFunc;
      FSavedAlphaRef := rci.GLStates.AlphaRef;
      case FBlendingMode of
        bmOpaque:
          begin
            rci.GLStates.Sub_0088F148(stBlend);
            rci.GLStates.Sub_0088F148(stAlphaTest);
          end;
        bmTransparency:
          begin
            rci.GLStates.Sub_0088F0F0(stBlend);
            rci.GLStates.Sub_0088F0F0(stAlphaTest);
            rci.GLStates.Sub_0088FB78(bfSrcAlpha, bfOneMinusSrcAlpha);
          end;
        bmAdditive:
          begin
            rci.GLStates.Sub_0088F0F0(stBlend);
            rci.GLStates.Sub_0088F0F0(stAlphaTest);
            rci.GLStates.Sub_0088FB78(bfSrcAlpha, bfOne);
          end;
        bmAlphaTest50:
          begin
            rci.GLStates.Sub_0088F148(stBlend);
            rci.GLStates.Sub_0088F148(stAlphaTest);
            rci.GLStates.Sub_0088F0F0(stAlphaTest);
            rci.GLStates.Sub_0088FB34(cfGEqual, 0.5);
          end;
        bmAlphaTest100:
          begin
            rci.GLStates.Sub_0088F148(stBlend);
            rci.GLStates.Sub_0088F148(stAlphaTest);
            rci.GLStates.Sub_0088F0F0(stAlphaTest);
            rci.GLStates.Sub_0088FB34(cfGEqual, 1.0);
          end;
        bmModulate:
          begin
            rci.GLStates.Sub_0088F0F0(stBlend);
            rci.GLStates.Sub_0088F0F0(stAlphaTest);
            rci.GLStates.Sub_0088FB78(bfDstColor, bfZero);
          end;
      end;
      FApplied := True;
    end;
    if Sub_006CD500 then
    begin
      FSavedFog := stFog in rci.GLStates.States;
      if FSavedFog then
      begin
        rci.GLStates.Sub_0088F148(stFog);
        Inc(rci.fogDisabledCounter);
        FApplied := True;
      end;
    end;
    if Sub_006D2B5C > 0 then
    begin
      CurrL := Sub_006CD708;
      NextL := Sub_006CD744;
      AmbC := Sub_006CD7F4;
      AmbN := Sub_006CD834;
      DifC := Sub_006CD874;
      DifN := Sub_006CD8B4;
      EmiC := Sub_006CD8F4;
      EmiN := Sub_006CD934;
      SpeC := Sub_006CD974;
      SpeN := Sub_006CD9B4;
      AlphaC := Sub_006CD9F4;
      AlphaN := Sub_006CDA30;
      ShinC := Sub_006CDA6C;
      ShinN := Sub_006CDA98;
      OffC := Sub_006CDAC4;
      OffN := Sub_006CDB24;
      ScaC := Sub_006CDB84;
      ScaN := Sub_006CDBE4;
      ColC := Sub_006CD774;
      ColN := Sub_006CD7B4;
      T := Sub_004A6E64(FDeltaTime, 0, 1.0);
      if (T = 1.0) or (CurrL = NextL) or (Sub_006D2B5C = 1) then
      begin
        Amb := AmbN;
        Dif := DifN;
        Emi := EmiN;
        Spe := SpeN;
        Alpha := AlphaN;
        Off := OffN;
        Sca := ScaN;
        Col := ColN;
      end
      else
      begin
        Amb := Sub_004A2DB0(AmbC, AmbN, T);
        Dif := Sub_004A2DB0(DifC, DifN, T);
        Emi := Sub_004A2DB0(EmiC, EmiN, T);
        Spe := Sub_004A2DB0(SpeC, SpeN, T);
        Alpha := Sub_004A2B6C(AlphaC, AlphaN, T);
        ShinN := Sub_004A6A5C(Sub_004A2B6C(ShinC, ShinN, T));
        Off := Sub_004A2C00(OffC, OffN, T);
        { the game reads the current scale key again here }
        Sca := Sub_004A2C00(Sub_006CDB84, ScaN, T);
        Col := Sub_004A2DB0(ColC, ColN, T);
      end;
      FSavedFrontEmission := rci.GLStates.Sub_0088F750($404);
      FSavedFrontAmbient := rci.GLStates.Sub_0088F764($404);
      FSavedFrontDiffuse := rci.GLStates.Sub_0088F778($404);
      FSavedFrontSpecular := rci.GLStates.Sub_0088F78C($404);
      FSavedBackEmission := rci.GLStates.Sub_0088F750($405);
      FSavedBackAmbient := rci.GLStates.Sub_0088F764($405);
      FSavedBackDiffuse := rci.GLStates.Sub_0088F778($405);
      FSavedBackSpecular := rci.GLStates.Sub_0088F78C($405);
      FSavedFrontShininess := rci.GLStates.Sub_0088F7B4($404);
      FSavedBackShininess := rci.GLStates.Sub_0088F7B4($405);
      if (Sub_006CD4A8 and not (stLighting in rci.GLStates.States)) or Sub_006CD520 then
      begin
        FSavedColorMaterial := stColorMaterial in rci.GLStates.States;
        FSavedColorFace := rci.GLStates.ColorMaterialFace;
        FSavedColorMode := rci.GLStates.ColorMaterialMode;
        glGetFloatv($B00, @FSavedColor);
        rci.GLStates.Sub_0088F0F0(stColorMaterial);
        rci.GLStates.Sub_0088FC8C($408, $1602);
        glColor4fv(@Col);
        FSavedColorAlphaRef := rci.GLStates.AlphaRef;
        FSavedColorAlphaFunc := rci.GLStates.AlphaFunc;
        if (stBlend in rci.GLStates.States) and (stAlphaTest in rci.GLStates.States) and
          not rci.ignoreBlendingRequests and (cOneTenth + FSavedColorAlphaRef > Col[3]) then
          rci.GLStates.Sub_0088FB34(FSavedColorAlphaFunc, Col[3] - cOneTenth);
        if FUseOwnerAlpha then
          Sub_004CCB84(Col[3]);
        FApplied := True;
      end
      else
      begin
        if Sub_006CD348 then
        begin
          if Sub_006CD4C8 then rci.GLStates.Sub_0088F608($404, Amb);
          if Sub_006CD4E4 then rci.GLStates.Sub_0088F608($405, Amb);
          FApplied := True;
        end;
        if Sub_006CD368 then
        begin
          if Sub_006CD4C8 then rci.GLStates.Sub_0088F650($404, Dif);
          if Sub_006CD4E4 then rci.GLStates.Sub_0088F650($405, Dif);
          FSavedDiffuseAlphaRef := rci.GLStates.AlphaRef;
          FSavedDiffuseAlphaFunc := rci.GLStates.AlphaFunc;
          if (stBlend in rci.GLStates.States) and (stAlphaTest in rci.GLStates.States) and
            not rci.ignoreBlendingRequests and (cOneTenth + FSavedDiffuseAlphaRef > Dif[3]) then
            rci.GLStates.Sub_0088FB34(FSavedDiffuseAlphaFunc, Dif[3] - cOneTenth);
          if FUseOwnerAlpha then
            Sub_004CCB84(Dif[3]);
          FApplied := True;
        end;
        if Sub_006CD388 then
        begin
          if Sub_006CD4C8 then rci.GLStates.Sub_0088F5C0($404, Emi);
          if Sub_006CD4E4 then rci.GLStates.Sub_0088F5C0($405, Emi);
          FApplied := True;
        end;
        if Sub_006CD3A8 then
        begin
          if Sub_006CD4C8 then rci.GLStates.Sub_0088F698($404, Spe);
          if Sub_006CD4E4 then rci.GLStates.Sub_0088F698($405, Spe);
          FApplied := True;
        end;
        if Sub_006CD3C8 then
        begin
          if Sub_006CD4C8 then rci.GLStates.Sub_0088F6E0($404, Alpha);
          if Sub_006CD4E4 then rci.GLStates.Sub_0088F6E0($405, Alpha);
          FSavedChannelAlphaRef := rci.GLStates.AlphaRef;
          FSavedChannelAlphaFunc := rci.GLStates.AlphaFunc;
          if (stBlend in rci.GLStates.States) and (stAlphaTest in rci.GLStates.States) and
            not rci.ignoreBlendingRequests and (cOneTenth + FSavedChannelAlphaRef > Alpha) then
            rci.GLStates.Sub_0088FB34(FSavedChannelAlphaFunc, Alpha - cOneTenth);
          if FUseOwnerAlpha then
            Sub_004CCB84(Alpha);
          FApplied := True;
        end;
        if Sub_006CD3E8 then
        begin
          if Sub_006CD4C8 then rci.GLStates.Sub_0088F720($404, ShinN);
          if Sub_006CD4E4 then rci.GLStates.Sub_0088F720($405, ShinN);
          FApplied := True;
        end;
        if Sub_006CD488 then
        begin
          FSavedColorMaterial := stColorMaterial in rci.GLStates.States;
          FSavedColorFace := rci.GLStates.ColorMaterialFace;
          FSavedColorMode := rci.GLStates.ColorMaterialMode;
          glGetFloatv($B00, @FSavedColor);
          rci.GLStates.Sub_0088F0F0(stColorMaterial);
          rci.GLStates.Sub_0088FC8C($408, $1602);
          glColor4fv(@Col);
          FSavedColorAlphaRef := rci.GLStates.AlphaRef;
          FSavedColorAlphaFunc := rci.GLStates.AlphaFunc;
          if (stBlend in rci.GLStates.States) and (stAlphaTest in rci.GLStates.States) and
            not rci.ignoreBlendingRequests and (cOneTenth + FSavedColorAlphaRef > Col[3]) then
            rci.GLStates.Sub_0088FB34(FSavedColorAlphaFunc, Col[3] - cOneTenth);
          if FUseOwnerAlpha then
            Sub_004CCB84(Col[3]);
          FApplied := True;
        end;
      end;
      if Sub_006CD408 or Sub_006CD428 then
      begin
        if not Sub_006CD408 then
          Off := cNullVector;
        if not Sub_006CD428 then
          Sca := cXYZVector;
        if Sub_004A3858(cNullVector, Off) and Sub_004A3858(cXYZVector, Sca) then
          Identity := True
        else
        begin
          Identity := False;
          M := Sub_004A3E30(Sub_004A21C8(Sca, 1.0), Sub_004A21C8(Off, 0));
        end;
        if not Identity then
        begin
          FApplied := True;
          rci.GLStates.Sub_0088F8F0(M);
        end;
      end;
    end
    else if FUseOwnerAlpha then
      Sub_004CCB84(1.0);
    if not Sub_004A3858(cNullVector, FTexScrollCurrent) then
    begin
      M := Sub_004A3E0C(FTexScrollCurrent);
      rci.GLStates.Sub_0088F918(M);
      FApplied := True;
    end;
  end
  else if FUseOwnerAlpha then
    Sub_004CCB84(1.0);
end;

{ 0x6D26B0 }
procedure TXLifeColorEffect.Sub_006D26B0(var rci: TRenderContextInfo);
var
  LS: TXLightShader;
begin
  if FApplied then
  begin
    if not Sub_004A3858(cNullVector, FTexScrollCurrent) then
      rci.GLStates.Sub_0088F940;
    if Sub_006D2B5C > 0 then
    begin
      if Sub_006CD408 or Sub_006CD428 then
        rci.GLStates.Sub_0088F940;
      if (Sub_006CD4A8 and not (stLighting in rci.GLStates.States)) or Sub_006CD520 then
      begin
        glColor4fv(@FSavedColor);
        rci.GLStates.Sub_0088FC8C(FSavedColorFace, FSavedColorMode);
        rci.GLStates.Sub_0088F0E0(stColorMaterial, FSavedColorMaterial);
        rci.GLStates.Sub_0088FB34(FSavedColorAlphaFunc, FSavedColorAlphaRef);
      end
      else
      begin
        if Sub_006CD348 then
        begin
          if Sub_006CD4C8 then rci.GLStates.Sub_0088F608($404, FSavedFrontAmbient);
          if Sub_006CD4E4 then rci.GLStates.Sub_0088F608($405, FSavedBackAmbient);
        end;
        if Sub_006CD368 then
        begin
          if Sub_006CD4C8 then rci.GLStates.Sub_0088F650($404, FSavedFrontDiffuse);
          if Sub_006CD4E4 then rci.GLStates.Sub_0088F650($405, FSavedBackDiffuse);
          rci.GLStates.Sub_0088FB34(FSavedDiffuseAlphaFunc, FSavedDiffuseAlphaRef);
        end;
        if Sub_006CD388 then
        begin
          if Sub_006CD4C8 then rci.GLStates.Sub_0088F5C0($404, FSavedFrontEmission);
          if Sub_006CD4E4 then rci.GLStates.Sub_0088F5C0($405, FSavedBackEmission);
        end;
        if Sub_006CD3A8 then
        begin
          if Sub_006CD4C8 then rci.GLStates.Sub_0088F698($404, FSavedFrontSpecular);
          if Sub_006CD4E4 then rci.GLStates.Sub_0088F698($405, FSavedBackSpecular);
        end;
        if Sub_006CD3C8 then
        begin
          { the game restores the saved diffuse colours for the alpha channel }
          if Sub_006CD4C8 then rci.GLStates.Sub_0088F650($404, FSavedFrontDiffuse);
          if Sub_006CD4E4 then rci.GLStates.Sub_0088F650($405, FSavedBackDiffuse);
          rci.GLStates.Sub_0088FB34(FSavedChannelAlphaFunc, FSavedChannelAlphaRef);
        end;
        if Sub_006CD3E8 then
        begin
          if Sub_006CD4C8 then rci.GLStates.Sub_0088F720($404, FSavedFrontShininess);
          if Sub_006CD4E4 then rci.GLStates.Sub_0088F720($405, FSavedBackShininess);
        end;
        if Sub_006CD488 then
        begin
          glColor4fv(@FSavedColor);
          rci.GLStates.Sub_0088FC8C(FSavedColorFace, FSavedColorMode);
          rci.GLStates.Sub_0088F0E0(stColorMaterial, FSavedColorMaterial);
          rci.GLStates.Sub_0088FB34(FSavedColorAlphaFunc, FSavedColorAlphaRef);
        end;
      end;
    end;
    if Sub_006CD500 and FSavedFog then
    begin
      if rci.fogDisabledCounter > 0 then
        Dec(rci.fogDisabledCounter);
      if rci.fogDisabledCounter = 0 then
        rci.GLStates.Sub_0088F0F0(stFog);
    end;
    if Sub_006CD468 and not rci.ignoreBlendingRequests then
    begin
      rci.GLStates.Sub_0088F0E0(stBlend, FSavedBlend);
      rci.GLStates.Sub_0088F0E0(stAlphaTest, FSavedAlphaTest);
      rci.GLStates.Sub_0088FB78(FSavedBlendSrc, FSavedBlendDst);
      rci.GLStates.Sub_0088FB34(FSavedAlphaFunc, FSavedAlphaRef);
    end;
    if Boolean(FSavedZTest) <> FZTest then
      rci.GLStates.Sub_0088F0E0(stDepthTest, Boolean(FSavedZTest));
    if Boolean(FSavedZWrite) <> FZWrite then
      rci.GLStates.Sub_0088FAF8(Boolean(FSavedZWrite));
    if Sub_006CD540 and ((stCullFace in rci.GLStates.States) <> FSavedCull) then
      rci.GLStates.Sub_0088F0E0(stCullFace, FSavedCull);
    if Sub_006CD448 then
    begin
      LS := Sub_006D17F0;
      if (LS <> nil) and LS.F30 and LS.GetGLSLSupport then
      begin
        rci.GLStates.Sub_0088F244(LS, rci);
        if FSavedShader <> nil then
        begin
          LS.FShaderID := FSavedShaderID;
          LS.Sub_0085AB7C(FSavedShaderTarget);
          rci.GLStates.Sub_0088F1B8(LS, rci, Self);
        end;
      end;
    end;
  end;
  FApplied := False;
end;

{ 0x6D2ABC }
procedure TXLifeColorEffect.Sub_004CCB50(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  Sub_006D1854(rci);
end;

{ 0x6D2AC4 }
procedure TXLifeColorEffect.Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  Sub_006D26B0(rci);
end;

{ 0x6D2ACC }
procedure TXLifeColorEffect.Sub_004CC724;
begin
  if FUseOwnerAlpha then
    Sub_004CCB84(1);
  Sub_006CDD50;
end;

{ 0x6D2AF0 }
function TXLifeColorEffect.Sub_006D2AF0(Index: Integer): TXLifeColor;
begin
  if (Index >= 0) and (Index < FLifeColors.Count) then
    Result := TXLifeColor(FLifeColors.Sub_0089DF30(Index))
  else
    Result := nil;
end;

{ 0x6D2B14 }
function TXLifeColorEffect.Sub_006D2B14: TXLifeColor;
begin
  Result := TXLifeColor.Create;
  FLifeColors.Sub_0089DD90(Result);
end;

{ 0x6D2B38 }
procedure TXLifeColorEffect.Sub_006D2B38(Index: Integer);
begin
  if (Index >= 0) and (Index < FLifeColors.Count) then
    FLifeColors.Sub_0089E128(Index);
end;

{ 0x6D2B50 }
procedure TXLifeColorEffect.Sub_006D2B50;
begin
  FLifeColors.Clean;
end;

{ 0x6D2B5C }
function TXLifeColorEffect.Sub_006D2B5C: Integer;
begin
  Result := FLifeColors.Count;
end;

{ 0x6D2B64 }
function TXLifeColorEffect.Sub_006D2B64: Single;
begin
  Result := Sub_004A2B6C(Sub_006CD9F4, Sub_006CDA30, FDeltaTime);
end;

{ ============================================================ TXSecMaterialEffect }

{ 0x6D2B98 }
function TXSecMaterialEffect.Sub_006D2B98: TOSWMaterialLibrary;
var
  O: TOSWBaseSceneObject;
begin
  Result := nil;
  O := Sub_004CC5C8;
  if O <> nil then
  begin
    if O is TXGameObject then
      Result := TXGameObject(O).FActor.Sub_00568C70
    else if O.ClassType.InheritsFrom(TOSWCustomSceneObject) then
      Result := TOSWCustomSceneObject(O).Material.FMaterialLibrary;
  end;
end;

{ 0x6D2BE8 }
procedure TXSecMaterialEffect.Sub_006D2BE8(const Value: AnsiString);
var
  Lib: TOSWMaterialLibrary;
begin
  FLibMaterialName := Value;
  Lib := Sub_006D2B98;
  if Lib <> nil then
    FLibMaterial := Lib.FMaterials.Sub_004F0D48(FLibMaterialName)
  else
    FLibMaterial := nil;
end;

{ 0x6D2C20 }
procedure TXSecMaterialEffect.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteBoolean(FMultitexture);
  Writer.WriteInteger(Ord(FMapTexCoordMode));
  Writer.WriteString(FLibMaterialName);
  Writer.Write(FAmbient, 16);
  Writer.Write(FDiffuse, 16);
  Writer.Write(FEmission, 16);
  Writer.Write(FSpecular, 16);
  Writer.WriteSingle(FAlphaChannel);
  Writer.WriteInteger(FShininess);
  Writer.Write(FColor, 16);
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

{ 0x6D2D6C }
procedure TXSecMaterialEffect.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FMultitexture := Reader.ReadBoolean;
  FMapTexCoordMode := TMapTexCoordMode(Byte(Reader.ReadInteger));
  Sub_006D2BE8(Reader.ReadString);
  Reader.Read(FAmbient, 16);
  Reader.Read(FDiffuse, 16);
  Reader.Read(FEmission, 16);
  Reader.Read(FSpecular, 16);
  FAlphaChannel := Reader.ReadSingle;
  FShininess := Reader.ReadInteger;
  Reader.Read(FColor, 16);
  FBlendingMode := TBlendingMode(Byte(Reader.ReadInteger));
  FFaceCulling := TFaceCulling(Byte(Reader.ReadInteger));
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

{ 0x6D2EEC: the fields are set before the inherited constructor runs }
constructor TXSecMaterialEffect.Create(AOwner: TOSWCollection);
begin
  FMultitexture := True;
  FMapTexCoordMode := mtcmDual;
  FLibMaterialName := '';
  FLibMaterial := nil;
  FAmbient := cClrGray20;
  FDiffuse := cClrGray80;
  FEmission := cClrBlack;
  FSpecular := cClrBlack;
  FAlphaChannel := 1;
  FShininess := 1;
  FColor := cColorWhite;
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
  FApplied := False;
  FSavedCull := False;
  FSavedBlend := False;
  FSavedAlphaTest := False;
  FSavedBlendSrc := bfOne;
  FSavedBlendDst := bfZero;
  FSavedAlphaFunc := cfAlways;
  FSavedColorAlphaFunc := cfAlways;
  FSavedDiffuseAlphaFunc := cfAlways;
  FSavedChannelAlphaFunc := cfAlways;
  FSavedAlphaRef := 0;
  FSavedColorAlphaRef := 0;
  FSavedDiffuseAlphaRef := 0;
  FSavedChannelAlphaRef := 0;
  FSavedFog := False;
  FillChar(FSavedFrontEmission, 128, 0);
  FillChar(FSavedFrontShininess, 8, 0);
  FSavedColorMaterial := False;
  FSavedColorMode := 0;
  FSavedColorFace := 0;
  FSavedColor := cColorWhite;
  FSavedDepthFunc := 0;
  inherited Create(AOwner);
end;

{ 0x6D30B8 }
procedure TXSecMaterialEffect.Assign(Source: TPersistent);
var
  S: TXSecMaterialEffect;
begin
  if Source is TXSecMaterialEffect then
  begin
    S := TXSecMaterialEffect(Source);
    FMultitexture := S.FMultitexture;
    FMapTexCoordMode := S.FMapTexCoordMode;
    FLibMaterialName := S.FLibMaterialName;
    FLibMaterial := S.FLibMaterial;
    FAmbient := S.FAmbient;
    FDiffuse := S.FDiffuse;
    FEmission := S.FEmission;
    FSpecular := S.FSpecular;
    FAlphaChannel := S.FAlphaChannel;
    FShininess := S.FShininess;
    FColor := S.FColor;
    FBlendingMode := S.FBlendingMode;
    FFaceCulling := S.FFaceCulling;
    FUseAmbient := S.FUseAmbient;
    FUseDiffuse := S.FUseDiffuse;
    FUseEmission := S.FUseEmission;
    FUseSpecular := S.FUseSpecular;
    FUseAlphaChannel := S.FUseAlphaChannel;
    FUseShininess := S.FUseShininess;
    FUseBlendMode := S.FUseBlendMode;
    FUseColor := S.FUseColor;
    FUseJustColorIfNoLight := S.FUseJustColorIfNoLight;
    FUseFrontFace := S.FUseFrontFace;
    FUseBackFace := S.FUseBackFace;
    FUseIgnoreFog := S.FUseIgnoreFog;
    FUseNoLighting := S.FUseNoLighting;
    FUseCullFace := S.FUseCullFace;
    FApplied := S.FApplied;
    FSavedCull := S.FSavedCull;
    FSavedBlend := S.FSavedBlend;
    FSavedAlphaTest := S.FSavedAlphaTest;
    FSavedBlendSrc := S.FSavedBlendSrc;
    FSavedBlendDst := S.FSavedBlendDst;
    FSavedAlphaFunc := S.FSavedAlphaFunc;
    FSavedColorAlphaFunc := S.FSavedColorAlphaFunc;
    FSavedDiffuseAlphaFunc := S.FSavedDiffuseAlphaFunc;
    FSavedChannelAlphaFunc := S.FSavedChannelAlphaFunc;
    FSavedAlphaRef := S.FSavedAlphaRef;
    FSavedColorAlphaRef := S.FSavedColorAlphaRef;
    FSavedDiffuseAlphaRef := S.FSavedDiffuseAlphaRef;
    FSavedChannelAlphaRef := S.FSavedChannelAlphaRef;
    FSavedFog := S.FSavedFog;
    Move(S.FSavedFrontEmission, FSavedFrontEmission, 128);
    FSavedFrontShininess := S.FSavedFrontShininess;
    FSavedBackShininess := S.FSavedBackShininess;
    FSavedColorMaterial := S.FSavedColorMaterial;
    FSavedColorMode := S.FSavedColorMode;
    FSavedColorFace := S.FSavedColorFace;
    FSavedColor := S.FSavedColor;
    FSavedDepthFunc := S.FSavedDepthFunc;
  end;
  inherited Assign(Source);
end;

{ 0x6D32F4 }
class function TXSecMaterialEffect.FriendlyName: AnsiString;
begin
  Result := 'SecMaterialEffect';
end;

{ 0x6D3324 }
class function TXSecMaterialEffect.FriendlyDescription: AnsiString;
begin
  Result := 'Secondary Material Effect';
end;

{ 0x6D335C }
class function TXSecMaterialEffect.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x6D3360 }
procedure TXSecMaterialEffect.Sub_004CC784(const AName: AnsiString; Value: Boolean);
begin
  if SameText(AName, 'Multitexture') then FMultitexture := Value
  else if SameText(AName, 'UseAmbient') then FUseAmbient := Value
  else if SameText(AName, 'UseDiffuse') then FUseDiffuse := Value
  else if SameText(AName, 'UseEmission') then FUseEmission := Value
  else if SameText(AName, 'UseSpecular') then FUseSpecular := Value
  else if SameText(AName, 'UseAlphaChannel') then FUseAlphaChannel := Value
  else if SameText(AName, 'UseShininess') then FUseShininess := Value
  else if SameText(AName, 'UseBlendMode') then FUseBlendMode := Value
  else if SameText(AName, 'UseColor') then FUseColor := Value
  else if SameText(AName, 'UseJustColorIfNoLight') then FUseJustColorIfNoLight := Value
  else if SameText(AName, 'UseFrontFace') then FUseFrontFace := Value
  else if SameText(AName, 'UseBackFace') then FUseBackFace := Value
  else if SameText(AName, 'UseIgnoreFog') then FUseIgnoreFog := Value
  else if SameText(AName, 'UseNoLighting') then FUseNoLighting := Value
  else if SameText(AName, 'UseCullFace') then FUseCullFace := Value
  else if SameText(AName, 'RenderDeferred') or SameText(AName, 'Deferred') then Sub_004CC92C(Value);
end;

{ 0x6D3680 }
procedure TXSecMaterialEffect.Sub_004CC790(const AName: AnsiString; Value: Integer);
begin
  if SameText(AName, 'Shininess') then
    FShininess := Value;
end;

{ 0x6D36B4 }
procedure TXSecMaterialEffect.Sub_004CC788(const AName: AnsiString; Value: Single);
begin
  if SameText(AName, 'AlphaChannel') then
    FAlphaChannel := Value;
end;

{ 0x6D36F4 }
procedure TXSecMaterialEffect.Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(AName, 'Ambient') then Sub_004A225C(FAmbient, X, Y, Z, W)
  else if SameText(AName, 'Diffuse') then Sub_004A225C(FDiffuse, X, Y, Z, W)
  else if SameText(AName, 'Emission') then Sub_004A225C(FEmission, X, Y, Z, W)
  else if SameText(AName, 'Specular') then Sub_004A225C(FSpecular, X, Y, Z, W)
  else if SameText(AName, 'Color') then Sub_004A225C(FColor, X, Y, Z, W);
end;

{ 0x6D381C: the fourth component becomes 0 }
procedure TXSecMaterialEffect.Sub_004CC7C4(const AName: AnsiString; X, Y, Z: Single);
begin
  if SameText(AName, 'Ambient') then Sub_004A225C(FAmbient, X, Y, Z, 0)
  else if SameText(AName, 'Diffuse') then Sub_004A225C(FDiffuse, X, Y, Z, 0)
  else if SameText(AName, 'Emission') then Sub_004A225C(FEmission, X, Y, Z, 0)
  else if SameText(AName, 'Specular') then Sub_004A225C(FSpecular, X, Y, Z, 0)
  else if SameText(AName, 'Color') then Sub_004A225C(FColor, X, Y, Z, 0);
end;

{ 0x6D3940 }
procedure TXSecMaterialEffect.Sub_004CC794(const AName: AnsiString; const Value: AnsiString);
begin
  if SameText(AName, 'LibMaterialName') then
    Sub_006D2BE8(Value)
  else if SameText(AName, 'MapTexCoordMode') then
    FMapTexCoordMode := TMapTexCoordMode(Byte(Sub_00895358(cMapTexCoordModeNames, Value, Ord(FMapTexCoordMode))))
  else if SameText(AName, 'BlendingMode') then
    FBlendingMode := TBlendingMode(Byte(Sub_00895358(cOSWBlendingModeNames, Value, Ord(FBlendingMode))))
  else if SameText(AName, 'FaceCulling') then
    FFaceCulling := TFaceCulling(Byte(Sub_00895358(cOSWFaceCullingNames, Value, Ord(FFaceCulling))));
end;

{ 0x6D3A88 }
function TXSecMaterialEffect.Sub_004CC728(const AName: AnsiString): Boolean;
begin
  if SameText(AName, 'Multitexture') then Result := FMultitexture
  else if SameText(AName, 'UseAmbient') then Result := FUseAmbient
  else if SameText(AName, 'UseDiffuse') then Result := FUseDiffuse
  else if SameText(AName, 'UseEmission') then Result := FUseEmission
  else if SameText(AName, 'UseSpecular') then Result := FUseSpecular
  else if SameText(AName, 'UseAlphaChannel') then Result := FUseAlphaChannel
  else if SameText(AName, 'UseShininess') then Result := FUseShininess
  else if SameText(AName, 'UseBlendMode') then Result := FUseBlendMode
  else if SameText(AName, 'UseColor') then Result := FUseColor
  else if SameText(AName, 'UseJustColorIfNoLight') then Result := FUseJustColorIfNoLight
  else if SameText(AName, 'UseFrontFace') then Result := FUseFrontFace
  else if SameText(AName, 'UseBackFace') then Result := FUseBackFace
  else if SameText(AName, 'UseIgnoreFog') then Result := FUseIgnoreFog
  else if SameText(AName, 'UseNoLighting') then Result := FUseNoLighting
  else if SameText(AName, 'UseCullFace') then Result := FUseCullFace
  else if SameText(AName, 'RenderDeferred') or SameText(AName, 'Deferred') then Result := Deferred
  else Result := False;
end;

{ 0x6D3DA0 }
function TXSecMaterialEffect.Sub_004CC738(const AName: AnsiString): Integer;
begin
  if SameText(AName, 'Shininess') then
    Result := FShininess
  else
    Result := 0;
end;

{ 0x6D3DD8 }
function TXSecMaterialEffect.Sub_004CC72C(const AName: AnsiString): Single;
begin
  if SameText(AName, 'AlphaChannel') then
    Result := FAlphaChannel
  else
    Result := 0;
end;

{ 0x6D3E1C }
procedure TXSecMaterialEffect.Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single);
begin
  if SameText(AName, 'Ambient') then
  begin X := FAmbient[0]; Y := FAmbient[1]; Z := FAmbient[2]; W := FAmbient[3]; end
  else if SameText(AName, 'Diffuse') then
  begin X := FDiffuse[0]; Y := FDiffuse[1]; Z := FDiffuse[2]; W := FDiffuse[3]; end
  else if SameText(AName, 'Emission') then
  begin X := FEmission[0]; Y := FEmission[1]; Z := FEmission[2]; W := FEmission[3]; end
  else if SameText(AName, 'Specular') then
  begin X := FSpecular[0]; Y := FSpecular[1]; Z := FSpecular[2]; W := FSpecular[3]; end
  else if SameText(AName, 'Color') then
  begin X := FColor[0]; Y := FColor[1]; Z := FColor[2]; W := FColor[3]; end
  else
  begin X := 0; Y := 0; Z := 0; W := 0; end;
end;

{ 0x6D3F94 }
procedure TXSecMaterialEffect.Sub_004CC768(const AName: AnsiString; var X, Y, Z: Single);
begin
  if SameText(AName, 'Ambient') then
  begin X := FAmbient[0]; Y := FAmbient[1]; Z := FAmbient[2]; end
  else if SameText(AName, 'Diffuse') then
  begin X := FDiffuse[0]; Y := FDiffuse[1]; Z := FDiffuse[2]; end
  else if SameText(AName, 'Emission') then
  begin X := FEmission[0]; Y := FEmission[1]; Z := FEmission[2]; end
  else if SameText(AName, 'Specular') then
  begin X := FSpecular[0]; Y := FSpecular[1]; Z := FSpecular[2]; end
  else if SameText(AName, 'Color') then
  begin X := FColor[0]; Y := FColor[1]; Z := FColor[2]; end
  else
  begin X := 0; Y := 0; Z := 0; end;
end;

{ 0x6D40DC }
function TXSecMaterialEffect.Sub_004CC73C(const AName: AnsiString): AnsiString;
begin
  if SameText(AName, 'LibMaterialName') then Result := FLibMaterialName
  else if SameText(AName, 'MapTexCoordMode') then Result := cMapTexCoordModeNames[FMapTexCoordMode]
  else if SameText(AName, 'BlendingMode') then Result := cOSWBlendingModeNames[FBlendingMode]
  else if SameText(AName, 'FaceCulling') then Result := cOSWFaceCullingNames[FFaceCulling]
  else Result := '';
end;

{ 0x6D41E0 }
function TXSecMaterialEffect.Sub_004CC5FC(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    SetName(Node.Sub_00896BAC('Name', Name));
    FMultitexture := Node.Sub_008967B4('Multitexture', FMultitexture);
    FMapTexCoordMode := TMapTexCoordMode(Byte(Sub_00895358(cMapTexCoordModeNames,
      Node.Sub_00896BAC('MapTexCoordMode', ''), Ord(FMapTexCoordMode))));
    Sub_006D2BE8(Node.Sub_00896BAC('LibMaterialName', FLibMaterialName));
    FAmbient := Node.Sub_00896CD4('Ambient', FAmbient, 4);
    FDiffuse := Node.Sub_00896CD4('Diffuse', FDiffuse, 4);
    FEmission := Node.Sub_00896CD4('Emission', FEmission, 4);
    FSpecular := Node.Sub_00896CD4('Specular', FSpecular, 4);
    FAlphaChannel := Node.Sub_00896B1C('AlphaChannel', FAlphaChannel);
    FShininess := Node.Sub_00896A8C('Shininess', FShininess);
    FColor := Node.Sub_00896CD4('Color', FColor, 4);
    FBlendingMode := TBlendingMode(Byte(Sub_00895358(cOSWBlendingModeNames, Node.Sub_00896BAC('BlendingMode', ''),
      Ord(FBlendingMode))));
    FFaceCulling := TFaceCulling(Byte(Sub_00895358(cOSWFaceCullingNames, Node.Sub_00896BAC('FaceCulling', ''),
      Ord(FFaceCulling))));
    FUseAmbient := Node.Sub_008967B4('UseAmbient', FUseAmbient);
    FUseDiffuse := Node.Sub_008967B4('UseDiffuse', FUseDiffuse);
    FUseEmission := Node.Sub_008967B4('UseEmission', FUseEmission);
    FUseSpecular := Node.Sub_008967B4('UseSpecular', FUseSpecular);
    FUseAlphaChannel := Node.Sub_008967B4('UseAlphaChannel', FUseAlphaChannel);
    FUseShininess := Node.Sub_008967B4('UseShininess', FUseShininess);
    FUseBlendMode := Node.Sub_008967B4('UseBlendMode', FUseBlendMode);
    FUseColor := Node.Sub_008967B4('UseColor', FUseColor);
    FUseJustColorIfNoLight := Node.Sub_008967B4('UseJustColorIfNoLight', FUseJustColorIfNoLight);
    FUseFrontFace := Node.Sub_008967B4('UseFrontFace', FUseFrontFace);
    FUseBackFace := Node.Sub_008967B4('UseBackFace', FUseBackFace);
    FUseIgnoreFog := Node.Sub_008967B4('UseIgnoreFog', FUseIgnoreFog);
    FUseNoLighting := Node.Sub_008967B4('UseNoLighting', FUseNoLighting);
    FUseCullFace := Node.Sub_008967B4('UseCullFace', FUseCullFace);
    if Node.Sub_0089847C('RenderDeferred') then
      Sub_004CC92C(Node.Sub_008967B4('RenderDeferred', Deferred))
    else
      Sub_004CC92C(Node.Sub_008967B4('Deferred', Deferred));
    Result := True;
  end
  else
    Result := False;
end;

{ 0x6D47B0 }
function TXSecMaterialEffect.Sub_004CC670(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    Node.Sub_008971C4('ClassName', ClassName);
    Node.Sub_008971C4('Name', Name);
    Node.Sub_00896E90('Multitexture', FMultitexture);
    Node.Sub_008971C4('MapTexCoordMode', cMapTexCoordModeNames[FMapTexCoordMode]);
    Node.Sub_008971C4('LibMaterialName', FLibMaterialName);
    Node.Sub_008972DC('Ambient', FAmbient, 4);
    Node.Sub_008972DC('Diffuse', FDiffuse, 4);
    Node.Sub_008972DC('Emission', FEmission, 4);
    Node.Sub_008972DC('Specular', FSpecular, 4);
    Node.Sub_0089713C('AlphaChannel', FAlphaChannel);
    Node.Sub_008970B0('Shininess', FShininess);
    Node.Sub_008972DC('Color', FColor, 4);
    Node.Sub_008971C4('BlendingMode', cOSWBlendingModeNames[FBlendingMode]);
    Node.Sub_008971C4('FaceCulling', cOSWFaceCullingNames[FFaceCulling]);
    Node.Sub_00896E90('UseAmbient', FUseAmbient);
    Node.Sub_00896E90('UseDiffuse', FUseDiffuse);
    Node.Sub_00896E90('UseEmission', FUseEmission);
    Node.Sub_00896E90('UseSpecular', FUseSpecular);
    Node.Sub_00896E90('UseAlphaChannel', FUseAlphaChannel);
    Node.Sub_00896E90('UseShininess', FUseShininess);
    Node.Sub_00896E90('UseBlendMode', FUseBlendMode);
    Node.Sub_00896E90('UseColor', FUseColor);
    Node.Sub_00896E90('UseJustColorIfNoLight', FUseJustColorIfNoLight);
    Node.Sub_00896E90('UseFrontFace', FUseFrontFace);
    Node.Sub_00896E90('UseBackFace', FUseBackFace);
    Node.Sub_00896E90('UseIgnoreFog', FUseIgnoreFog);
    Node.Sub_00896E90('UseNoLighting', FUseNoLighting);
    Node.Sub_00896E90('UseCullFace', FUseCullFace);
    Node.Sub_00896E90('Deferred', Deferred);
    Result := True;
  end
  else
    Result := False;
end;

{ 0x6D4C78 }
procedure TXSecMaterialEffect.Sub_006D4C78(var rci: TRenderContextInfo);
begin
  FApplied := False;
  if rci.ignoreMaterials then
    Exit;
  if Sub_006D5830 then
  begin
    FSavedDepthFunc := Ord(rci.GLStates.DepthFunc);
    rci.GLStates.Sub_0088FB14(cfLEqual);
    FLibMaterial.Sub_004F00DC(rci);
  end;
  if FUseCullFace then
  begin
    FSavedCull := stCullFace in rci.GLStates.States;
    if stCullFace in rci.GLStates.States then
    begin
      case FFaceCulling of
        fcBufferDefault:
          if not rci.bufferFaceCull then
            rci.GLStates.Sub_0088F148(stCullFace);
        fcNoCull:
          rci.GLStates.Sub_0088F148(stCullFace);
      end;
    end
    else
    begin
      case FFaceCulling of
        fcBufferDefault:
          if rci.bufferFaceCull then
            rci.GLStates.Sub_0088F0F0(stCullFace);
        fcCull:
          rci.GLStates.Sub_0088F0F0(stCullFace);
      end;
    end;
    FApplied := True;
  end;
  if FUseBlendMode and not rci.ignoreBlendingRequests then
  begin
    FSavedBlend := stBlend in rci.GLStates.States;
    FSavedAlphaTest := stAlphaTest in rci.GLStates.States;
    FSavedBlendSrc := rci.GLStates.BlendSrcAlpha;
    FSavedBlendDst := rci.GLStates.BlendDstAlpha;
    FSavedAlphaFunc := rci.GLStates.AlphaFunc;
    FSavedAlphaRef := rci.GLStates.AlphaRef;
    case FBlendingMode of
      bmOpaque:
        begin
          rci.GLStates.Sub_0088F148(stBlend);
          rci.GLStates.Sub_0088F148(stAlphaTest);
        end;
      bmTransparency:
        begin
          rci.GLStates.Sub_0088F0F0(stBlend);
          rci.GLStates.Sub_0088F0F0(stAlphaTest);
          rci.GLStates.Sub_0088FB78(bfSrcAlpha, bfOneMinusSrcAlpha);
        end;
      bmAdditive:
        begin
          rci.GLStates.Sub_0088F0F0(stBlend);
          rci.GLStates.Sub_0088F0F0(stAlphaTest);
          rci.GLStates.Sub_0088FB78(bfSrcAlpha, bfOne);
        end;
      bmAlphaTest50:
        begin
          rci.GLStates.Sub_0088F148(stBlend);
          rci.GLStates.Sub_0088F148(stAlphaTest);
          rci.GLStates.Sub_0088F0F0(stAlphaTest);
          rci.GLStates.Sub_0088FB34(cfGEqual, 0.5);
        end;
      bmAlphaTest100:
        begin
          rci.GLStates.Sub_0088F148(stBlend);
          rci.GLStates.Sub_0088F148(stAlphaTest);
          rci.GLStates.Sub_0088F0F0(stAlphaTest);
          rci.GLStates.Sub_0088FB34(cfGEqual, 1.0);
        end;
      bmModulate:
        begin
          rci.GLStates.Sub_0088F0F0(stBlend);
          rci.GLStates.Sub_0088F0F0(stAlphaTest);
          rci.GLStates.Sub_0088FB78(bfDstColor, bfZero);
        end;
    end;
    FApplied := True;
  end;
  if FUseIgnoreFog then
  begin
    FSavedFog := stFog in rci.GLStates.States;
    if FSavedFog then
    begin
      rci.GLStates.Sub_0088F148(stFog);
      Inc(rci.fogDisabledCounter);
      FApplied := True;
    end;
  end;
  FSavedFrontEmission := rci.GLStates.Sub_0088F750($404);
  FSavedFrontAmbient := rci.GLStates.Sub_0088F764($404);
  FSavedFrontDiffuse := rci.GLStates.Sub_0088F778($404);
  FSavedFrontSpecular := rci.GLStates.Sub_0088F78C($404);
  FSavedBackEmission := rci.GLStates.Sub_0088F750($405);
  FSavedBackAmbient := rci.GLStates.Sub_0088F764($405);
  FSavedBackDiffuse := rci.GLStates.Sub_0088F778($405);
  FSavedBackSpecular := rci.GLStates.Sub_0088F78C($405);
  FSavedFrontShininess := rci.GLStates.Sub_0088F7B4($404);
  FSavedBackShininess := rci.GLStates.Sub_0088F7B4($405);
  if (FUseJustColorIfNoLight and not (stLighting in rci.GLStates.States)) or FUseNoLighting then
  begin
    FSavedColorMaterial := stColorMaterial in rci.GLStates.States;
    FSavedColorFace := rci.GLStates.ColorMaterialFace;
    FSavedColorMode := rci.GLStates.ColorMaterialMode;
    glGetFloatv($B00, @FSavedColor);
    rci.GLStates.Sub_0088F0F0(stColorMaterial);
    rci.GLStates.Sub_0088FC8C($408, $1602);
    glColor4fv(@FColor);
    FSavedColorAlphaRef := rci.GLStates.AlphaRef;
    FSavedColorAlphaFunc := rci.GLStates.AlphaFunc;
    if (stBlend in rci.GLStates.States) and (stAlphaTest in rci.GLStates.States) and
      not rci.ignoreBlendingRequests and (cOneTenth + FSavedColorAlphaRef > FColor[3]) then
      rci.GLStates.Sub_0088FB34(FSavedColorAlphaFunc, FColor[3] - cOneTenth);
    FApplied := True;
  end
  else
  begin
    if FUseAmbient then
    begin
      if FUseFrontFace then rci.GLStates.Sub_0088F608($404, FAmbient);
      if FUseBackFace then rci.GLStates.Sub_0088F608($405, FAmbient);
      FApplied := True;
    end;
    if FUseDiffuse then
    begin
      if FUseFrontFace then rci.GLStates.Sub_0088F650($404, FDiffuse);
      if FUseBackFace then rci.GLStates.Sub_0088F650($405, FDiffuse);
      FSavedDiffuseAlphaRef := rci.GLStates.AlphaRef;
      FSavedDiffuseAlphaFunc := rci.GLStates.AlphaFunc;
      if (stBlend in rci.GLStates.States) and (stAlphaTest in rci.GLStates.States) and
        not rci.ignoreBlendingRequests and (cOneTenth + FSavedDiffuseAlphaRef > FDiffuse[3]) then
        rci.GLStates.Sub_0088FB34(FSavedDiffuseAlphaFunc, FDiffuse[3] - cOneTenth);
      FApplied := True;
    end;
    if FUseEmission then
    begin
      if FUseFrontFace then rci.GLStates.Sub_0088F5C0($404, FEmission);
      if FUseBackFace then rci.GLStates.Sub_0088F5C0($405, FEmission);
      FApplied := True;
    end;
    if FUseSpecular then
    begin
      if FUseFrontFace then rci.GLStates.Sub_0088F698($404, FSpecular);
      if FUseBackFace then rci.GLStates.Sub_0088F698($405, FSpecular);
      FApplied := True;
    end;
    if FUseAlphaChannel then
    begin
      if FUseFrontFace then rci.GLStates.Sub_0088F6E0($404, FAlphaChannel);
      if FUseBackFace then rci.GLStates.Sub_0088F6E0($405, FAlphaChannel);
      FSavedChannelAlphaRef := rci.GLStates.AlphaRef;
      FSavedChannelAlphaFunc := rci.GLStates.AlphaFunc;
      if (stBlend in rci.GLStates.States) and (stAlphaTest in rci.GLStates.States) and
        not rci.ignoreBlendingRequests and (cOneTenth + FSavedChannelAlphaRef > FAlphaChannel) then
        rci.GLStates.Sub_0088FB34(FSavedChannelAlphaFunc, FAlphaChannel - cOneTenth);
      FApplied := True;
    end;
    if FUseShininess then
    begin
      if FUseFrontFace then rci.GLStates.Sub_0088F720($404, FShininess);
      if FUseBackFace then rci.GLStates.Sub_0088F720($405, FShininess);
      FApplied := True;
    end;
    if FUseColor then
    begin
      FSavedColorMaterial := stColorMaterial in rci.GLStates.States;
      FSavedColorFace := rci.GLStates.ColorMaterialFace;
      FSavedColorMode := rci.GLStates.ColorMaterialMode;
      glGetFloatv($B00, @FSavedColor);
      rci.GLStates.Sub_0088F0F0(stColorMaterial);
      rci.GLStates.Sub_0088FC8C($408, $1602);
      glColor4fv(@FColor);
      FSavedColorAlphaRef := rci.GLStates.AlphaRef;
      FSavedColorAlphaFunc := rci.GLStates.AlphaFunc;
      if (stBlend in rci.GLStates.States) and (stAlphaTest in rci.GLStates.States) and
        not rci.ignoreBlendingRequests and (cOneTenth + FSavedColorAlphaRef > FColor[3]) then
        rci.GLStates.Sub_0088FB34(FSavedColorAlphaFunc, FColor[3] - cOneTenth);
      FApplied := True;
    end;
  end;
  if Sub_006D5844 then
  begin
    FLibMaterial.FMaterial.GetTexture.Sub_004ECBB8(rci, FLibMaterial);
    Sub_004BE924;
    Sub_004BE9F8(Ord(FMapTexCoordMode));
  end;
end;

{ 0x6D549C }
procedure TXSecMaterialEffect.Sub_006D549C(var rci: TRenderContextInfo);
var
  O: TOSWBaseSceneObject;
begin
  if FApplied then
  begin
    if Sub_006D5844 then
    begin
      Sub_004BE960;
      FLibMaterial.FMaterial.GetTexture.Sub_004ECBC8(rci, FLibMaterial);
    end;
    if (FUseJustColorIfNoLight and not (stLighting in rci.GLStates.States)) or FUseNoLighting then
    begin
      glColor4fv(@FSavedColor);
      rci.GLStates.Sub_0088FC8C(FSavedColorFace, FSavedColorMode);
      rci.GLStates.Sub_0088F0E0(stColorMaterial, FSavedColorMaterial);
      rci.GLStates.Sub_0088FB34(FSavedColorAlphaFunc, FSavedColorAlphaRef);
    end
    else
    begin
      if FUseAmbient then
      begin
        if FUseFrontFace then rci.GLStates.Sub_0088F608($404, FSavedFrontAmbient);
        if FUseBackFace then rci.GLStates.Sub_0088F608($405, FSavedBackAmbient);
      end;
      if FUseDiffuse then
      begin
        if FUseFrontFace then rci.GLStates.Sub_0088F650($404, FSavedFrontDiffuse);
        if FUseBackFace then rci.GLStates.Sub_0088F650($405, FSavedBackDiffuse);
        rci.GLStates.Sub_0088FB34(FSavedDiffuseAlphaFunc, FSavedDiffuseAlphaRef);
      end;
      if FUseEmission then
      begin
        if FUseFrontFace then rci.GLStates.Sub_0088F5C0($404, FSavedFrontEmission);
        if FUseBackFace then rci.GLStates.Sub_0088F5C0($405, FSavedBackEmission);
      end;
      if FUseSpecular then
      begin
        if FUseFrontFace then rci.GLStates.Sub_0088F698($404, FSavedFrontSpecular);
        if FUseBackFace then rci.GLStates.Sub_0088F698($405, FSavedBackSpecular);
      end;
      if FUseAlphaChannel then
      begin
        { the game restores the saved diffuse colours for the alpha channel }
        if FUseFrontFace then rci.GLStates.Sub_0088F650($404, FSavedFrontDiffuse);
        if FUseBackFace then rci.GLStates.Sub_0088F650($405, FSavedBackDiffuse);
        rci.GLStates.Sub_0088FB34(FSavedChannelAlphaFunc, FSavedChannelAlphaRef);
      end;
      if FUseShininess then
      begin
        if FUseFrontFace then rci.GLStates.Sub_0088F720($404, FSavedFrontShininess);
        if FUseBackFace then rci.GLStates.Sub_0088F720($405, FSavedBackShininess);
      end;
      if FUseColor then
      begin
        glColor4fv(@FSavedColor);
        rci.GLStates.Sub_0088FC8C(FSavedColorFace, FSavedColorMode);
        rci.GLStates.Sub_0088F0E0(stColorMaterial, FSavedColorMaterial);
        rci.GLStates.Sub_0088FB34(FSavedColorAlphaFunc, FSavedColorAlphaRef);
      end;
    end;
    if FUseIgnoreFog and FSavedFog then
    begin
      if rci.fogDisabledCounter > 0 then
        Dec(rci.fogDisabledCounter);
      if rci.fogDisabledCounter = 0 then
        rci.GLStates.Sub_0088F0F0(stFog);
    end;
    if FUseBlendMode and not rci.ignoreBlendingRequests then
    begin
      rci.GLStates.Sub_0088F0E0(stBlend, FSavedBlend);
      rci.GLStates.Sub_0088F0E0(stAlphaTest, FSavedAlphaTest);
      rci.GLStates.Sub_0088FB78(FSavedBlendSrc, FSavedBlendDst);
      rci.GLStates.Sub_0088FB34(FSavedAlphaFunc, FSavedAlphaRef);
    end;
    if FUseCullFace and ((stCullFace in rci.GLStates.States) <> FSavedCull) then
      rci.GLStates.Sub_0088F0E0(stCullFace, FSavedCull);
    if Sub_006D5830 then
    begin
      FLibMaterial.Sub_004F025C(rci);
      rci.GLStates.Sub_0088FB14(Byte(FSavedDepthFunc));
      if rci.currentLibMaterial <> nil then
        rci.currentLibMaterial.Sub_004F00DC(rci)
      else
      begin
        O := Sub_004CC5C8;
        if (O <> nil) and O.ClassType.InheritsFrom(TOSWCustomSceneObject) then
          TOSWCustomSceneObject(O).Material.Sub_004EF810(rci);
      end;
    end;
  end;
  FApplied := False;
end;

{ 0x6D5830 }
function TXSecMaterialEffect.Sub_006D5830: Boolean;
begin
  Result := not FMultitexture and (FLibMaterial <> nil);
end;

{ 0x6D5844 }
function TXSecMaterialEffect.Sub_006D5844: Boolean;
begin
  Result := FMultitexture and (FLibMaterial <> nil);
end;

{ 0x6D5858 }
procedure TXSecMaterialEffect.Sub_004CCB50(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  if FMultitexture then
    Sub_006D4C78(rci);
end;

{ 0x6D5868 }
procedure TXSecMaterialEffect.Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  if FMultitexture then
    Sub_006D549C(rci)
  else if not rci.ignoreMaterials then
  begin
    Sub_006D4C78(rci);
    if Sub_004CC5C8 <> nil then
      Sub_004CC5C8.Sub_004CBF58(rci, True, False);
    Sub_006D549C(rci);
  end;
end;

{ ============================================================ TXRenderDeferredEffect }

{ 0x6D58B8: Deferred is set before the inherited constructor runs }
constructor TXRenderDeferredEffect.Create(AOwner: TOSWCollection);
begin
  Sub_004CC92C(True);
  inherited Create(AOwner);
end;

{ 0x6D58FC }
class function TXRenderDeferredEffect.FriendlyName: AnsiString;
begin
  Result := 'RenderDeferredEffect';
end;

{ 0x6D5930 }
class function TXRenderDeferredEffect.FriendlyDescription: AnsiString;
begin
  Result := 'Render Deferred Effect';
end;

{ 0x6D5964 }
class function TXRenderDeferredEffect.UniqueItem: Boolean;
begin
  Result := True;
end;

{ ============================================================ TXTLFAnimationEffect }

{ 0x6D5968: the owner calls run before the inherited constructor }
constructor TXTLFAnimationEffect.Create(AOwner: TOSWCollection);
var
  N: Integer;
begin
  FFullHierarchy := True;
  if Sub_004CC5C8 <> nil then
  begin
    Sub_004CC5C8.Sub_004C9DF0(False);
    if Sub_004CC5C8 is TXGameObject then
    begin
      N := 0;
      TXGameObject(Sub_004CC5C8).Sub_007CFD08.Sub_007CFDE0(N);
    end;
  end;
  inherited Create(AOwner);
end;

{ 0x6D59F8 }
procedure TXTLFAnimationEffect.Assign(Source: TPersistent);
begin
  if Source is TXTLFAnimationEffect then
    FFullHierarchy := TXTLFAnimationEffect(Source).FFullHierarchy;
  inherited Assign(Source);
end;

{ 0x6D5A24 }
class function TXTLFAnimationEffect.FriendlyName: AnsiString;
begin
  Result := 'TLFAnimationEffect';
end;

{ 0x6D5A54 }
class function TXTLFAnimationEffect.FriendlyDescription: AnsiString;
begin
  Result := 'TLF Animation Effect';
end;

{ 0x6D5A88 }
class function TXTLFAnimationEffect.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x6D5A8C: any name sets FullHierarchy }
procedure TXTLFAnimationEffect.Sub_004CC784(const AName: AnsiString; Value: Boolean);
begin
  FFullHierarchy := Value;
end;

{ 0x6D5A90: any name reads FullHierarchy }
function TXTLFAnimationEffect.Sub_004CC728(const AName: AnsiString): Boolean;
begin
  Result := FFullHierarchy;
end;

{ 0x6D5A94 }
function TXTLFAnimationEffect.Sub_004CC5FC(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    SetName(Node.Sub_00896BAC('Name', Name));
    FFullHierarchy := Node.Sub_008967B4('FullHierarchy', FFullHierarchy);
    Result := True;
  end
  else
    Result := False;
end;

{ 0x6D5B34 }
function TXTLFAnimationEffect.Sub_004CC670(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    Node.Sub_008971C4('ClassName', ClassName);
    Node.Sub_008971C4('Name', Name);
    Node.Sub_00896E90('FullHierarchy', FFullHierarchy);
    Result := True;
  end
  else
    Result := False;
end;

{ 0x6D5D0C }
procedure TXTLFAnimationEffect.Sub_004CCB50(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
var
  G: TXGameObject;
  M: TMatrix;
  A: TXLODProxyActor;
  B: TXLODActor;
  T: Single;
  M1, M2: TMatrix;

  { 0x6D5C0C: places the children 1.. of Obj by the frame matrix (recursively with FullHierarchy) }
  procedure Sub_006D5C0C(Obj: TOSWBaseSceneObject);
  var
    I, N: Integer;
    C: TOSWBaseSceneObject;
    Local, Inv, Tmp: TMatrix;
  begin
    N := Obj.Sub_004C9D90 - 1;
    if N <= 0 then
      Exit;
    for I := 1 to N do
    begin
      C := Obj.Sub_004C9D70(I);
      Local[0] := Sub_004A36F8(C.Sub_004CA574, C.FScaling.FCoords[0]);
      Local[1] := Sub_004A36F8(C.FUp.FCoords, C.FScaling.FCoords[1]);
      Local[2] := Sub_004A36F8(C.FDirection.FCoords, C.FScaling.FCoords[2]);
      Sub_004A229C(Local[3], C.FPosition.FCoords);
      C.Sub_004C9DF0(False);
      Inv := G.Sub_004CC268;
      Tmp := Sub_004A405C(Inv, M);
      Inv := Sub_004A405C(Tmp, Local);
      C.Sub_004CA110(Inv);
      if FFullHierarchy then
        Sub_006D5C0C(C);
    end;
  end;

begin
  if (Sub_004CC5C8 <> nil) and (Sub_004CC5C8 is TXGameObject) then
  begin
    G := TXGameObject(Sub_004CC5C8);
    B := G.FActor.FMasterObject;
    if (Ord(B.FReference) = 3) and (B.TransformationFrameList.Sub_004F8010 > 0) then
    begin
      A := G.FActor;
      if A.FField0959 > -1 then
      begin
        T := Sub_004A6E64((A.FEndFrame - (A.FField0959 + A.FFrameDelta)) / (A.FEndFrame - A.FStartFrame), 0, 1);
        M1 := A.FMasterObject.Sub_005530DC(A.FCurrentFrame);
        M2 := A.FMasterObject.Sub_005530DC(A.FField0959);
        M := Sub_004A2C34(M1, M2, T);
      end
      else
        M := A.FMasterObject.Sub_005530DC(A.FCurrentFrame);
      Sub_006D5C0C(G);
    end;
  end;
end;

{ ============================================================ TXAlphaFadeAroundEffect }

{ 0x6D5E54 }
function TXAlphaFadeAroundEffect.Sub_006D5E54(O: TOSWBaseSceneObject): Boolean;
var
  G: TXGameObject;
  Tag: Integer;
  R: TObject;
begin
  if (O = nil) or (O = Sub_004CC5C8) then
    Result := False
  else if O is TXGameObject then
  begin
    G := TXGameObject(O);
    R := G.Sub_007C73FC;
    if R <> nil then
      Tag := TXRace(G.Sub_007C73FC).FTag
    else
      Tag := 0;
    Result := False;
    if FFilterVisible and not O.FVisible then
      Exit;
    if (FFilterBoundMin <> 0) and NotTrue(O.Sub_004CA7DC > FFilterBoundMin) then
      Exit;
    if (FFilterBoundMax <> 0) and (O.Sub_004CA7DC >= FFilterBoundMax) then   { 6D5F04, 6D5FF8, jae: not with NaN }
      Exit;
    if not (((FConditRaceTag = cfExclude) and (FFilterRaceTag.Sub_004AA714(Tag) = -1)) or
      ((FConditRaceTag = cfInclude) and (FFilterRaceTag.Sub_004AA714(Tag) <> -1))) then
      Exit;
    if not (((FConditPlrName = cfExclude) and (FFilterPlrName.IndexOf(G.Sub_007C7E58) = -1)) or
      ((FConditPlrName = cfInclude) and (FFilterPlrName.IndexOf(G.Sub_007C7E58) <> -1))) then
      Exit;
    if not (((FConditBasName = cfExclude) and (FFilterBasName.IndexOf(G.Sub_007C7DB8) = -1)) or
      ((FConditBasName = cfInclude) and (FFilterBasName.IndexOf(G.Sub_007C7DB8) <> -1))) then
      Exit;
    Result := True;
  end
  else
  begin
    Result := False;
    if FFilterVisible and not O.FVisible then
      Exit;
    if (FFilterBoundMin <> 0) and NotTrue(O.Sub_004CA7DC > FFilterBoundMin) then
      Exit;
    if (FFilterBoundMax <> 0) and (O.Sub_004CA7DC >= FFilterBoundMax) then   { 6D5F04, 6D5FF8, jae: not with NaN }
      Exit;
    Result := True;
  end;
end;

{ 0x6D6030 }
function TXAlphaFadeAroundEffect.Sub_006D6030: Boolean;
begin
  Result := not FDistXZ;
end;

{ 0x6D6038 }
procedure TXAlphaFadeAroundEffect.Sub_006D6038(Value: Boolean);
begin
  FDistXZ := not Value;
end;

{ 0x6D6040 }
function TXAlphaFadeAroundEffect.Sub_006D6040(O: TOSWBaseSceneObject): TXLifeColorEffect;
var
  I: Integer;
begin
  if (O <> nil) and O.Sub_004CC458 then
  begin
    I := Sub_004C4C38(O.GetEffects, FKeyEff, TXLifeColorEffect);
    if (I >= 0) and (I < O.GetEffects.Count) then
      Result := TXLifeColorEffect(O.GetEffects.Sub_004CCCA0(I))
    else
      Result := nil;
  end
  else
    Result := nil;
end;

{ 0x6D6098 }
function TXAlphaFadeAroundEffect.Sub_006D6098(O: TOSWBaseSceneObject; Alpha: Single): TXLifeColorEffect;
var
  I: Integer;
  F: Single;
  K: TXLifeColor;
begin
  Result := Sub_006D6040(O);
  if Result = nil then
  begin
    if O.GetEffects.CanAdd(TXLifeColorEffect) then
    begin
      Result := TXLifeColorEffect(Sub_004C4A74(O.GetEffects, TXLifeColorEffect));
      Result.SetName(FKeyEff);
      Result.Sub_006CD350(False);
      Result.Sub_006CD370(False);
      Result.Sub_006CD390(False);
      Result.Sub_006CD3B0(False);
      Result.Sub_006CD3F0(False);
      Result.Sub_006CD410(False);
      Result.Sub_006CD430(False);
      Result.Sub_006CD450(False);
      Result.Sub_006CD490(False);
      Result.Sub_006CD4B0(False);
      Result.Sub_006CD508(False);
      Result.Sub_006CD528(False);
      Result.Sub_006CD548(False);
      Result.Sub_006CD3D0(True);
      Result.Sub_006CD470(True);
      Result.Sub_006CD4D0(True);
      Result.Sub_006CD4EC(True);
      Result.FBlendingMode := bmTransparency;
      Result.Sub_004CC92C(True);
      Result.FLoop := False;
      Result.FLoopBackward := False;
      Result.FOnEndReachedFreeEffect := False;
      Result.FEnable := True;
      Result.FDeltaTime := 0;
      K := Result.Sub_006D2B14;
      K.FAlphaChannel := FStartAlpha;
      K.FTime := FLerpTime;
      K := Result.Sub_006D2B14;
      K.FAlphaChannel := Alpha;
      K.FTime := 0;
      Result.FCurrIndex := 0;
    end;
  end
  else if (Result.Sub_006CDA30 <> Alpha) or Result.FOnEndReachedFreeEffect then
  begin
    F := Sub_004A2B6C(Result.Sub_006CD9F4, Result.Sub_006CDA30, Result.FDeltaTime);
    Result.Sub_006D2B50;
    K := Result.Sub_006D2B14;
    K.FAlphaChannel := F;
    K.FTime := FLerpTime;
    K := Result.Sub_006D2B14;
    K.FAlphaChannel := Alpha;
    K.FTime := 0;
    Result.FCurrIndex := 0;
    Result.FDeltaTime := 0;
    Result.FOnEndReachedFreeEffect := False;
  end;
  if FFadeChildren and (O <> nil) and (Result <> nil) then
  begin
    if O is TXGameObject then
    begin
      for I := 1 to O.Sub_004C9D90 - 1 do
        Sub_006D6098(O.Sub_004C9D70(I), Alpha);
    end
    else
      for I := 0 to O.Sub_004C9D90 - 1 do
        Sub_006D6098(O.Sub_004C9D70(I), Alpha);
  end;
end;

{ 0x6D62EC }
function TXAlphaFadeAroundEffect.Sub_006D62EC(O: TOSWBaseSceneObject): TXLifeColorEffect;
var
  I: Integer;
  F: Single;
  K: TXLifeColor;
begin
  Result := Sub_006D6040(O);
  if (Result <> nil) and not Result.FOnEndReachedFreeEffect then
  begin
    F := Sub_004A2B6C(Result.Sub_006CD9F4, Result.Sub_006CDA30, Result.FDeltaTime);
    if Result.Sub_006CD708 <> nil then
      Result.Sub_006CD708.FTime := 0;
    if Result.Sub_006CD744 <> nil then
      Result.Sub_006CD744.FAlphaChannel := F;
    K := Result.Sub_006D2AF0(Result.Sub_006D2B5C - 1);
    if K <> nil then
      K.FTime := FLerpTime;
    K := Result.Sub_006D2B14;
    K.FAlphaChannel := FStartAlpha;
    K.FTime := 0;
    Result.FOnEndReachedFreeEffect := True;
  end;
  if FFadeChildren and (O <> nil) then
  begin
    if O is TXGameObject then
    begin
      for I := 1 to O.Sub_004C9D90 - 1 do
        Sub_006D62EC(O.Sub_004C9D70(I));
    end
    else
      for I := 0 to O.Sub_004C9D90 - 1 do
        Sub_006D62EC(O.Sub_004C9D70(I));
  end;
end;

{ 0x6D6424 }
function TXAlphaFadeAroundEffect.Sub_006D6424(O: TOSWBaseSceneObject): Single;
var
  Own: TOSWBaseSceneObject;
begin
  Own := Sub_004CC5C8;
  if (Own <> nil) and (O <> nil) then
  begin
    if FDistXZ then
      Result := Sub_004A39B0(Own.Sub_004CA428, O.Sub_004CA428)
    else
      Result := Sub_004A3930(Own.Sub_004CA428, O.Sub_004CA428);
    if FDistBoundingObj then
      Result := Result - O.Sub_004CA7DC * FScaleBoundingObj;
    if FDistBoundingOwn then
      Result := Result - Own.Sub_004CA7DC * FScaleBoundingOwn;
    if Result < FMinDist then
      Result := FMinDist;
  end
  else
    Result := FMaxDist * FMaxDist;
end;

{ 0x6D64F8 }
procedure TXAlphaFadeAroundEffect.Sub_006D64F8;
begin
  while FObjects.Count > 0 do
    Sub_006D6770(0);
end;

{ 0x6D6514 }
procedure TXAlphaFadeAroundEffect.Sub_006D6514;
var
  I: Integer;
  D: Single;
  O: TOSWBaseSceneObject;
  Own: TOSWBaseSceneObject;
  L: TPersistentObjectList;
begin
  for I := FObjects.Count - 1 downto 0 do
  begin
    O := TOSWBaseSceneObject(FObjects.List^[I]);
    D := Sub_006D6424(O);
    if (D > FMaxDist) or not Sub_006D5E54(O) then
      Sub_006D6770(I);
  end;
  Own := Sub_004CC5C8;
  L := TPersistentObjectList.Create;
  if (GProject <> nil) and (Own <> nil) then
    GProject.Sub_00710238.QueryActors(L, False, Own.Sub_004CA428[0], Own.Sub_004CA428[2], FRadius, False, nil, -1,
      nil, False, False, False, False, False, False);
  for I := 0 to L.Count - 1 do
  begin
    O := TOSWBaseSceneObject(L.List^[I]);
    D := Sub_006D6424(O);
    if (D <= FMaxDist) and Sub_006D5E54(O) then
      Sub_006D66BC(O);
  end;
  L.Free;
end;

{ 0x6D6638 }
function TXAlphaFadeAroundEffect.Sub_006D6638(O: TOSWBaseSceneObject): Single;
var
  D, U: Single;
begin
  if (Sub_004CC5C8 <> nil) and (O <> nil) then
  begin
    D := Sub_006D6424(O);
    if D > FMaxDist then
      D := FMaxDist;
    U := (D - FMinDist) / (FMaxDist - FMinDist);
    Result := Sub_004A6E64(Sub_004A2B6C(FMinAlpha, FMaxAlpha, U), FMinAlpha, FMaxAlpha);
  end
  else
    Result := FMaxAlpha;
end;

{ 0x6D66BC: the game returns an uninitialised byte }
function TXAlphaFadeAroundEffect.Sub_006D66BC(O: TOSWBaseSceneObject): Boolean;
var
  Own: TOSWBaseSceneObject;
  A: Single;
  E: TXLifeColorEffect;
begin
  Result := False;
  Own := Sub_004CC5C8;
  if (Own <> nil) and (O <> nil) then
  begin
    A := Sub_006D6638(O);
    E := Sub_006D6040(O);
    if (E = nil) or (E.F13C = nil) or E.FOnEndReachedFreeEffect or (Own = E.F13C) or (E.Sub_006D2B64 > A) then
    begin
      E := Sub_006D6098(O, A);
      if E <> nil then
        E.F13C := Own;
    end;
    if (E <> nil) and (FObjects.Sub_0089DF38(O) = -1) then
    begin
      FObjects.Sub_0089DD90(O);
      E.Sub_006CDC44(Sub_006D67E4);
    end;
  end;
end;

{ 0x6D6770 }
procedure TXAlphaFadeAroundEffect.Sub_006D6770(Index: Integer);
var
  O: TOSWBaseSceneObject;
  E: TXLifeColorEffect;
begin
  if (Index >= 0) and (Index < FObjects.Count) then
  begin
    O := TOSWBaseSceneObject(FObjects.List^[Index]);
    E := Sub_006D6040(O);
    if (E <> nil) and (Sub_004CC5C8 = E.F13C) then
    begin
      Sub_006D62EC(O);
      E.F13C := nil;
    end;
    if E <> nil then
      E.Sub_006CDC90(Sub_006D67E4);
    FObjects.Sub_0089DE54(Index);
  end;
end;

{ 0x6D67DC }
function TXAlphaFadeAroundEffect.Sub_006D67DC: Integer;
begin
  Result := FObjects.Count;
end;

{ 0x6D67E4 }
procedure TXAlphaFadeAroundEffect.Sub_006D67E4(Sender: TObject);
begin
  if Sender is TXLifeColorEffect then
    FObjects.Sub_0089E038(TXLifeColorEffect(Sender).Sub_004CC5C8)
  else if Sender is TOSWBaseSceneObject then
    FObjects.Sub_0089E038(Sender);
end;

{ 0x6D6830: the fields are set before the inherited constructor runs }
constructor TXAlphaFadeAroundEffect.Create(AOwner: TOSWCollection);
begin
  FKeyEff := 'alphaFadeAround';
  FEnable := True;
  FDistXZ := True;
  FDistBoundingObj := True;
  FScaleBoundingObj := 0.5;
  FDistBoundingOwn := False;
  FScaleBoundingOwn := 1.0;
  FLerpTime := 0.1;
  FStartAlpha := 1.0;
  FMinAlpha := 0.3;
  FMaxAlpha := 1.0;
  FMinDist := 0;
  FMaxDist := 2.0;
  FRadius := 4.0;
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

{ 0x6D6938 }
destructor TXAlphaFadeAroundEffect.Destroy;
begin
  Sub_006D64F8;
  FFilterRaceTag.Free;
  FFilterPlrName.Free;
  FFilterBasName.Free;
  FObjects.Free;
  inherited Destroy;
end;

{ 0x6D6984 }
procedure TXAlphaFadeAroundEffect.Assign(Source: TPersistent);
var
  S: TXAlphaFadeAroundEffect;
begin
  if Source is TXAlphaFadeAroundEffect then
  begin
    S := TXAlphaFadeAroundEffect(Source);
    FKeyEff := S.FKeyEff;
    FEnable := S.FEnable;
    FDistXZ := S.FDistXZ;
    FDistBoundingObj := S.FDistBoundingObj;
    FScaleBoundingObj := S.FScaleBoundingObj;
    FDistBoundingOwn := S.FDistBoundingOwn;
    FScaleBoundingOwn := S.FScaleBoundingOwn;
    FLerpTime := S.FLerpTime;
    FStartAlpha := S.FStartAlpha;
    FMinAlpha := S.FMinAlpha;
    FMaxAlpha := S.FMaxAlpha;
    FMinDist := S.FMinDist;
    FMaxDist := S.FMaxDist;
    FRadius := S.FRadius;
    FFadeChildren := S.FFadeChildren;
    FFilterVisible := S.FFilterVisible;
    FFilterRaceTag.Assign(S.FFilterRaceTag);
    FConditRaceTag := S.FConditRaceTag;
    FFilterPlrName.Assign(S.FFilterPlrName);
    FConditPlrName := S.FConditPlrName;
    FFilterBasName.Assign(S.FFilterBasName);
    FConditBasName := S.FConditBasName;
    Sub_006D64F8;
    FFilterBoundMin := S.FFilterBoundMin;
    FFilterBoundMax := S.FFilterBoundMax;
  end;
  inherited Assign(Source);
end;

{ 0x6D6A5C }
class function TXAlphaFadeAroundEffect.FriendlyName: AnsiString;
begin
  Result := 'AlphaFadeAroundEffect';
end;

{ 0x6D6A90 }
class function TXAlphaFadeAroundEffect.FriendlyDescription: AnsiString;
begin
  Result := 'Alpha Fade Around Effect';
end;

{ 0x6D6AC8 }
class function TXAlphaFadeAroundEffect.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x6D6ACC }
procedure TXAlphaFadeAroundEffect.Sub_004CC784(const AName: AnsiString; Value: Boolean);
begin
  if SameText(AName, 'Enable') then FEnable := Value
  else if SameText(AName, 'FadeChildren') then FFadeChildren := Value
  else if SameText(AName, 'FilterVisible') then FFilterVisible := Value
  else if SameText(AName, 'DistXZ') then FDistXZ := Value
  else if SameText(AName, 'DistXYZ') then Sub_006D6038(Value)
  else if SameText(AName, 'DistBoundingObj') then FDistBoundingObj := Value
  else if SameText(AName, 'DistBoundingOwn') then FDistBoundingOwn := Value;
end;

{ 0x6D6C04 }
procedure TXAlphaFadeAroundEffect.Sub_004CC790(const AName: AnsiString; Value: Integer);
begin
  if SameText(AName, 'FilterRaceTagAdd') and (FFilterRaceTag.Sub_004AA714(Value) = -1) then
    FFilterRaceTag.Sub_004AA56C(Value)
  else if SameText(AName, 'FilterRaceTagRemove') then
    FFilterRaceTag.Sub_004AA620(Value)
  else if SameText(AName, 'FilterRaceTagDelete') and (Value >= 0) and (Value < FFilterRaceTag.Count) then
    FFilterRaceTag.Sub_004A96E8(Value)
  else if SameText(AName, 'FilterPlrNameDelete') and (Value >= 0) and (Value < FFilterPlrName.Count) then
    FFilterPlrName.Delete(Value)
  else if SameText(AName, 'FilterBasNameDelete') and (Value >= 0) and (Value < FFilterBasName.Count) then
    FFilterBasName.Delete(Value);
end;

{ 0x6D6D64 }
procedure TXAlphaFadeAroundEffect.Sub_004CC788(const AName: AnsiString; Value: Single);
begin
  if SameText(AName, 'LerpTime') then FLerpTime := Value
  else if SameText(AName, 'StartAlpha') then FStartAlpha := Value
  else if SameText(AName, 'MinAlpha') then FMinAlpha := Value
  else if SameText(AName, 'MaxAlpha') then FMaxAlpha := Value
  else if SameText(AName, 'MinDist') then FMinDist := Value
  else if SameText(AName, 'MaxDist') then FMaxDist := Value
  else if SameText(AName, 'Radius') then FRadius := Value
  else if SameText(AName, 'ScaleBoundingObj') then FScaleBoundingObj := Value
  else if SameText(AName, 'ScaleBoundingOwn') then FScaleBoundingOwn := Value
  else if SameText(AName, 'FilterBoundMin') then FFilterBoundMin := Value
  else if SameText(AName, 'FilterBoundMax') then FFilterBoundMax := Value;
end;

{ 0x6D6F70 }
procedure TXAlphaFadeAroundEffect.Sub_004CC794(const AName: AnsiString; const Value: AnsiString);
var
  I: Integer;
begin
  if SameText(AName, 'KeyEff') then
    FKeyEff := Value
  else if SameText(AName, 'ConditRaceTag') then
    FConditRaceTag := TXConditionFilter(Byte(Sub_00895358(cConditionFilterNames, Value, Ord(FConditRaceTag))))
  else if SameText(AName, 'FilterPlrNameAdd') and (FFilterPlrName.IndexOf(Value) = -1) then
    FFilterPlrName.Add(Value)
  else if SameText(AName, 'FilterPlrNameRemove') then
  begin
    I := FFilterPlrName.IndexOf(Value);
    if (I >= 0) and (I < FFilterPlrName.Count) then
      FFilterPlrName.Delete(I);
  end
  else if SameText(AName, 'ConditPlrName') then
    FConditPlrName := TXConditionFilter(Byte(Sub_00895358(cConditionFilterNames, Value, Ord(FConditPlrName))))
  else if SameText(AName, 'FilterBasNameAdd') and (FFilterBasName.IndexOf(Value) = -1) then
    FFilterBasName.Add(Value)
  else if SameText(AName, 'FilterBasNameRemove') then
  begin
    I := FFilterBasName.IndexOf(Value);
    if (I >= 0) and (I < FFilterBasName.Count) then
      FFilterBasName.Delete(I);
  end
  else if SameText(AName, 'ConditBasName') then
    FConditBasName := TXConditionFilter(Byte(Sub_00895358(cConditionFilterNames, Value, Ord(FConditBasName))));
end;

{ 0x6D7200 }
function TXAlphaFadeAroundEffect.Sub_004CC728(const AName: AnsiString): Boolean;
begin
  if SameText(AName, 'Enable') then Result := FEnable
  else if SameText(AName, 'FadeChildren') then Result := FFadeChildren
  else if SameText(AName, 'FilterVisible') then Result := FFilterVisible
  else if SameText(AName, 'DistXZ') then Result := FDistXZ
  else if SameText(AName, 'DistXYZ') then Result := Sub_006D6030
  else if SameText(AName, 'DistBoundingObj') then Result := FDistBoundingObj
  else if SameText(AName, 'DistBoundingOwn') then Result := FDistBoundingOwn
  else Result := False;
end;

{ 0x6D7334: 'ClearObjects' leaves the result unassigned, as in the game }
function TXAlphaFadeAroundEffect.Sub_004CC738(const AName: AnsiString): Integer;
begin
  if SameText(AName, 'ClearObjects') then
    Sub_006D64F8
  else if SameText(AName, 'GetCount') then
    Result := Sub_006D67DC
  else
    Result := 0;
end;

{ 0x6D73A4 }
function TXAlphaFadeAroundEffect.Sub_004CC72C(const AName: AnsiString): Single;
begin
  if SameText(AName, 'LerpTime') then Result := FLerpTime
  else if SameText(AName, 'StartAlpha') then Result := FStartAlpha
  else if SameText(AName, 'MinAlpha') then Result := FMinAlpha
  else if SameText(AName, 'MaxAlpha') then Result := FMaxAlpha
  else if SameText(AName, 'MinDist') then Result := FMinDist
  else if SameText(AName, 'MaxDist') then Result := FMaxDist
  else if SameText(AName, 'Radius') then Result := FRadius
  else if SameText(AName, 'ScaleBoundingObj') then Result := FScaleBoundingObj
  else if SameText(AName, 'ScaleBoundingOwn') then Result := FScaleBoundingOwn
  else if SameText(AName, 'FilterBoundMin') then Result := FFilterBoundMin
  else if SameText(AName, 'FilterBoundMax') then Result := FFilterBoundMax
  else Result := 0;
end;

{ 0x6D75B8 }
function TXAlphaFadeAroundEffect.Sub_004CC73C(const AName: AnsiString): AnsiString;
begin
  if SameText(AName, 'KeyEff') then Result := FKeyEff
  else if SameText(AName, 'ConditRaceTag') then Result := cConditionFilterNames[FConditRaceTag]
  else if SameText(AName, 'ConditPlrName') then Result := cConditionFilterNames[FConditPlrName]
  else if SameText(AName, 'ConditBasName') then Result := cConditionFilterNames[FConditBasName]
  else Result := '';
end;

{ 0x6D76B0 }
function TXAlphaFadeAroundEffect.Sub_004CC5FC(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    SetName(Node.Sub_00896BAC('Name', Name));
    FKeyEff := Node.Sub_00896BAC('KeyEff', FKeyEff);
    FEnable := Node.Sub_008967B4('Enable', FEnable);
    FDistXZ := Node.Sub_008967B4('DistXZ', FDistXZ);
    FDistBoundingObj := Node.Sub_008967B4('DistBoundingObj', FDistBoundingObj);
    FScaleBoundingObj := Node.Sub_00896B1C('ScaleBoundingObj', FScaleBoundingObj);
    FDistBoundingOwn := Node.Sub_008967B4('DistBoundingOwn', FDistBoundingOwn);
    FScaleBoundingOwn := Node.Sub_00896B1C('ScaleBoundingOwn', FScaleBoundingOwn);
    FLerpTime := Node.Sub_00896B1C('LerpTime', FLerpTime);
    FStartAlpha := Node.Sub_00896B1C('StartAlpha', FStartAlpha);
    FMinAlpha := Node.Sub_00896B1C('MinAlpha', FMinAlpha);
    FMaxAlpha := Node.Sub_00896B1C('MaxAlpha', FMaxAlpha);
    FMinDist := Node.Sub_00896B1C('MinDist', FMinDist);
    FMaxDist := Node.Sub_00896B1C('MaxDist', FMaxDist);
    FRadius := Node.Sub_00896B1C('Radius', FRadius);
    FFadeChildren := Node.Sub_008967B4('FadeChildren', FFadeChildren);
    FFilterVisible := Node.Sub_008967B4('FilterVisible', FFilterVisible);
    Node.Sub_008979F4('FilterRaceTag', FFilterRaceTag);
    FConditRaceTag := TXConditionFilter(Byte(Sub_00895358(cConditionFilterNames, Node.Sub_00896BAC('ConditRaceTag', ''),
      Ord(FConditRaceTag))));
    Node.Sub_008978C0('FilterPlrName', FFilterPlrName, False);
    FConditPlrName := TXConditionFilter(Byte(Sub_00895358(cConditionFilterNames, Node.Sub_00896BAC('ConditPlrName', ''),
      Ord(FConditPlrName))));
    Node.Sub_008978C0('FilterBasName', FFilterBasName, False);
    FConditBasName := TXConditionFilter(Byte(Sub_00895358(cConditionFilterNames, Node.Sub_00896BAC('ConditBasName', ''),
      Ord(FConditBasName))));
    FFilterBoundMin := Node.Sub_00896B1C('FilterBoundMin', FFilterBoundMin);
    FFilterBoundMax := Node.Sub_00896B1C('FilterBoundMax', FFilterBoundMax);
    Result := True;
  end
  else
    Result := False;
end;

{ 0x6D7B50 }
function TXAlphaFadeAroundEffect.Sub_004CC670(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    Node.Sub_008971C4('ClassName', ClassName);
    Node.Sub_008971C4('Name', Name);
    Node.Sub_008971C4('KeyEff', FKeyEff);
    Node.Sub_00896E90('Enable', FEnable);
    Node.Sub_00896E90('DistXZ', FDistXZ);
    Node.Sub_00896E90('DistBoundingObj', FDistBoundingObj);
    Node.Sub_0089713C('ScaleBoundingObj', FScaleBoundingObj);
    Node.Sub_00896E90('DistBoundingOwn', FDistBoundingOwn);
    Node.Sub_0089713C('ScaleBoundingOwn', FScaleBoundingOwn);
    Node.Sub_0089713C('LerpTime', FLerpTime);
    Node.Sub_0089713C('StartAlpha', FStartAlpha);
    Node.Sub_0089713C('MinAlpha', FMinAlpha);
    Node.Sub_0089713C('MaxAlpha', FMaxAlpha);
    Node.Sub_0089713C('MinDist', FMinDist);
    Node.Sub_0089713C('MaxDist', FMaxDist);
    Node.Sub_0089713C('Radius', FRadius);
    Node.Sub_00896E90('FadeChildren', FFadeChildren);
    Node.Sub_00896E90('FilterVisible', FFilterVisible);
    Node.Sub_00897CC8('FilterRaceTag', FFilterRaceTag);
    Node.Sub_008971C4('ConditRaceTag', cConditionFilterNames[FConditRaceTag]);
    Node.Sub_00897B0C('FilterPlrName', FFilterPlrName, False);
    Node.Sub_008971C4('ConditPlrName', cConditionFilterNames[FConditPlrName]);
    Node.Sub_00897B0C('FilterBasName', FFilterBasName, False);
    Node.Sub_008971C4('ConditBasName', cConditionFilterNames[FConditBasName]);
    Node.Sub_0089713C('FilterBoundMin', FFilterBoundMin);
    Node.Sub_0089713C('FilterBoundMax', FFilterBoundMax);
    Result := True;
  end
  else
    Result := False;
end;

{ 0x6D7F94 }
procedure TXAlphaFadeAroundEffect.Sub_004CCB50(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  if Sub_004CC5C8 = nil then
    Exit;
  if not FEnable then
    Exit;
  Sub_006D6514;
end;

{ 0x6D7FB4 }
procedure TXAlphaFadeAroundEffect.Sub_004CC724;
begin
  Sub_006D64F8;
end;

{ ============================================================ TXHighlightEffect }

{ 0x6D7FBC }
function TXHighlightEffect.Sub_006D7FBC: AnsiString;
var
  Lib: TOSWLibMaterials;
begin
  Lib := TXHighlightRender(FHighlightRender).FMaterialLib.FMaterials;
  if (FMaterialIndex >= 0) and (FMaterialIndex < Lib.Count) then
  begin
    if Lib.Sub_004F0BE4(FMaterialIndex).FMaterial.FLibMaterial = nil then
      Result := Lib.Sub_004F0BE4(FMaterialIndex).FName
    else
      Result := Lib.Sub_004F0BE4(FMaterialIndex).FMaterial.FLibMaterial.FMaterial.FLibMaterialName;
  end
  else
    Result := '';
end;

{ 0x6D8050 }
procedure TXHighlightEffect.Sub_006D8050(const Value: AnsiString);
begin
  FMaterialIndex := TXHighlightRender(FHighlightRender).FMaterialLib.FMaterials.Sub_004F0DB4(Value);
end;

{ 0x6D8070 }
procedure TXHighlightEffect.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteInteger(FMaterialIndex);
  Writer.WriteBoolean(FVisible);
end;

{ 0x6D80A0 }
procedure TXHighlightEffect.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FMaterialIndex := Reader.ReadInteger;
  FVisible := Reader.ReadBoolean;
  if (FHighlightRender = nil) and (GProject <> nil) then
    FHighlightRender := GProject.Sub_007101F0.FHighlightRender;
end;

{ 0x6D80F4: the fields are set before the inherited constructor runs }
constructor TXHighlightEffect.Create(AOwner: TOSWCollection);
begin
  FVisible := True;
  FMaterialIndex := -1;
  FHighlightRender := nil;
  inherited Create(AOwner);
end;

{ 0x6D813C }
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

{ 0x6D8174 }
class function TXHighlightEffect.FriendlyName: AnsiString;
begin
  Result := 'HighlightEffect';
end;

{ 0x6D81A0 }
class function TXHighlightEffect.FriendlyDescription: AnsiString;
begin
  Result := 'Highlight Effect';
end;

{ 0x6D81D0 }
class function TXHighlightEffect.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x6D81D4 }
procedure TXHighlightEffect.Sub_004CC784(const AName: AnsiString; Value: Boolean);
begin
  if SameText(AName, 'Visible') then
    FVisible := Value;
end;

{ 0x6D8204 }
procedure TXHighlightEffect.Sub_004CC790(const AName: AnsiString; Value: Integer);
begin
  if SameText(AName, 'MaterialIndex') then
    FMaterialIndex := Value
  else if SameText(AName, 'HighlightRender') then
    FHighlightRender := TOSWBaseSceneObject(Pointer(PtrInt(Value)));
end;

{ 0x6D826C }
procedure TXHighlightEffect.Sub_004CC794(const AName: AnsiString; const Value: AnsiString);
begin
  if SameText(AName, 'MaterialName') then
    Sub_006D8050(Value);
end;

{ 0x6D82E4 }
function TXHighlightEffect.Sub_004CC728(const AName: AnsiString): Boolean;
begin
  if SameText(AName, 'Visible') then
    Result := FVisible
  else
    Result := False;
end;

{ 0x6D8318 }
function TXHighlightEffect.Sub_004CC738(const AName: AnsiString): Integer;
begin
  if SameText(AName, 'MaterialIndex') then
    Result := FMaterialIndex
  else if SameText(AName, 'HighlightRender') then
    Result := Integer(PtrInt(FHighlightRender))
  else
    Result := 0;
end;

{ 0x6D8380 }
function TXHighlightEffect.Sub_004CC73C(const AName: AnsiString): AnsiString;
begin
  if SameText(AName, 'MaterialName') then
    Result := Sub_006D7FBC
  else
    Result := '';
end;

{ 0x6D83C8 }
function TXHighlightEffect.Sub_004CC5FC(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    SetName(Node.Sub_00896BAC('Name', Name));
    Sub_006D8050(Node.Sub_00896BAC('MaterialName', Sub_006D7FBC));
    FMaterialIndex := Node.Sub_00896A8C('MaterialIndex', FMaterialIndex);
    FVisible := Node.Sub_008967B4('Visible', FVisible);
    Result := True;
  end
  else
    Result := False;
end;

{ 0x6D84D4 }
function TXHighlightEffect.Sub_004CC670(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    Node.Sub_008971C4('ClassName', ClassName);
    Node.Sub_008971C4('Name', Name);
    Node.Sub_008971C4('MaterialName', Sub_006D7FBC);
    Node.Sub_00896E90('Visible', FVisible);
    Result := True;
  end
  else
    Result := False;
end;

{ 0x6D85EC }
procedure TXHighlightEffect.Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  if not rci.ignoreMaterials and (rci.drawState <> dsPrinting) and FVisible and (FHighlightRender <> nil) then
    TXHighlightRender(FHighlightRender).Sub_005D9E4C(Sub_004CC5C8, FMaterialIndex);
end;

initialization
  { 0x6D86B8 }
  Sub_004C41EC(TXAlphaFadeAnimationEffect);
  Sub_004C41EC(TXZBufferEffect);
  Sub_004C41EC(TXLifeColorEffect);
  Sub_004C41EC(TXSecMaterialEffect);
  Sub_004C41EC(TXRenderDeferredEffect);
  Sub_004C41EC(TXTLFAnimationEffect);
  Sub_004C41EC(TXAlphaFadeAroundEffect);
  Sub_004C41EC(TXHighlightEffect);

finalization
  { 0x6D8620 }
  Sub_004C4228(TXAlphaFadeAnimationEffect);
  Sub_004C4228(TXZBufferEffect);
  Sub_004C4228(TXLifeColorEffect);
  Sub_004C4228(TXSecMaterialEffect);
  Sub_004C4228(TXRenderDeferredEffect);
  Sub_004C4228(TXTLFAnimationEffect);
  Sub_004C4228(TXAlphaFadeAroundEffect);
  Sub_004C4228(TXHighlightEffect);

end.

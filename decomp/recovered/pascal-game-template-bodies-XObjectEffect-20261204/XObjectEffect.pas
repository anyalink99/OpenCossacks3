unit XObjectEffect;

{ The object effects of the game (native unit XObjectEffect: RTTI unit name of the classes' TypeInfo, e.g.
  TXLifeColorEffect 0x6C8A60). This revision declares the unit's first four classes in their native order
  (VMTs 0x6C8650, 0x6C87CC, 0x6C88FC, 0x6C897C) and implements one accepted body, TXLifeColorEffect.AddCallback
  0x6CDC44 (pascal-object-life-20261116). TXAlphaFadeAnimationEffect, TXZBufferEffect and TXLifeColor are type
  stubs; the unit's later classes and the other routines are outside this description.

  TXLifeColorEffect (VMT 0x6C897C, parent OSWScene's TOSWObjectPrePostEffect, InstanceSize 0x144) with its complete
  own field layout 10..143. Names: the attribute names of the class's XML writer 0x6D0DC4 (round 143) for the saved
  fields 10..64 and 140 (DeltaTime, DeltaSleep, LifeColors, the Use* flags, ShaderID, BlendingMode, FaceCulling,
  CurrIndex, Enable, Loop, LoopBackward, BounceBackward, ZWrite, ZTest, TexScrollOffset/Current/Time/Delta,
  OnStartReachedState, OnEndReachedState, OnEndReachedDisable/FreeEffect/FreeOwner/Invisible,
  OnChangeReachedState, ReachObj*, UseOwnerAlpha); the other names are descriptive (no name reaches the image).
  Evidence of the offsets, widths and types: the constructor 0x6CDDAC (round 91: every field is initialized,
  including the FillChar of 80h bytes at A4 and of 8 bytes at 124), Assign 0x6CE164 (round 73: every field is
  copied), the state save 0x6D1854 (round 150) and restore 0x6D26B0 (round 75), the stream writer/reader
  (pascal-object-life-20261116, round 96 0x6CD054) and the XML writer/reader (rounds 143, 96 0x6D024C):
    10/14 Singles; 18 the frame list (TPersistentObjectList.Create in the constructor, items written as XML
    'LifeColors'); 1C a 2-byte set of the 15 Use* flags (bit tests of the getters 0x6CD348..0x6CD540: Ambient 0,
    Diffuse 1, Emission 2, Specular 3, AlphaChannel 4, Shininess 5, TexOffset 6, TexScale 7, ShaderID 8,
    IgnoreFog 9, NoLighting 10, BlendMode 11, Color 12, JustColorIfNoLight 13, CullFace 14); 1E a 1-byte set
    (UseFrontFace 0, UseBackFace 1); 20 Integer; 24/25 the enumerations of OSWTexture (indexes of the name tables
    0x8F5A78/0x8F5A90 in the XML writer); 28 Integer; 2C..31 Booleans; 34/40 TAffineVectors (Create copies
    NullVector); 4C/50 Singles; 54/58/60 strings (InitTable); 5C..5F Booleans; 64 the reached game object (a
    TXGameObject of the unit XGameObject: its IsParent field A0, UniqId 174, PlayerName/CustomName/Root methods;
    declared with the nearest declarable ancestor, owner decision B2); 68..A0 the OpenGL states saved before the
    effect renders and restored after it (68/69 the depth write mask and depth test as GLScene's ByteBool
    TGLboolean, 6A..6E enable states, 6F/70 the blend functions and 71/74 the alpha function and reference, 78..7A
    and 94..9C three more alpha function/reference pairs, 7C/80 the colour material mode and face, 84 the current
    colour (glGetFloatv GL_CURRENT_COLOR; Create copies clrWhite), A0 the "states changed" flag); A4 the
    front/back material colours (emission, ambient, diffuse, specular; GLStates order) and 124 the front/back
    shininess, each one field (one FillChar in the constructor); 12C/130/134 the saved state of the effect's
    shader (an Integer result of the shader, its byte at 81 and Integer at 84); 138 the callbacks; 13C an Integer
    that Create, the stream reader 0x6CD054 and the XML reader 0x6D024C clear; 140 UseOwnerAlpha (setter
    0x6CCD78).

  Anonymous TypeInfo: one number per class declaration, in declaration order: TXAlphaFadeAnimationEffect `.1`,
  TXZBufferEffect `.2`, TXLifeColor `.3`, TXLifeColorEffect `.4`, then the callbacks' `array of TNotifyEvent` `.5`
  (0x6C890C, element type TNotifyEvent, unit XObjectEffect), which AddCallback's SetLength references.

  Remaining: the other classes, routines and published interfaces of the unit; the members of the three stubs.
  Behavior and source-edit tests: pending. }

interface

uses
  Classes, OSWVectorTypes, OSWPersistentClasses, OSWTexture, OSWScene;

type
  TXLifeColorUse = (luAmbient, luDiffuse, luEmission, luSpecular, luAlphaChannel, luShininess, luTexOffset,
    luTexScale, luShaderID, luIgnoreFog, luNoLighting, luBlendMode, luColor, luJustColorIfNoLight, luCullFace);
  TXLifeColorUses = set of TXLifeColorUse;

  TXLifeColorFace = (lfFrontFace, lfBackFace);
  TXLifeColorFaces = set of TXLifeColorFace;

  TXAlphaFadeAnimationEffect = class(TOSWObjectPrePostEffect);

  TXZBufferEffect = class(TOSWObjectPrePostEffect);

  TXLifeColor = class(TObject);

  TXLifeColorEffect = class(TOSWObjectPrePostEffect)
  private
    FDeltaTime: Single;                                 { 10 }
    FDeltaSleep: Single;                                { 14 }
    FLifeColors: TPersistentObjectList;                 { 18 }
    FUses: TXLifeColorUses;                             { 1C }
    FFaces: TXLifeColorFaces;                           { 1E }
    FShaderID: Integer;                                 { 20 }
    FBlendingMode: TBlendingMode;                       { 24 }
    FFaceCulling: TFaceCulling;                         { 25 }
    FCurrIndex: Integer;                                { 28 }
    FEnable: Boolean;                                   { 2C }
    FLoop: Boolean;                                     { 2D }
    FLoopBackward: Boolean;                             { 2E }
    FBounceBackward: Boolean;                           { 2F }
    FZWrite: Boolean;                                   { 30 }
    FZTest: Boolean;                                    { 31 }
    FTexScrollOffset: TAffineVector;                    { 34 }
    FTexScrollCurrent: TAffineVector;                   { 40 }
    FTexScrollTime: Single;                             { 4C }
    FTexScrollDelta: Single;                            { 50 }
    FOnStartReachedState: string;                       { 54 }
    FOnEndReachedState: string;                         { 58 }
    FOnEndReachedDisable: Boolean;                      { 5C }
    FOnEndReachedFreeEffect: Boolean;                   { 5D }
    FOnEndReachedFreeOwner: Boolean;                    { 5E }
    FOnEndReachedInvisible: Boolean;                    { 5F }
    FOnChangeReachedState: string;                      { 60 }
    FReachObj: TOSWBaseSceneObject;                     { 64 }
    FOldDepthWriteMask: ByteBool;                       { 68 }
    FOldDepthTest: ByteBool;                            { 69 }
    FOldColorMaterial: Boolean;                         { 6A }
    FOldFog: Boolean;                                   { 6B }
    FOldBlend: Boolean;                                 { 6C }
    FOldCullFace: Boolean;                              { 6D }
    FOldAlphaTest: Boolean;                             { 6E }
    FOldBlendSrc: Byte;                                 { 6F }
    FOldBlendDst: Byte;                                 { 70 }
    FOldAlphaFunc: Byte;                                { 71 }
    FOldAlphaRef: Single;                               { 74 }
    FOldColorAlphaFunc: Byte;                           { 78 }
    FOldDiffuseAlphaFunc: Byte;                         { 79 }
    FOldChannelAlphaFunc: Byte;                         { 7A }
    FOldColorMaterialMode: Integer;                     { 7C }
    FOldColorMaterialFace: Integer;                     { 80 }
    FOldColor: TVector;                                 { 84 }
    FOldColorAlphaRef: Single;                          { 94 }
    FOldDiffuseAlphaRef: Single;                        { 98 }
    FOldChannelAlphaRef: Single;                        { 9C }
    FStatesChanged: Boolean;                            { A0 }
    FOldMaterialColors: array[0..1, 0..3] of TVector;   { A4 }
    FOldShininess: array[0..1] of Integer;              { 124 }
    FOldShaderValue: Integer;                           { 12C }
    FOldShaderByte: Byte;                               { 130 }
    FOldShaderInteger: Integer;                         { 134 }
    FCallbacks: array of TNotifyEvent;                  { 138 }
    FValue13C: Integer;                                 { 13C }
    FUseOwnerAlpha: Boolean;                            { 140 }
  public
    procedure AddCallback(Callback: TNotifyEvent);
  end;

implementation

procedure TXLifeColorEffect.AddCallback(Callback: TNotifyEvent);
var
  N: Integer;
begin
  N := Length(FCallbacks);
  SetLength(FCallbacks, N + 1);
  FCallbacks[N] := Callback;
end;

end.

unit XObjectEffect;
{$I oc3.inc}

{ Declarations of the native unit XObjectEffect (RTTI unit name): object effects whose own fields are evidenced by
  the game code (declarations.json: the instructions of installed routines that read or write each field with its
  width; the name is the value name the class's own XML value reader passes for the field). Methods are outside
  this description. }

interface

uses Classes, OSWScene, OSWPersistentClasses, OSWVectorLists, OSWVectorTypes;

type
  { Twenty-second route (class-metadata-witness-22, META16), sixth batch: fields named by the value names of the
    class's own XML load and parameter routines (eighth-route practice); the saved depth states of TXZBufferEffect
    are descriptive; TXHighlightEffect.FHighlightRender takes the nearest declarable ancestor of TXHighlightRender
    (B2). }
  TXZBufferEffect = class(TOSWObjectPrePostEffect)
  private
    FZWrite: Boolean;                            { 10 }
    FSavedZWrite: ByteBool;                      { 11 }
    FZTest: Boolean;                             { 12 }
    FSavedZTest: ByteBool;                       { 13 }
    FColorBuffer: Boolean;                       { 14 }
    FNoColorBuffer: Boolean;                     { 15 }
  end;

  TXHighlightEffect = class(TOSWObjectPostEffect)
  private
    FHighlightRender: TOSWBaseSceneObject;       { 10 TXHighlightRender }
    FMaterialIndex: Integer;                     { 14 }
    FVisible: Boolean;                           { 18 }
  end;

  TXTLFAnimationEffect = class(TOSWObjectPrePostEffect)
  private
    FFullHierarchy: Boolean;
  end;

type
  TXRenderDeferredEffect = class(TOSWObjectPrePostEffect);

  { Eighth route (class-metadata-witness-8): fields named by the game's value-name strings of the class's XML
    value reader; the condition enumeration is named by the value-name table 0x8FA4D4 (cfInclude, cfExclude; no
    TypeInfo). Methods are outside this description. }
  TXConditionFilter = (cfInclude, cfExclude);

  TXAlphaFadeAroundEffect = class(TOSWObjectPrePostEffect)
  private
    FKeyEff: String;
    FEnable: Boolean;
    FDistXZ: Boolean;
    FDistBoundingObj: Boolean;
    FScaleBoundingObj: Single;
    FDistBoundingOwn: Boolean;
    FScaleBoundingOwn: Single;
    FLerpTime: Single;
    FStartAlpha: Single;
    FMinAlpha: Single;
    FMaxAlpha: Single;
    FMinDist: Single;
    FMaxDist: Single;
    FRadius: Single;
    FFadeChildren: Boolean;
    FFilterVisible: Boolean;
    FFilterRaceTag: TIntegerList;
    FConditRaceTag: TXConditionFilter;
    FFilterPlrName: TStringList;
    FConditPlrName: TXConditionFilter;
    FFilterBasName: TStringList;
    FConditBasName: TXConditionFilter;
    FObjects: TPersistentObjectList;
    FFilterBoundMin: Single;
    FFilterBoundMax: Single;
  end;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): IDR method prefix. }
  TXLifeColor = class(TObject)
  private
    FAmbient: TVector; { 04 }
    FDiffuse: TVector; { 14 }
    FEmission: TVector; { 24 }
    FSpecular: TVector; { 34 }
    FAlphaChannel: Single; { 44 }
    FShininess: Integer; { 48 }
    FTexOffset: TAffineVector; { 4C }
    FTexScale: TAffineVector; { 58 }
    FColor: TVector; { 64 }
    FTime: Single; { 74 }
    FPower: Single; { 78 }
    FSleep: Single; { 7C }
  end;


implementation

end.

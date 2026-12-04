unit XObjectEffect;

{ Declarations of the native unit XObjectEffect (RTTI unit name): object effects whose own fields are evidenced by
  the game code (declarations.json: the instructions of installed routines that read or write each field with its
  width; the name is the value name the class's own XML value reader passes for the field). Methods are outside
  this description. }

interface

uses Classes, OSWScene, OSWPersistentClasses, OSWVectorLists;

type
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

implementation

end.

unit XGlobalMap;

{ Classes of the native unit XGlobalMap (RTTI unit name) declared by the class witness routes. }

interface

uses OSWPersistentClasses;

type
  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TXBridgeInfoList = class(TPersistentObjectList);
  TXColorPatternsList = class(TPersistentObjectList);
  TXRiverColorList = class(TPersistentObjectList);
  TXTileMapSchemesList = class(TPersistentObjectList);

  { Eighth route (class-metadata-witness-8): persistent object lists whose own fields and published properties
    come from their RTTI (PropInfo field accessors); method accessors are dep_<VA> boundaries of installed
    bodies. Other methods are outside this description. }
  TXTileChallengeList = class(TPersistentObjectList)
  private
    FProject: TObject;
  published
    property Project: TObject read FProject write FProject;
  end;

implementation

end.

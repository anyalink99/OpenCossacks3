unit XTown;
{$I oc3.inc}

{ Classes of the native unit XTown (RTTI unit name) declared by the class witness routes. }

interface

uses Classes, OSWPersistentClasses, XGlobalCover;

type
  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TXTownChildList = class(TPersistentObjectList);
  TXTownList = class(TPersistentObjectList);

  { Eighth route (class-metadata-witness-8): own fields and published properties from the RTTI (PropInfo field
    accessors; property types declared by the class witness routes). Methods are outside this description. }
  TXFractionList = class(TPersistentObjectList)
  private
    FProject: TObject;
  published
    property Project: TObject read FProject write FProject;
  end;

  TXTownType = class(TCollectionItem)
  private
    FName: String;
    FGlobalPatterns: TXGlobalPatternList;
    FMakeRoad: Boolean;
    FSize: Single;
    FChildRadius: Single;
    FChilds: TXTownChildList;
  published
    property Name: String read FName write FName;
    property GlobalPatterns: TXGlobalPatternList read FGlobalPatterns write FGlobalPatterns;
    property MakeRoad: Boolean read FMakeRoad write FMakeRoad;
    property Size: Single read FSize write FSize;
    property ChildRadius: Single read FChildRadius write FChildRadius;
    property Childs: TXTownChildList read FChilds write FChilds;
  end;

implementation

end.

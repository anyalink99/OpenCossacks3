unit XDecalSet;

{ Classes of the native unit XDecalSet (RTTI unit name) declared by the class witness routes. }

interface

uses OSWPersistentClasses, OSWVectorLists, XPatternFreqs;

type
  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  { Eighth route (class-metadata-witness-8): IDR method prefix XDecalSet; fields named by the value-name strings of
    its XML value reader (FTag: a dword only the constructor clears). }
  TXDecalInfo = class(TObject)
  private
    FName: String;
    FTag: Integer;
    FStartShift: Single;
    FEndShift: Single;
    FStartDepth: Single;
    FEndDepth: Single;
    FStartTurnShift: Single;
    FEndTurnShift: Single;
    FStartTurnDepth: Single;
    FEndTurnDepth: Single;
    FStartAngle: Single;
    FEndAngle: Single;
    FMaxRandomAngle: Single;
    FSwitch: Boolean;
    FFrequency: Single;
  end;

  { Eighth route: IDR method prefix XDecalSet; adds no fields to TXDecalInfo (InstanceSize of its parent). }
  TXRiverDecalInfo = class(TXDecalInfo);

  TXDecalInfoList = class(TPersistentObjectList);
  TXRiverDecalInfoList = class(TXDecalInfoList);
  TXTransitionDecalSet = class(TPersistentObjectList);

  { Eighth route (class-metadata-witness-8): persistent object lists whose own fields and published properties
    come from their RTTI (PropInfo field accessors); method accessors are dep_<VA> boundaries of installed
    bodies. Other methods are outside this description. }
  TXRiverDecalSetList = class(TPersistentObjectList)
  private
    FProject: TObject;
  published
    property Project: TObject read FProject write FProject;
  end;

  TXDecalSetList = class(TPersistentObjectList)
  private
    FProject: TObject;
    FPrevDecalInfo: TXDecalInfo;
    FNeedRotate: Boolean;
    FRandKey: Int64;
  published
    property Project: TObject read FProject write FProject;
    property PrevDecalInfo: TXDecalInfo read FPrevDecalInfo write FPrevDecalInfo;
    property NeedRotate: Boolean read FNeedRotate write FNeedRotate;
    property RandKey: Int64 read FRandKey write FRandKey;
  end;

  TXRiverDecalSet = class(TPersistentObjectList)
  private
    FName: String;
    FTransitionDecals: TXTransitionDecalSet;
  published
    property Name: String read FName write FName;
    property TransitionDecals: TXTransitionDecalSet read FTransitionDecals write FTransitionDecals;
  end;

type
  { Seventeenth route (class-metadata-witness-17): classes without RTTI in the game whose sibling builds of this
  unit (Cossacks 3 / Real Warfare / XIII Century editor.exe) publish all their own fields: names F<Property> and
  types from those published properties, layout evidenced by installed game code; undeclared class types as
  their nearest declarable ancestor (B2, the real class in the field comment). }
  TXDecalSet = class(TObject)
  private
    FName: String;                               { 04 }
    FCriticalDist: Single;                       { 08 }
    FTurnStep: Single;                           { 0C }
    FMaxTurnStep: Single;                        { 10 }
    FScale: Single;                              { 14 }
    FCircularAngle: Single;                      { 18 }
    FBreakLineDist: Single;                      { 1C }
    FBreakLineShift: Single;                     { 20 }
    FStraightDist: Single;                       { 24 }
    FMaxConnectAngle: Single;                    { 28 }
    FDecalInfos: TXDecalInfoList;                { 2C }
    FEndDecalInfo: TXDecalInfo;                  { 30 }
  end;

type
  { Twenty-first route (class-metadata-witness-21, META15), ninth batch: Manager classes whose detached TypeInfo
    record names every field: field accessors of the record, or the published property whose installed accessor or
    the class's installed code reads the field (declarations.json: name_evidence). }
  TXDecalSetManager = class(TObject)
  private
    FProject: TObject;                           { 04 }
    FPrevDecalInfo: TXDecalInfo;                 { 08 }
    FNeedRotate: Boolean;                        { 0C }
    FDecalList: TPersistentObjectList;           { 10 }
    FDecalInfoList: TPersistentObjectList;       { 14 }
    FRiverDecalInfoList: TPersistentObjectList;  { 18 }
    FSwitchedList: TIntegerList;                 { 1C }
    FDecalSetList: TXDecalSetList;               { 20 }
    FRiverDecalSetList: TXRiverDecalSetList;     { 24 }
    FGlobalMapGen: TObject;                      { 28 }
    FBridgeAdded: Boolean;                       { 2C }
    FBridgeInfo: TObject;                        { 30 }
    FRandKey: Int64;                             { 38 }
  end;

type
  { Fortieth route (class-metadata-witness-40, META15W): names after the XML attributes of the load routines (IDR
    method prefix). }
  TXRiverDecalSubset = class(TObject)
  private
    FName: String;                               { 04 }
    FCriticalDist: Single;                       { 08 }
    FTurnStep: Single;                           { 0C }
    FMaxTurnStep: Single;                        { 10 }
    FScale: Single;                              { 14 }
    FCircularAngle: Single;                      { 18 }
    FMergePointsDistance: Single;                { 1C }
    FRiverColor: Integer;                        { 20 }
    FDecalInfos: TXRiverDecalInfoList;           { 24 }
    FStartRiverColor: Integer;                   { 28 }
    FStartDecalList: TXRiverDecalInfoList;       { 2C }
    FDeltaRiverColor: Integer;                   { 30 }
    FDeltaDecalList: TXRiverDecalInfoList;       { 34 }
    FBridges: TXBridgePatternFreqs;              { 38 }
  end;

  TXTransitionDecalInfo = class(TXRiverDecalInfo)
  private
    FScale: Single;                              { 40 }
    FStartRiverColor: Integer;                   { 44 }
    FEndRiverColor: Integer;                     { 48 }
  end;

implementation

end.

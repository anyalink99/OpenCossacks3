unit XDecalSet;

{ Classes of the native unit XDecalSet (RTTI unit name) declared by the class witness routes. }

interface

uses OSWPersistentClasses;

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

implementation

end.

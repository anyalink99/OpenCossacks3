unit XStretchBrush;

{ Classes of the native unit XStretchBrush declared by the class witness routes. }

interface

uses OSWPersistentClasses, OSWVectorTypes, Classes, OSWScene, OSWTexture, XMaterialLibraryInterface;

type

  TXStretchGroupCollection = class;

  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TXStretchGroupInfoList = class(TPersistentObjectList);

  { Ninth route (class-metadata-witness-9, META6): the stretch-brush logics. No TypeInfo; unit by IDR method prefix
    or IDR unit segment. Names come from the game's script API where it reaches a field (SetPlayersStretchBrushes-
    MinDistance, ProcessPlayerSLogicFrm*(posx, posy, usedirection, dirx, diry), SetAllFormationLogicsMaxWidth) and
    are descriptive otherwise; declarations.json cites the native accesses. Methods are outside this description. }
  TXStretchLogicBase = class(TObject)
  private
    FMinDistance: Single;
    FMaxDistance: Single;
    FFarDistance: Single;
    FDirection: TAffineVector;
    FUseDirection: Boolean;
    FUseFarDistance: Boolean;
  end;

  TXFormationLogicBase = class(TXStretchLogicBase)
  private
    FRowDistance: Single;
    FDirectionInverted: Boolean;
    FPosition: TAffineVector;
    FGroups: TXStretchGroupCollection;
    FCollisionInterface: TObject;
    FMaxWidth: Single;
    FKindOneWidth: Single;
    FOtherKindsWidth: Single;
  end;

  { Formation logics that add no fields: InstanceSize equals TXFormationLogicBase's in the game image. }
  TXFormationLogicPointDot = class(TXFormationLogicBase);
  TXFormationLogicClassicDefence = class(TXFormationLogicBase);
  TXFormationLogicClassicAttack = class(TXFormationLogicBase);
  TXFormationLogicDeepDefence = class(TXFormationLogicBase);
  TXFormationLogicDeepAttack = class(TXFormationLogicBase);
  TXFormationLogicRightFlankDefence = class(TXFormationLogicBase);
  TXFormationLogicRightFlankAttack = class(TXFormationLogicBase);
  TXFormationLogicLeftFlankDefence = class(TXFormationLogicBase);
  TXFormationLogicLeftFlankAttack = class(TXFormationLogicBase);
  TXFormationLogicLine = class(TXFormationLogicBase);

  { Seventeenth route (class-metadata-witness-17): classes without RTTI in the game whose sibling builds of this
  unit (Cossacks 3 / Real Warfare / XIII Century editor.exe) publish all their own fields: names F<Property> and
  types from those published properties, layout evidenced by installed game code; undeclared class types as
  their nearest declarable ancestor (B2, the real class in the field comment). }
  TXFormationLogicPoint = class(TXFormationLogicBase)
  private
    FMaxDistance: Single;                        { 48 }
    FMinDistance: Single;                        { 4C }
    FMaxAngle: Single;                           { 50 }
  end;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): IDR method prefix. }
  TXStretchGroupCollection = class(TObject)
  private
    Infos: TXStretchGroupInfoList; { 04 }
    Completed: Boolean; { 08 }
    RowPriorities: array of Integer; { 0C }
    Owner: TObject; { 10 }
    AdditiveMode: Boolean; { 14 }
    FStretchBrushRestrictMode: Boolean; { 15 }
    RestrictMin: TAffineVector; { 18 }
    RestrictMax: TAffineVector; { 24 }
    UseCenter: Boolean; { 30 }
    Center: TAffineVector; { 34 }
    FUsePlayerBounds: Boolean; { 40 }
  end;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): IDR method prefix. }
  TXStretchLogicLinesCollection = class(TXStretchLogicBase)
  private
    FStartPoint: TAffineVector; { 20 }
    FEndPoint: TAffineVector; { 2C }
    FLine: TXStretchLogicBase; { 38 }
    FFormation: TXFormationLogicBase; { 3C }
    FRowCount: Integer; { 40 }
    FRows: TPersistentObjectList; { 44 }
    FWallMode: Boolean; { 48 }
    FWallObject: TObject; { 4C }
  end;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): IDR method prefix. }
  TXFormationLogicRotate = class(TXFormationLogicBase)
  private
    FReactionRadius: Single; { 48 }
    FStretchRadius: Single; { 4C }
    FUseStretchRadius: Boolean; { 50 }
    FStretchResult: Integer; { 54 }
    FAlignPosition: Boolean; { 58 }
    FAlignDefDirection: Boolean; { 59 }
    FBlockRadius: Single; { 5C }
    FDefaultDirection: TAffineVector; { 60 }
    FSamplingDirRadius: Single; { 6C }
    FDeltaAngle: Single; { 70 }
    FFindFreePosition: Boolean; { 74 }
    FUsePointFormation: Boolean; { 75 }
    FUseLinesFormation: Boolean; { 76 }
    FShift: Single; { 78 }
    FRowShift: Single; { 7C }
    FMinMovement: Single; { 80 }
    FMaxGroupsDist: Single; { 84 }
    FMaxGroupsAngle: Single; { 88 }
    FUseReflect: Boolean; { 8C }
    FStaticDir: Boolean; { 8D }
    FCenter: TAffineVector; { 90 }
    FPreviousDirection: TAffineVector; { 9C }
    FDesiredDirection: TAffineVector; { A8 }
  end;


  { Wave 2 (class-metadata-witness-202-20261214, Niotid): RTTI unit name. }
  TXStretchBrush = class(TOSWBaseSceneObject)
  private
    FGroupInfos: TXStretchGroupInfoList; { A0 }
    FGroupsComplete: Boolean; { A4 }
    FUsePlayerBounds: Boolean; { A5 }
    FDefaultMaterialName: String; { A8 }
    FMaterialLibrary: TXMaterialLibraryInterface; { AC }
    FUnitPositionMaterial: TOSWLibMaterial; { B0 }
    FUnitPositionMaterialName: String; { B4 }
    FBorder: TOSWImmaterialSceneObject; { B8 }
    FOnGroundHeight: TNotifyEvent; { C0 }
    FDrawBorder: Boolean; { C8 }
    FArrow: TOSWBaseSceneObject; { CC }
    FArrowLength: Single; { D0 }
    FArrowOffset: Single; { D4 }
    FTargetArrow: TOSWBaseSceneObject; { D8 }
    FTargetArrowLength: Single; { DC }
    FTargetArrowOffset: Single; { E0 }
    FFadeTime: Single; { E4 }
    FFadeInTime: Single; { E8 }
    FFadeOutRemaining: Single; { EC }
    FFadeInElapsed: Single; { F0 }
    FFadingOut: Boolean; { F4 }
    FFadingIn: Boolean; { F5 }
    FFadeIn: Boolean; { F6 }
    FTargetMode: Boolean; { F7 }
    FAttackArrowMaterialName: String; { F8 }
    FMoveArrowMaterialName: String; { FC }
    FArrowTestHeight: Single; { 100 }
    FArrowTestWidth: Single; { 104 }
    FMinTargetAngle: Single; { 108 }
    FAddMode: Boolean; { 10C }
    FUseGrid: Boolean; { 10D }
  end;




implementation

end.

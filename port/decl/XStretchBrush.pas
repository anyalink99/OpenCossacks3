unit XStretchBrush;
{$I oc3.inc}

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
    Member1141: array of Integer; { 0C }
    Owner: TObject; { 10 }
    Member0004: Boolean; { 14 }
    FField0824: Boolean; { 15 }
    Member1139: TAffineVector; { 18 }
    Member1138: TAffineVector; { 24 }
    Member1241: Boolean; { 30 }
    Center: TAffineVector; { 34 }
    FField0985: Boolean; { 40 }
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
    FField1014: Boolean; { 48 }
    FField1015: TObject; { 4C }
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
    FField0475: Single; { 80 }
    FMaxGroupsDist: Single; { 84 }
    FMaxGroupsAngle: Single; { 88 }
    FUseReflect: Boolean; { 8C }
    FStaticDir: Boolean; { 8D }
    FCenter: TAffineVector; { 90 }
    FPreviousDirection: TAffineVector; { 9C }
    FField0222: TAffineVector; { A8 }
  end;


  { Wave 2 (class-metadata-witness-202-20261214, Niotid): RTTI unit name. }
  TXStretchBrush = class(TOSWBaseSceneObject)
  private
    FField0364: TXStretchGroupInfoList; { A0 }
    FField0368: Boolean; { A4 }
    FField0985: Boolean; { A5 }
    FDefaultMaterialName: String; { A8 }
    FMaterialLibrary: TXMaterialLibraryInterface; { AC }
    FField0972: TOSWLibMaterial; { B0 }
    FField0973: String; { B4 }
    FBorder: TOSWImmaterialSceneObject; { B8 }
    FField0543: TNotifyEvent; { C0 }
    FDrawBorder: Boolean; { C8 }
    FArrow: TOSWBaseSceneObject; { CC }
    FArrowLength: Single; { D0 }
    FArrowOffset: Single; { D4 }
    FField0844: TOSWBaseSceneObject; { D8 }
    FTargetArrowLength: Single; { DC }
    FTargetArrowOffset: Single; { E0 }
    FFadeTime: Single; { E4 }
    FFadeInTime: Single; { E8 }
    FField0274: Single; { EC }
    FField0272: Single; { F0 }
    FField0278: Boolean; { F4 }
    FField0277: Boolean; { F5 }
    FFadeIn: Boolean; { F6 }
    FField0846: Boolean; { F7 }
    FField0117: String; { F8 }
    FField0494: String; { FC }
    FArrowTestHeight: Single; { 100 }
    FArrowTestWidth: Single; { 104 }
    FMinTargetAngle: Single; { 108 }
    FAddMode: Boolean; { 10C }
    FField0982: Boolean; { 10D }
  end;




implementation

end.

unit XStretchBrush;

{ Classes of the native unit XStretchBrush declared by the class witness routes. }

interface

uses OSWPersistentClasses, OSWVectorTypes, OSWScene;

type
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
    FGroups: TObject;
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

type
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

  { Sixty-third route (class-metadata-witness-63, ANON17): TXFormationLogicAntiCover named from the published properties of the sibling
    builds' class TypeInfo (Real Warfare / XIII Century editor.exe); other fields FUnknown<OFFSET> (COORDINATOR
    2026-12-08) or descriptive (identifier not evidenced; role from code); B2 types with the real class in the
    comment. declarations.json cites the native accesses. }
  TXFormationLogicAntiCover = class(TXFormationLogicBase)
  private
    FStretchGroups: TObject;                     { 48 TXStretchGroupCollection; identifier not evidenced; role from code }
    FxMin: Integer;                              { 4C }
    FxMax: Integer;                              { 50 }
    FyMin: Integer;                              { 54 }
    FyMax: Integer;                              { 58 }
    FWave: Integer;                              { 5C }
  end;

type
  { type stub; layout declared elsewhere or pending (RTTI unit name XStretchBrush): no declaration in the installed routes or accepted layers. }
  TXStretchBrush = class(TOSWBaseSceneObject);


implementation

end.

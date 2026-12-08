unit XSchemeObject;

{ Classes of the native unit XSchemeObject (RTTI unit name) declared by the class witness routes. }

interface

uses OSWPersistentClasses, Classes;

type
  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TXSchemeTowerList = class(TPersistentObjectList);
  TXSchemeDonjonList = class(TPersistentObjectList);

type
  { Seventeenth route (class-metadata-witness-17): classes without RTTI in the game whose sibling builds of this
  unit (Cossacks 3 / Real Warfare / XIII Century editor.exe) publish all their own fields: names F<Property> and
  types from those published properties, layout evidenced by installed game code; undeclared class types as
  their nearest declarable ancestor (B2, the real class in the field comment). }
  TXSchemeObject = class(TObject)
  private
    FRed: Integer;                               { 04 }
    FGreen: Integer;                             { 08 }
    FBlue: Integer;                              { 0C }
    FBMPPosX: Single;                            { 10 }
    FBMPPosY: Single;                            { 14 }
    FBMPIndexX: Integer;                         { 18 }
    FBMPIndexY: Integer;                         { 1C }
  end;

  { Sixty-third route (class-metadata-witness-63, ANON17): the donjon record. Fields whose only attributable access is a constructor
    store are FUnknown<OFFSET> of the store width (COORDINATOR 2026-12-08); other names descriptive (identifier not
    evidenced; role from code); undeclared class types as their nearest declarable ancestor (B2). declarations.json
    cites the native accesses. }
  TXSchemeDonjon = class(TObject)
  private
    FUnknown4: Integer;                          { 04 only written (zero) by the constructor; role not evidenced }
    FUnknown8: Integer;                          { 08 only written (zero) by the constructor; role not evidenced }
    FUnknownC: Integer;                          { 0C only written (zero) by the constructor; role not evidenced }
    FUnknown10: Integer;                         { 10 only written (zero) by the constructor; role not evidenced }
    FUnknown14: Integer;                         { 14 only written (zero) by the constructor; role not evidenced }
  end;

  { Sixty-third route (class-metadata-witness-63, ANON17): TXSchemeTower named from the published properties of the sibling
    builds' class TypeInfo (Real Warfare / XIII Century editor.exe); other fields FUnknown<OFFSET> (COORDINATOR
    2026-12-08) or descriptive (identifier not evidenced; role from code); B2 types with the real class in the
    comment. declarations.json cites the native accesses. }
  TXSchemeTower = class(TXSchemeObject)
  private
    FCastleBlock: TCollectionItem;               { 20 TXMainWallBlockItem }
    FVariationItem: TCollectionItem;             { 24 TXBlockVariationItem }
    FUnknown28: Integer;                         { 28 only written by the constructor (a dword of the vector constant 0x8FC834); role not evidenced }
    FUnknown2C: Integer;                         { 2C only written by the constructor (a dword of the vector constant 0x8FC834); role not evidenced }
    FUnknown30: Integer;                         { 30 only written by the constructor (a dword of the vector constant 0x8FC834); role not evidenced }
    FMarked: Boolean;                            { 34 }
    FConnectedTowers: TPersistentObjectList;     { 38 }
  end;

implementation

end.

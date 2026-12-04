unit XProperty;

{ Classes of the native unit XProperty (IDR _Unit333; the unit name comes from the classes' own class TypeInfo
  records, which the compiler emitted for the published properties of TXProperties, owner decisions Q-META10-1
  and Q-META11-1) declared by the fourteenth class witness route (class-metadata-witness-14): the base class of
  the game object property blocks and the descendants whose own fields are all published. The published fields
  carry the property names of those TypeInfo records with the F prefix and their PropTypes. TXBaseProperty has
  no RTTI of its own fields: FEnabled and FStatic are named by the XML attributes its slot-0/1 routines read and
  write; FOwner (descriptive name) is the owning TXProperties, declared as TObject (TXProperties is not
  declared here). The classes are $M- (vmtTypeInfo = nil), so the properties themselves and all methods are
  outside this description.
  Fifteenth route (class-metadata-witness-15): TXMaterialProperty and TXActorProperty (unit from their detached class
  TypeInfo, Q-META10-1) and TXMeshChildrenProperty (unit from the TypeInfo records of the IDR segment _Unit333,
  Q-META12-1). Their published fields carry the property names and PropTypes (Q-META11-1); the other fields are
  evidenced by installed code and named descriptively (declarations.json): FMeshMaterials / FChildren are the
  TPersistentObjectList each constructor creates, FUseableMeshes the TBooleanDynArray whose length is the published
  property CountUseableMeshes.
  TXMoveProperty, TXRotateProperty, TXOffsetProperty, TXScaleProperty and TXDirectionUpProperty publish nothing: each
  field is named F<attribute> after the XML attribute its save routine (VMT slot 1) writes from it, and typed by the
  attribute helper it passes the field to (Single, Integer, Boolean, 3- and 4-component vectors; one-byte enumerations
  without TypeInfo as Byte).
  Sixteenth route (class-metadata-witness-16): TXCollisionMaskProperty (published fields typed with the accepted
  XCollisionMask unit's types; the two TStrings lists behind method accessors from installed code) and
  TXFrameAnimationProperty (all fields published; its enumeration PropTypes are declared in their native units). }

interface

uses Classes, Types, OSWVectorTypes, OSWPersistentClasses, OSWVectorFileObjects, XCmd, XCollisionMask,
  XTypes, XAnimation;

type
  TXBaseProperty = class(TObject)
  private
    FOwner: TObject;                           { 04 }
    FEnabled: Boolean;                         { 08 }
    FStatic: Boolean;                          { 09 }
  end;

  TXMainProperty = class(TXBaseProperty)
  private
    FCustomName: String;                       { 0C }
    FRaceName: String;                         { 10 }
    FBaseName: String;                         { 14 }
    FPlayerID: Integer;                        { 18 }
    FPlayerName: String;                       { 1C }
    FPriority: Integer;                        { 20 }
    FPlayableObject: Boolean;                  { 24 }
    FStaticObject: Boolean;                    { 25 }
    FTargetObject: Boolean;                    { 26 }
  end;

  TXDebugProperty = class(TXBaseProperty)
  private
    FDebugShowAxes: Boolean;                   { 0C }
    FDebugShowBoundingBox: Boolean;            { 0D }
  end;

  TXDesignProperty = class(TXBaseProperty)
  private
    FVisibleAtDesignTime: Boolean;             { 0C }
    FDesignPriority: Integer;                  { 10 }
  end;

  TXStringProperty = class(TXBaseProperty)
  private
    FCategorieName: String;                    { 0C }
    FDescription: String;                      { 10 }
    FClassification: TStringList;              { 14 }
    FStringTag: Integer;                       { 18 }
  end;

  TXSoundProperty = class(TXBaseProperty)
  private
    FSoundLibraryName: String;                 { 0C }
    FSoundSourceName: String;                  { 10 }
    FSoundRadius: Single;                      { 14 }
    FSoundVolume: Single;                      { 18 }
  end;

  TXDispersitionProperty = class(TXBaseProperty)
  private
    FRandomDispersition: Boolean;              { 0C }
    FDefaultDispersition: Single;              { 10 }
    FMaxDispersition: Single;                  { 14 }
  end;

  TXDecalProperty = class(TXBaseProperty)
  private
    FRandomDecal: Boolean;                     { 0C }
    FDefaultDecalName: String;                 { 10 }
    FAutoDestroyDecal: Boolean;                { 14 }
    FDecalLibraryNames: TStrings;              { 18 }
  end;

  TXAutoChildrenProperty = class(TXBaseProperty)
  private
    FMeshList: TPersistentObjectList;          { 0C }
    FCustom: Boolean;                          { 10 }
  end;

  TXCmdsProperty = class(TXBaseProperty)
  private
    FCmds: TXCmds;                             { 0C }
  end;

  TXActorProperty = class(TXBaseProperty)
  private
    FLODActorName: String;                     { 0C }
    FRandomMeshName: Boolean;                  { 10 }
    FDefaultMeshName: String;                  { 14 }
    FUseableMeshes: TBooleanDynArray;          { 18 }
    FUseParentTLFToPosition: Boolean;          { 1C }
  end;

  TXMaterialProperty = class(TXBaseProperty)
  private
    FMeshMaterials: TPersistentObjectList;     { 0C }
  end;

  TXMeshChildrenProperty = class(TXBaseProperty)
  private
    FChildren: TPersistentObjectList;          { 0C }
  end;

  TXMoveProperty = class(TXBaseProperty)
  private
    FMoveStep: Single;                       { 0C }
    FMoveStepInterval: Integer;              { 10 }
    FEpsilonDistance: Single;                { 14 }
    FVirtualDirection: TAffineVector;        { 18 }
  end;

  TXRotateProperty = class(TXBaseProperty)
  private
    FTurnStepInterval: Integer;              { 0C }
    FTurnStep: Single;                       { 10 }
    FEpsilonAngle: Single;                   { 14 }
    FVirtualUp: TAffineVector;               { 18 }
  end;

  TXOffsetProperty = class(TXBaseProperty)
  private
    FOffset: TAffineVector;                  { 0C }
    FAutoOffset: Boolean;                    { 18 }
    FOffsetCollideOption: Byte;              { 19 }
    FAutoExt: Boolean;                       { 1A }
    FAutoPlateauTerrain: Boolean;            { 1B }
    FAutoPlateauTerrainRadius: Single;       { 1C }
    FAutoNormalizeTerrain: Boolean;          { 20 }
    FAutoDirectToCenter: Boolean;            { 21 }
  end;

  TXScaleProperty = class(TXBaseProperty)
  private
    FDefaultScale: TAffineVector;            { 0C }
    FRandomScale: Boolean;                   { 18 }
    FMinScaleFactor: Single;                 { 1C }
    FMaxScaleFactor: Single;                 { 20 }
    FDefaultScaleFactor: Single;             { 24 }
  end;

  TXDirectionUpProperty = class(TXBaseProperty)
  private
    FDefaultDirection: TVector;              { 0C }
    FDefaultUp: TVector;                     { 1C }
    FRandomPitchAngle: Boolean;              { 2C }
    FDefaultPitchAngle: Single;              { 30 }
    FDeltaPitchAngle: Single;                { 34 }
    FRandomRollAngle: Boolean;               { 38 }
    FDefaultRollAngle: Single;               { 3C }
    FDeltaRollAngle: Single;                 { 40 }
    FRandomTurnAngle: Boolean;               { 44 }
    FDefaultTurnAngle: Single;               { 48 }
    FDeltaTurnAngle: Single;                 { 4C }
  end;

  TXCollisionMaskProperty = class(TXBaseProperty)
  private
    FPriority: Integer;                          { 0C }
    FNullPriority: Integer;                      { 10 }
    FRotate: Integer;                            { 14 }
    FScaleFactor: Single;                        { 18 }
    FReflect: Boolean;                           { 1C }
    FMask: TXCollisionMask;                      { 20 }
    FTransformMaskOptions: TXCollisionTransformMaskOptions; { 24 }
    FTransformChildrenMaskOptions: TXCollisionTransformMaskOptions; { 25 }
    FLayerOptions: TXCollisionLayerOptions;      { 26 }
    FOptions: TXCollisionOptions;                { 27 }
    FChildrenOptions: TXCollisionOptions;        { 28 }
    FTestTypeOption: TXCollisionTestTypeOption;  { 29 }
    FTestPriorityOption: TXCollisionTestPriorityOption; { 2A }
    FTestClassificationUnitOption: TXCollisionTestUnitOption; { 2B }
    FTestClassificationUnitList: TStrings;       { 2C }
    FTestBaseNameUnitOption: TXCollisionTestUnitOption; { 30 }
    FTestBaseNameUnitList: TStrings;             { 34 }
  end;

  TXFrameAnimationProperty = class(TXBaseProperty)
  private
    FDefaultFrameAnimationName: String;          { 0C }
    FDefaultFrameAnimationMode: TActorAnimationMode; { 10 }
    FFrameAnimationSynchronizeOption: TXFrameAnimationSynchronizeOption; { 11 }
    FFrameAnimationSwitchChildren: Boolean;      { 12 }
    FDefaultFrameAnimationCycles: String;        { 14 }
    FFrameAnimationCyclesLibName: String;        { 18 }
    FRandomOffsetFrameAnimationCycles: TXAnimationControllerSwitchAnimation; { 1C }
    FRandomOffsetFrameAnimation: TXAnimationControllerSwitchAnimation; { 1D }
  end;

implementation

end.

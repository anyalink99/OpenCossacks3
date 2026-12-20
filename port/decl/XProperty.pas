unit XProperty;
{$I oc3.inc}

{ Classes of the native unit XProperty (IDR _Unit333; the unit name comes from the classes' own class TypeInfo
  records, which the compiler emitted for the published properties of TXProperties, owner decisions Q-META10-1
  and Q-META11-1) declared by the fourteenth class witness route (class-metadata-witness-14): the base class of
  the game object property blocks and the descendants whose own fields are all published. The published fields
  carry the property names of those TypeInfo records with the F prefix and their PropTypes. TXBaseProperty has
  no RTTI of its own fields: FEnabled and FStatic are named by the XML attributes its slot-0/1 routines read and
  write; FOwner (descriptive name) is the owning TXProperties (declared as TObject until the seventeenth route
  declared TXProperties). The classes are $M- (vmtTypeInfo = nil), so the properties themselves and all methods are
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
  TXFrameAnimationProperty (all fields published; its enumeration PropTypes are declared in their native units).
  Seventeenth route (class-metadata-witness-17): TXChildProperty and TXMeshMaterialProperty (unit from the TypeInfo
  records of the IDR segment _Unit333, Q-META12-1) publish nothing: as for TXMoveProperty each field is named
  F<attribute> after the XML attribute its save routine writes from it and typed by the attribute helper; the string
  lists are the TStringList objects the constructors create.
  TXSelectionProperty, TXStateMachineProperty and TXPFXProperty: published fields F<Property> with their PropTypes;
  published fields whose class is not declared (TOSWMaterial, TOSWParserStruct, TDSProgram, TXStateMachine) are
  typed as their nearest declarable ancestor (owner decision B2; the real class in the field comment); the four
  state index caches of TXStateMachineProperty are the fields the <Name>StateIndex getters return.
  TXCollisionMeshProperty publishes nothing: its 57 saved fields are named after the XML attributes of its save
  routine (enumeration bytes without TypeInfo as Byte); FCollidedStateCache / FUncollidedStateCache are descriptive
  names of the two values the CollidedStateName / UncollidedStateName setters clear (no build names them, their type
  is not evidenced: Pointer).
  TXProperties: the owner of the property blocks (published fields, Q-META11-1); FStateMachineLibrary is the field
  behind the published StateMachineLibrary property (method accessors), typed TXStateMachineLibrary
  (twenty-first route; before: TObject, B2). }

interface

uses Classes, Types, OSWVectorTypes, OSWPersistentClasses, OSWVectorFileObjects, XCmd, XCollisionMask, XTypes, XAnimation, OSWMisc, OSWTexture, dsBase, XStateMachineLibrary, XStateMachine;

type
  TXProperties = class;

  TXBaseProperty = class(TObject)
  private
    FOwner: TXProperties;                      { 04 }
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

  TXChildProperty = class(TXBaseProperty)
  private
    FBaseName: String;                       { 0C }
    FRaceName: String;                       { 10 }
    FDefaultMeshName: String;                { 14 }
    FRandomMeshName: Boolean;                { 18 }
    FMesh: TStringList;                      { 1C }
    FDefaultMaterialName: String;            { 20 }
    FRandomMaterialName: Boolean;            { 24 }
    FMaterials: TStringList;                 { 28 }
    FOption: Byte;                           { 2C }
    FStartStateName: String;                 { 30 }
    FUseable: Boolean;                       { 34 }
  end;

  TXMeshMaterialProperty = class(TXBaseProperty)
  private
    FDefaultMaterialName: String;            { 0C }
    FRandomMaterialName: Boolean;            { 10 }
    FUseableMaterials: TStringList;          { 14 }
    FUseSeasonMaterial: Boolean;             { 18 }
    FUseableSummerMaterials: TStringList;    { 1C }
    FUseableAutumnMaterials: TStringList;    { 20 }
    FUseableWinterMaterials: TStringList;    { 24 }
    FUseableSpringMaterials: TStringList;    { 28 }
  end;

  TXSelectionProperty = class(TXBaseProperty)
  private
    FSelectionOption: TXSelectionOption;         { 0C }
    FSelectionSize: Single;                      { 10 }
    FSelectionOffsetY: Single;                   { 14 }
    FSelectionAutoScale: Boolean;                { 18 }
    FSelectionTerrainCollide: Boolean;           { 19 }
    FSelectionWidth: Single;                     { 1C }
    FSelectionColor: TOSWColor;                  { 20 }
    FMaterialName: String;                       { 24 }
    FMaterialLibraryName: String;                { 28 }
    FMaterial: TOSWMaterial;                     { 2C }
  end;

  TXStateMachineProperty = class(TXBaseProperty)
  private
    FActive: Boolean;                            { 0C }
    FStateMachine: TXStateMachine;                      { 10 TXStateMachine }
    FInitStateName: String;                      { 14 }
    FDestroyStateName: String;                   { 18 }
    FDesignInitStateName: String;                { 1C }
    FProgressOption: TXStateMachineProgressOption; { 20 }
    FProgressChildOption: TXStateMachineProgressChildrenOption; { 21 }
    FInterval: Integer;                          { 24 }
    FBeforeSaveStateName: String;                { 28 }
    FBeforeSaveStateIndex: Integer;              { 2C }
    FAfterLoadStateName: String;                 { 30 }
    FAfterLoadStateIndex: Integer;               { 34 }
    FInLoadStateName: String;                    { 38 }
    FInLoadStateIndex: Integer;                  { 3C }
    FTagChangedStateName: String;                { 40 }
    FTagChangedStateIndex: Integer;              { 44 }
  end;

  TXPFXProperty = class(TXBaseProperty)
  private
    FLibSourceID: Integer;                       { 0C }
    FLibSourceName: String;                      { 10 }
    FLibManagerName: String;                     { 14 }
    FBehaviourClass: String;                     { 18 }
    FBehaviourStruct: TObject;                   { 1C TOSWParserStruct }
    FEffectClass: String;                        { 20 }
    FEffectStruct: TObject;                      { 24 TOSWParserStruct }
    FBehavioursStored: Boolean;                  { 28 }
    FEffectsStored: Boolean;                     { 29 }
    FEffects: TObject;                           { 2C TOSWParserStruct }
    FBehaviours: TObject;                        { 30 TOSWParserStruct }
    FRunProg: TDSBaseObject;                     { 34 TDSProgram }
    FRunCode: String;                            { 38 }
  end;

  TXCollisionMeshProperty = class(TXBaseProperty)
  private
    FDetection: Boolean;                     { 0C }
    FRayCastIntersect: Boolean;              { 0D }
    FPriority: Integer;                      { 10 }
    FBoundingMode: Byte;                     { 14 }
    FBoundingData: Byte;                     { 15 }
    FBoundingSpace: Byte;                    { 16 }
    FCustomBoundingAABBMin: TAffineVector;   { 18 }
    FCustomBoundingAABBMax: TAffineVector;   { 24 }
    FCustomBoundingSphere: Single;           { 30 }
    FCollidedStateName: String;              { 34 }
    FUncollidedStateName: String;            { 38 }
    FUseCustAABBinSP: Boolean;               { 3C }
    FUseCameraCollision: Boolean;            { 3D }
    FUseNoSPCull: Boolean;                   { 3E }
    FUseCustTransformed: Boolean;            { 3F }
    FUncollideDelta: Single;                 { 40 }
    FRayCastUsingTLF: Boolean;               { 44 }
    FRayCastNotifyState: String;             { 48 }
    FCIEnabled: Boolean;                     { 4C }
    FCIMovable: Boolean;                     { 4D }
    FCIMass: Single;                         { 50 }
    FCIIntersectRadius: Single;              { 54 }
    FCIMaxDistKoef: Single;                  { 58 }
    FCIDeltaStep: Single;                    { 5C }
    FCIRotationSpeed: Single;                { 60 }
    FCIStuckAngle: Single;                   { 64 }
    FCIEpsilonAngle: Single;                 { 68 }
    FCIEpsilonShift: Single;                 { 6C }
    FCIEpsilonMove: Single;                  { 70 }
    FCIDistExtPointEpsilon: Single;          { 74 }
    FCIAvoidPointMaxAngle: Single;           { 78 }
    FCIMaxCollideCounter: Integer;           { 7C }
    FCIMaxProcessObject: Integer;            { 80 }
    FBVRayCastIntersect: Boolean;            { 84 }
    FBVUseTrackNode: Boolean;                { 85 }
    FBVTestEnabled: Boolean;                 { 86 }
    FBVTestShpereRadius: Single;             { 88 }
    FCollidedExecRQFr: Byte;                 { 8C }
    FCollidedExecRQFOVFr: Single;            { 90 }
    FCollidedExecMMNoneFr: Boolean;          { 94 }
    FCollidedExecRQEn: Byte;                 { 95 }
    FCollidedExecRQFOVEn: Single;            { 98 }
    FCollidedExecMMNoneEn: Boolean;          { 9C }
    FCollidedExecRQNl: Byte;                 { 9D }
    FCollidedExecRQFOVNl: Single;            { A0 }
    FCollidedExecMMNoneNl: Boolean;          { A4 }
    FUnCollidedExecRQFr: Byte;               { A5 }
    FUnCollidedExecRQFOVFr: Single;          { A8 }
    FUnCollidedExecRQTestAllFrontFr: Boolean; { AC }
    FUnCollidedExecMMNoneFr: Boolean;        { AD }
    FUnCollidedExecRQEn: Byte;               { AE }
    FUnCollidedExecRQFOVEn: Single;          { B0 }
    FUnCollidedExecMMNoneEn: Boolean;        { B4 }
    FUnCollidedExecRQNl: Byte;               { B5 }
    FUnCollidedExecRQFOVNl: Single;          { B8 }
    FUnCollidedExecMMNoneNl: Boolean;        { BC }
    FExecStateAsFunc: Boolean;               { BD }
    FCollidedStateCache: Pointer;            { C0 }
    FUncollidedStateCache: Pointer;          { C4 }
  end;

  TXProperties = class(TObject)
  private
    FOwner: TXProperties;                        { 04 }
    FMainProperty: TXMainProperty;               { 08 }
    FDebugProperty: TXDebugProperty;             { 0C }
    FDesignProperty: TXDesignProperty;           { 10 }
    FStringProperty: TXStringProperty;           { 14 }
    FCollisionMaskProperty: TXCollisionMaskProperty; { 18 }
    FCollisionMeshProperty: TXCollisionMeshProperty; { 1C }
    FActorProperty: TXActorProperty;             { 20 }
    FMaterialProperty: TXMaterialProperty;       { 24 }
    FStateMachineProperty: TXStateMachineProperty; { 28 }
    FMoveProperty: TXMoveProperty;               { 2C }
    FRotateProperty: TXRotateProperty;           { 30 }
    FSoundProperty: TXSoundProperty;             { 34 }
    FPFXProperty: TXPFXProperty;                 { 38 }
    FFrameAnimationProperty: TXFrameAnimationProperty; { 3C }
    FScaleProperty: TXScaleProperty;             { 40 }
    FDirectionUpProperty: TXDirectionUpProperty; { 44 }
    FDispersitionProperty: TXDispersitionProperty; { 48 }
    FOffsetProperty: TXOffsetProperty;           { 4C }
    FAutoChildrenProperty: TXAutoChildrenProperty; { 50 }
    FSelectionProperty: TXSelectionProperty;     { 54 }
    FDecalProperty: TXDecalProperty;             { 58 }
    FCmdsProperty: TXCmdsProperty;               { 5C }
    FStateMachineLibrary: TXStateMachineLibrary; { 60 }
  end;

implementation

end.

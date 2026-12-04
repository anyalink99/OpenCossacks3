unit XProperty;

{ Classes of the native unit XProperty (IDR _Unit333; the unit name comes from the classes' own class TypeInfo
  records, which the compiler emitted for the published properties of TXProperties, owner decisions Q-META10-1
  and Q-META11-1) declared by the fourteenth class witness route (class-metadata-witness-14): the base class of
  the game object property blocks and the descendants whose own fields are all published. The published fields
  carry the property names of those TypeInfo records with the F prefix and their PropTypes. TXBaseProperty has
  no RTTI of its own fields: FEnabled and FStatic are named by the XML attributes its slot-0/1 routines read and
  write; FOwner (descriptive name) is the owning TXProperties, declared as TObject (TXProperties is not
  declared here). The classes are $M- (vmtTypeInfo = nil), so the properties themselves and all methods are
  outside this description. }

interface

uses Classes, OSWPersistentClasses, XCmd;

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

implementation

end.

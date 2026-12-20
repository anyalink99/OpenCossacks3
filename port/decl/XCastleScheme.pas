unit XCastleScheme;
{$I oc3.inc}

{ Classes of the native unit XCastleScheme (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, OSWPersistentClasses, XPattern;

type
  TXCastleSchemesCollection = class(TCollection);

type
  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TXCastleSchemeList = class(TPersistentObjectList);

  { Eighth route (class-metadata-witness-8): own fields and published properties from the RTTI (PropInfo field
    accessors; property types declared by the class witness routes). Methods are outside this description. }
  TXCastleSchemesItem = class(TCollectionItem)
  private
    FName: String;
    FCastleSchemeList: TXCastleSchemeList;
  published
    property Name: String read FName write FName;
    property CastleSchemeList: TXCastleSchemeList read FCastleSchemeList write FCastleSchemeList;
  end;

type
  { Seventeenth route (class-metadata-witness-17): classes without RTTI in the game whose sibling builds of this
  unit (Cossacks 3 / Real Warfare / XIII Century editor.exe) publish all their own fields: names F<Property> and
  types from those published properties, layout evidenced by installed game code; undeclared class types as
  their nearest declarable ancestor (B2, the real class in the field comment). }
  TXCastleScheme = class(TObject)
  private
    FFileName: String;                           { 04 }
    FPatternName: String;                        { 08 }
    FPattern: TXPattern;                         { 0C }
    FGreen: Integer;                             { 10 }
    FPlateauHeight: Single;                      { 14 }
  end;

implementation

end.

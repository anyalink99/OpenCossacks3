unit XCastleScheme;

{ Classes of the native unit XCastleScheme (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, OSWPersistentClasses;

type
  TXCastleSchemesCollection = class(TCollection);

type
  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TXCastleSchemeList = class(TPersistentObjectList);

implementation

end.

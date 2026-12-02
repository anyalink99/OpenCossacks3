unit XCastleGenerator;

{ Classes of the native unit XCastleGenerator (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, OSWPersistentClasses;

type
  TXCastleColorMapCollection = class(TCollection);
  TXCastleTypeCollection = class(TCollection);
  TXDonjonColorMapCollection = class(TCollection);
  TXPatternListCollection = class(TCollection);
  TXVariationsCollection = class(TCollection);

type
  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TXCastleBlockSetList = class(TPersistentObjectList);
  TXDonjonColorList = class(TPersistentObjectList);

implementation

end.

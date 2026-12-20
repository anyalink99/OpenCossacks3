unit XCastleCollection;
{$I oc3.inc}

{ Classes of the native unit XCastleCollection (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes;

type
  TXBlockVariationCollection = class(TCollection);
  TXCastleCollection = class(TCollection);
  TXWallBlockCollection = class(TCollection);
  TXMainWallBlockCollection = class(TXWallBlockCollection);

implementation

end.

unit XCastleGenerator;

{ Classes of the native unit XCastleGenerator (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, XCastleCollection;

type
  TXCastleColorMapCollection = class(TCollection);
  TXCastleTypeCollection = class(TCollection);
  TXDonjonColorMapCollection = class(TCollection);
  TXPatternListCollection = class(TCollection);
  TXVariationsCollection = class(TCollection);

type
  TXVariationItem = class(TCollectionItem)
  private
    FGreen: Integer;
    FVariationName: String;
    FVariationItem: TXBlockVariationItem;
    FFrequency: Single;
  published
    property Green: Integer read FGreen write FGreen;
    property VariationName: String read FVariationName write FVariationName;
    property VariationItem: TXBlockVariationItem read FVariationItem write FVariationItem;
    property Frequency: Single read FFrequency write FFrequency;
  end;

implementation

end.

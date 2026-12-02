unit XMapCover;

{ Classes of the native unit XMapCover (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, OSWPersistentClasses;

type
  TXAngleTileZonesCollection = class(TCollection);
  TXHeightTileZonesCollection = class(TCollection);
  TXTileCoverCollection = class(TCollection);

type
  TXClimaticZonesCollection = class(TCollection)
  private
    FProject: TObject;
    FCurrentIndex: Integer;
    procedure dep_00731388(Value: Integer);
  published
    property Project: TObject read FProject write FProject;
    property CurrentIndex: Integer read FCurrentIndex write dep_00731388;
  end;

type
  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TXLightPatternList = class(TPersistentObjectList);
  TXPatternCoverList = class(TPersistentObjectList);
  TXPatternLocalZonesList = class(TPersistentObjectList);

implementation

procedure TXClimaticZonesCollection.dep_00731388(Value: Integer); begin end;

end.

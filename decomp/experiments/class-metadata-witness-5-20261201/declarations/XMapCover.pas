unit XMapCover;

{ Classes of the native unit XMapCover (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes;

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

implementation

procedure TXClimaticZonesCollection.dep_00731388(Value: Integer); begin end;

end.

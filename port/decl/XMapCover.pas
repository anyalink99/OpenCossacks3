unit XMapCover;
{$I oc3.inc}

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

type
  { Eighth route (class-metadata-witness-8): persistent object lists whose own fields and published properties
    come from their RTTI (PropInfo field accessors); method accessors are dep_<VA> boundaries of installed
    bodies. Other methods are outside this description. }
  TXClimaticZoneParamsList = class(TPersistentObjectList)
  private
    FProject: TObject;
  published
    property Project: TObject read FProject write FProject;
  end;

  TXTerrainLocalPresetList = class(TPersistentObjectList)
  private
    FCurrentIndex: Integer;
    function dep_00730D90: String;
    procedure dep_00730DC4(const Value: String);
  published
    property CurrentIndex: Integer read FCurrentIndex write FCurrentIndex;
    property CurrentName: String read dep_00730D90 write dep_00730DC4;
  end;

  TXTerrainLocalPreset = class(TPersistentObjectList)
  private
    FName: String;
    FRed: Integer;
    FGreen: Integer;
    FBlue: Integer;
  published
    property Name: String read FName write FName;
    property Red: Integer read FRed write FRed;
    property Green: Integer read FGreen write FGreen;
    property Blue: Integer read FBlue write FBlue;
  end;

type
  { Seventeenth route (class-metadata-witness-17): classes without RTTI in the game whose sibling builds of this
  unit (Cossacks 3 / Real Warfare / XIII Century editor.exe) publish all their own fields: names F<Property> and
  types from those published properties, layout evidenced by installed game code; undeclared class types as
  their nearest declarable ancestor (B2, the real class in the field comment). }
  TXLightPatternItem = class(TObject)
  private
    FID: String;                                 { 04 }
    FFrequency: Single;                          { 08 }
  end;

implementation

procedure TXClimaticZonesCollection.dep_00731388(Value: Integer); begin end;

function TXTerrainLocalPresetList.dep_00730D90: String; begin end;
procedure TXTerrainLocalPresetList.dep_00730DC4(const Value: String); begin end;

end.

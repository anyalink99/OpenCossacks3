library Carrier;

uses
  XMapCover;

procedure Touch(P: Pointer);
begin
  TXTerrainLocalParamsCollection(P).IndexByName['A'];
  TXTerrainLocalPreset(P).TerrainLocalParamsByName['A'];
  TXTerrainLocalPresetList(P).PresetByName['A'];
end;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXTerrainLocalParamsItem;
    1: Result := @TXTerrainLocalParamsItem.LoadFromStruct;
    2: Result := @TXTerrainLocalParamsItem.SaveToStruct;
    3: Result := TXTerrainLocalParamsCollection;
    4: Result := @TXTerrainLocalParamsCollection.Create;
    5: Result := @TXTerrainLocalParamsCollection.AddTerrainParamsItem;
    6: Result := @TXTerrainLocalParamsCollection.IndexOf;
    7: Result := @TXTerrainLocalParamsCollection.LoadFromFile;
    8: Result := @TXTerrainLocalParamsCollection.LoadFromStream;
    9: Result := @TXTerrainLocalParamsCollection.SaveToFile;
    10: Result := @TXTerrainLocalParamsCollection.SaveToStream;
    11: Result := TXTileCoverItem;
    12: Result := @TXTileCoverItem.LoadFromStruct;
    13: Result := @TXTileCoverItem.SaveToStruct;
    14: Result := TXTileCoverCollection;
    15: Result := @TXTileCoverCollection.Create;
    16: Result := @TXTileCoverCollection.AddTileCoverItem;
    17: Result := @TXTileCoverCollection.LoadFromStruct;
    18: Result := @TXTileCoverCollection.SaveToStruct;
    19: Result := TXHeightTileZoneItem;
    20: Result := @TXHeightTileZoneItem.LoadFromStruct;
    21: Result := @TXHeightTileZoneItem.SaveToStruct;
    22: Result := TXHeightTileZonesCollection;
    23: Result := @TXHeightTileZonesCollection.Create;
    24: Result := @TXHeightTileZonesCollection.AddHeightTileZoneItem;
    25: Result := @TXHeightTileZonesCollection.LoadFromStruct;
    26: Result := @TXHeightTileZonesCollection.SaveToStruct;
    27: Result := TXAngleTileZoneItem;
    28: Result := @TXAngleTileZoneItem.LoadFromStruct;
    29: Result := @TXAngleTileZoneItem.SaveToStruct;
    30: Result := TXAngleTileZonesCollection;
    31: Result := @TXAngleTileZonesCollection.Create;
    32: Result := @TXAngleTileZonesCollection.AddAngleTileZoneItem;
    33: Result := @TXAngleTileZonesCollection.LoadFromStruct;
    34: Result := @TXAngleTileZonesCollection.SaveToStruct;
    35: Result := TXPatternLocalZone;
    36: Result := @TXPatternLocalZone.Create;
    37: Result := @TXPatternLocalZone.LoadFromStruct;
    38: Result := @TXPatternLocalZone.SaveToStruct;
    39: Result := TXPatternLocalZonesList;
    40: Result := @TXPatternLocalZonesList.AddPatternLocalZone;
    41: Result := @TXPatternLocalZonesList.PatternLocalZoneByName;
    42: Result := @TXPatternLocalZonesList.LoadFromStruct;
    43: Result := @TXPatternLocalZonesList.SaveToStruct;
    44: Result := TXPatternCover;
    45: Result := @TXPatternCover.Create;
    46: Result := @TXPatternCover.LoadFromStruct;
    47: Result := @TXPatternCover.SaveToStruct;
    48: Result := TXPatternCoverList;
    49: Result := @TXPatternCoverList.AddPatternCover;
    50: Result := @TXPatternCoverList.LoadFromStruct;
    51: Result := @TXPatternCoverList.SaveToStruct;
    52: Result := TXTerrainLocalParams;
    53: Result := @TXTerrainLocalParams.Create;
    54: Result := @TXTerrainLocalParams.LoadFromStruct;
    55: Result := @TXTerrainLocalParams.SaveToStruct;
    56: Result := TXTerrainLocalPreset;
    57: Result := @TXTerrainLocalPreset.AddTerrainLocalParams;
    58: Result := @TXTerrainLocalPreset.LoadFromStruct;
    59: Result := @TXTerrainLocalPreset.SaveToStruct;
    60: Result := TXTerrainLocalPresetList;
    61: Result := @TXTerrainLocalPresetList.AddTerrainLocalPreset;
    62: Result := @TXTerrainLocalPresetList.DeleteTerrainLocalPresetByName;
    63: Result := @TXTerrainLocalPresetList.CurrentPreset;
    64: Result := @TXTerrainLocalPresetList.LoadFromStruct;
    65: Result := @TXTerrainLocalPresetList.SaveToStruct;
    66: Result := TXLightPatternItem;
    67: Result := @TXLightPatternItem.Create;
    68: Result := @TXLightPatternItem.LoadFromStruct;
    69: Result := @TXLightPatternItem.SaveToStruct;
    70: Result := TXLightPatternList;
    71: Result := @TXLightPatternList.AddLightPattern;
    72: Result := @TXLightPatternList.LoadFromStruct;
    73: Result := @TXLightPatternList.SaveToStruct;
    74: Result := TXClimaticZoneItem;
    75: Result := @TXClimaticZoneItem.LoadFromStruct;
    76: Result := @TXClimaticZoneItem.SaveToStruct;
    77: Result := TXClimaticZonesCollection;
    78: Result := @TXClimaticZonesCollection.Create;
    79: Result := @TXClimaticZonesCollection.AddClimaticZoneItem;
    80: Result := @TXClimaticZonesCollection.CurrentClimaticZone;
    81: Result := @TXClimaticZonesCollection.ClimaticZoneByName;
    82: Result := @TXClimaticZonesCollection.ClimaticZoneIndexByName;
    83: Result := @TXClimaticZonesCollection.FindTileIndicesByNames;
    84: Result := @TXClimaticZonesCollection.FindPatternsByNames;
    85: Result := @TXClimaticZonesCollection.FindPatternLocalZonesByNames;
    86: Result := @TXClimaticZonesCollection.Initialize;
    87: Result := @TXClimaticZonesCollection.LoadFromFile;
    88: Result := @TXClimaticZonesCollection.LoadFromStream;
    89: Result := @TXClimaticZonesCollection.SaveToFile;
    90: Result := @TXClimaticZonesCollection.SaveToStream;
    94: Result := @TXClimaticZoneParams.GetPresetByParams;
    95: Result := TXClimaticZoneParamsList;
    96: Result := @TXClimaticZoneParamsList.FindTileIndicesByNames;
    97: Result := @TXClimaticZoneParamsList.Initialize;
    98: Result := @TXClimaticZoneParamsList.GetClimaticZoneIndexByParams;
    99: Result := @Touch;
    100: Result := TypeInfo(TXLightPatternItem);
  end;
end;

exports
  Keep;

begin
end.

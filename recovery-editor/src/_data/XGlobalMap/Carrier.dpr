library Carrier;

uses
  XGlobalMap;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXBaseTileItem;
    1: Result := TXBaseTilesList;
    2: Result := TXAngleTileItem;
    3: Result := TXAngleTilesList;
    4: Result := TXHeightZoneItem;
    5: Result := TXHeightZoneTilesList;
    6: Result := TXTileMapScheme;
    7: Result := TXTileMapSchemesList;
    8: Result := TXRiverColor;
    9: Result := TXRiverColorList;
    10: Result := TXPatternLayer;
    11: Result := TXPatternLayersList;
    12: Result := TXColorPatternsItem;
    13: Result := TXColorPatternsList;
    14: Result := TXTileChallenge;
    15: Result := TXTileChallengeList;
    16: Result := TXBridgeInfo;
    17: Result := TXBridgeInfoList;
    18: Result := TXGlobalMapGenerator;
    19: Result := TypeInfo(TXBaseTilesList);
    20: Result := TypeInfo(TXAngleTilesList);
    21: Result := TypeInfo(TXHeightZoneTilesList);
    22: Result := TypeInfo(TXTileMapSchemesList);
    23: Result := TypeInfo(TXRiverColorList);
    24: Result := TypeInfo(TXPatternLayersList);
    25: Result := TypeInfo(TXColorPatternsList);
    26: Result := TypeInfo(TXTileChallengeList);
    27: Result := TypeInfo(TXBridgeInfoList);
    28: Result := TypeInfo(TXGlobalMapGenerator);
  end;
end;

exports
  Keep;

begin
end.

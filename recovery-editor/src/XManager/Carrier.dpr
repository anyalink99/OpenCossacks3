library Carrier;

uses
  XManager;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXBrushData;
    1: Result := TXEditManager;
    2: Result := TXGameManager;
    3: Result := @TXEditManager.RestoreBrushDataList;
    4: Result := @TXEditManager.GetBrushDataList;
    5: Result := @TXEditManager.AddBrushDataList;
    6: Result := @TXEditManager.DelBrushDataList;
    7: Result := @TXEditManager.NumBrushDataList;
    8: Result := @TXEditManager.SetOnGetAreaNotify;
    9: Result := @TXEditManager.SetTerrainBrush;
    10: Result := @TXEditManager.GetTerrainBrushRound;
    11: Result := @TXEditManager.GetTerrainBrushSize;
    12: Result := @TXEditManager.GetEventCollisionChangeRound;
    13: Result := @TXEditManager.GetEventCollisionChangeSize;
    14: Result := @TXEditManager.GetEventPatternMaskChangeRound;
    15: Result := @TXEditManager.GetEventPatternMaskChangeSize;
    16: Result := @TXEditManager.DestroyPickedGameObjects;
    17: Result := @TXEditManager.SetBrushGameObject;
    18: Result := @TXEditManager.GetBrushGameObject;
    19: Result := TypeInfo(TXEditManager);
    20: Result := TypeInfo(TXGameManager);
  end;
end;

exports
  Keep;

begin
end.

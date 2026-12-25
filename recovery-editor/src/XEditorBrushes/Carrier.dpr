library Carrier;

uses
  XEditorBrushes, XGameObject;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXBrushSceneObject;
    1: Result := TXEditorBrush;
    2: Result := @TXEditorBrush.BuildListEllipse;
    3: Result := @TXEditorBrush.BuildListRectangle;
    4: Result := @TXEditorBrush.BuildListPicked;
    5: Result := @TXEditorBrush.BuildListTrackPoint;
    6: Result := @TXEditorBrush.DrawTerrainBrush;
    7: Result := @TXEditorBrush.DrawManipulator;
    8: Result := @TXEditorBrush.DrawMove;
    9: Result := @TXEditorBrush.DrawAxesSide;
    10: Result := @TXEditorBrush.DrawBoundingBox;
    11: Result := @TXEditorBrush.DrawScale;
    12: Result := @TXEditorBrush.DrawRotate;
    13: Result := TXGameObject;
  end;
end;

exports
  Keep;

begin
end.

library GameTemplateBodies256;
uses
  GB007A4B94_G5,
  GB00755010_G5,
  GB007415B4_G5;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @GB007A4B94_G5.TXScenarioList.GetCurrent;
  Keep[1] := @GB00755010_G5.TXPatternPainter.PaintCell;
  Keep[2] := @GB007415B4_G5.TXGameManager.MouseDown;
end.

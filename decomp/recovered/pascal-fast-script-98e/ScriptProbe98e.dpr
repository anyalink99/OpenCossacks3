library ScriptProbe98e;
uses FowGrid98;
var Grid,Other:TFowGrid98;Fade,OtherFade:TFadeGrid98;Cell:TLosCell98;B:Boolean;F:Single;
procedure Keep;begin F:=Cell.Visibility;Grid.FreeCells;Grid.SetCount(0);Grid.Assign(Other);Grid.UpdateAll;B:=Grid.UpdateStep;Fade.FreeCells;Fade.SetCount(0);end;
exports Keep;
begin end.

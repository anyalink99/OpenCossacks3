library ScriptProbe98t;
uses ObjectSelection98,ScriptMapNative81;
var P:TObjectSelection98;O:TObject;B:Boolean;S:TMapWorldSpatialView;
procedure Keep;begin O:=P.Item(0);B:=P.Contains(O);P.RemoveAll;P.Clear;S:=P.Spatial;P.SelectArea(False,0,0,0,0);end;
exports Keep;
begin end.

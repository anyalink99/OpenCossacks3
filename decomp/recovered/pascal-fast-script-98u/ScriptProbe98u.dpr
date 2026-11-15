library ScriptProbe98u;
uses SelectionQueries98,ScriptMapNative81;
var P:TSelectionQueries98;Q:TSelectionQuad98;Player:TMapPlayerView;
procedure Keep;begin P.SelectBounds(Q,0,Player);P.SelectScreen(0,0,0,0,0,Player);end;
exports Keep;
begin end.

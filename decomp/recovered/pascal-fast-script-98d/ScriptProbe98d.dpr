library ScriptProbe98d;
uses PfxSources98,PfxEffects98;
var Item:TPfxSourceItem98;Collection:TPfxSourceCollection98;Backend:TSourceBackend98;Owner:TObject;Effect:TEffect98;Name,Key:AnsiString;
procedure Keep;begin
Item.SetSource1(Backend);
Item.SetSource4(Backend);
Item.SetSource5(Backend);
Item.SetSource6(Backend);
Item.SetSource7(Backend);
Item.SetSource8(Backend);
Item.SetSource9(Backend);
Item.SetSourceName(Name);Effect:=Item.CreateEffect(Owner,Key);Item:=Collection.ItemAt(0);Effect:=Collection.CreateEffect(Owner,Name,Key);end;
exports Keep;
begin end.

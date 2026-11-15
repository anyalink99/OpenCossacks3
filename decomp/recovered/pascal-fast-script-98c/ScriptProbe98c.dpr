library ScriptProbe98c;
uses PfxEffects98;
var Collection:TPfxEffectsCollection;Owner:TObject;ManagerName,Key:AnsiString;Effect:TEffect98;
procedure Keep;begin Effect:=Collection.CreateEffect(Owner,ManagerName,Key);Collection.DeleteEffect(Owner,ManagerName,Key);end;
exports Keep;
begin end.

library ScriptProbe98b;
uses Classes,PfxExtended98;
var Item:TPfxItemExtra;Collection:TPfxCollectionExtra;P:Pointer;Owner:TResourceOwner98;Event:TNotifyEvent;S:AnsiString;B:Boolean;K:Byte;
procedure Keep;
begin K:=Item.Kind;Item.SetNameValue(S);Item.InvokeType3;Item.SetResource(P);Item.SetCallback(Event);Collection.InvokeReverse;P:=Collection.GetResource;Collection.SetResourceOwner(Owner);Collection.SetCallback(Event);
B:=Collection.HasKind2(S);
B:=Collection.HasKind3(S);
B:=Collection.HasKind4(S);
B:=Collection.HasKind5(S);
B:=Collection.HasKind6(S);
B:=Collection.HasKind7(S);
B:=Collection.HasKind8(S);
B:=Collection.HasKind9(S);
end;
exports Keep;
begin end.

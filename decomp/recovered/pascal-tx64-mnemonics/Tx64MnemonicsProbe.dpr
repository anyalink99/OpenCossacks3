library Tx64MnemonicsProbe;
uses Tx64Mnemonics, DsCodegen, MnemonicLayout;
var LibraryView:TMnemonicLibraryView; Group:TNameGroupView; Name:AnsiString; C:TClass; Size:Integer;
procedure Keep;
begin Group:=LibraryView.FindGroup(Name); Group:=LibraryView.GroupFor(Name);
 C:=TMnemonicLibraryView; C:=TNameGroupView; C:=TMnemonicView;
 Size:=SizeShape+SizePattern+SizeArgument+OffsetOwner+OffsetShape+OffsetLeft+OffsetRight+OffsetLeftWidth+OffsetRightWidth+OffsetName+OffsetOverloads+OffsetGroups; end;
exports Keep;
begin end.

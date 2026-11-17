library Tx64MnemonicLifetimeProbe;
uses Tx64MnemonicLifetime, MnemonicLifetimeLayout;
var Group:TNameGroupFactory; Name:AnsiString; C:TClass; Size:Integer; Cell:PAnsiString;
procedure Keep;
begin Group:=TNameGroupFactory.CreateGroup(Name); C:=TNameGroupFactory; C:=TNativeListFactory;
 Size:=SizeNameStorage+OffsetName+OffsetOverloads; Cell:=TypedNameCell; end;
exports Keep;
begin end.

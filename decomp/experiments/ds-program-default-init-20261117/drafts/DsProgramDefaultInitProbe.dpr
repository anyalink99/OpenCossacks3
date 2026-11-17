library DsProgramDefaultInitProbe;
uses C3DescriptorCore,DsProgramDefaultInit;
var P:TProgramDefault;N:AnsiString;F:TFlags;O:TBase;Meta:TClass;
procedure Keep;
begin P:=TProgramDefault.Create(N,F,O);Meta:=TProgramDefault;end;
exports Keep;
begin end.

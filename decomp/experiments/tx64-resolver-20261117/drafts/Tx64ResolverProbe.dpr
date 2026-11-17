library Tx64ResolverProbe;
uses Tx64Resolver;
var Stream:TInstructionStreamView; Flag:Boolean; C:TClass;
procedure Keep;
begin Flag:=Stream.Resolve; C:=TProgramSymbolView; end;
exports Keep;
begin end.

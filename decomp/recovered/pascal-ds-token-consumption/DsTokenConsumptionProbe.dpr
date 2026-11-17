library DsTokenConsumptionProbe;
uses DsLocations, DsTokenConsumption;
var Tokenizer:DsTokenConsumption.TTokenizerView; B:Byte; F:Boolean; Text:AnsiString; C:TClass;
procedure Keep;
begin
 F:=Tokenizer.MatchKind(B); F:=Tokenizer.MatchText(Text);
 B:=Tokenizer.ConsumeKind; Tokenizer.CreateTokens; C:=DsLocations.TTokenView;
end;
exports Keep;
begin end.

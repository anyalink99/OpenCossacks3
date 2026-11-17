unit DsTokenConsumption;
interface
uses SysUtils, DsLocations;
{$A8}{$R-}{$Q-}
type
 TTokenizerView = class(DsLocations.TTokenizerView)
  function MatchKind(Kind: Byte): Boolean;
  function MatchText(const Text: AnsiString): Boolean;
  function ConsumeKind: Byte;
  procedure CreateTokens;
 end;
implementation
function TTokenizerView.MatchKind(Kind: Byte): Boolean;
begin Result:=Kind=Current.Kind; if Result then Advance; end;
function TTokenizerView.MatchText(const Text: AnsiString): Boolean;
begin Result:=SameText(Current.Text,Text); if Result then Advance; end;
function TTokenizerView.ConsumeKind: Byte;
begin Result:=Current.Kind; Advance; end;
procedure TTokenizerView.CreateTokens;
begin
 Previous:=TTokenView.Create; Current:=TTokenView.Create; Lookahead:=TTokenView.Create;
end;
end.

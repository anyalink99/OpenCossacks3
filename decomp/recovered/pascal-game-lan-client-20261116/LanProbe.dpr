library LanProbe;
uses LanClient;
var Keep: array[0..13] of Pointer;
begin
  Keep[0]:=@LanClient.LanPublicServerGetClientIndexByClientID;
  Keep[1]:=@LanClient.LanPublicServerGetClientIndexByClientNick;
  Keep[2]:=@LanClient.LanPublicServerGetClientGamesPlayedByClientID;
  Keep[3]:=@LanClient.LanPublicServerGetClientGamesWinByClientID;
  Keep[4]:=@LanClient.LanPublicServerGetClientScoreByClientID;
  Keep[5]:=@LanClient.LanPublicServerGetClientPingtimeByClientID;
  Keep[6]:=Pointer(TPublicServerView);
  Keep[7]:=@LanClient.LanPublicServerGetClientCountryByClientID;
  Keep[8]:=@LanClient.LanPublicServerGetClientInfoByClientID;
  Keep[9]:=@LanClient.LanPublicServerGetClientInfoToParserByClientID;
  Keep[10]:=@LanClient.LanPublicServerGetClientLastGamePlayedByClientID;
  Keep[11]:=@LanClient.LanPublicServerGetClientNickByClientID;
  Keep[12]:=@LanClient.LanPublicServerGetSessionInfoToParserByClientID;
  Keep[13]:=@LanClient.LanPublicServerGetClientStatesByClientID;
end.

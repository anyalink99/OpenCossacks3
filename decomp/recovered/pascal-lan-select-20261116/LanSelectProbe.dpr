library LanSelectProbe;
uses LanSelect;
var Keep: array[0..5] of Pointer;
begin
  Keep[0]:=@LanSelect.LanPublicServerSelectChats;
  Keep[1]:=@LanSelect.LanPublicServerSelectClans;
  Keep[2]:=@LanSelect.LanPublicServerSelectMembers;
  Keep[3]:=@LanSelect.LanPublicServerGetClientSocketHost;
  Keep[4]:=@LanSelect.LanPublicServerGetClientSocketPort;
  Keep[5]:=Pointer(TPublicServerView);
end.

library GameTemplateBodiesSteamEventRecords;
uses XDScriptSteamAPP;
var Keep: array[0..17] of Pointer;
begin
  Keep[0] := @XDScriptSteamAPP.OnCallback006;
  Keep[1] := @XDScriptSteamAPP.OnCallback008;
  Keep[2] := @XDScriptSteamAPP.OnCallback022;
  Keep[3] := @XDScriptSteamAPP.OnUserAchievementStored;
  Keep[4] := @XDScriptSteamAPP.OnCallback055;
  Keep[5] := @XDScriptSteamAPP.OnCallback061;
  Keep[6] := @XDScriptSteamAPP.OnCallback068;
  Keep[7] := @XDScriptSteamAPP.OnCallback071;
  Keep[8] := @XDScriptSteamAPP.OnCallback074;
  Keep[9] := @XDScriptSteamAPP.OnCallback076;
  Keep[10] := @XDScriptSteamAPP.OnCallback079;
  Keep[11] := @XDScriptSteamAPP.OnCallback081;
  Keep[12] := @XDScriptSteamAPP.OnCallback088;
  Keep[13] := @XDScriptSteamAPP.OnCallback090;
  Keep[14] := @XDScriptSteamAPP.OnCallback100;
  Keep[15] := @XDScriptSteamAPP.OnCallback129;
  Keep[16] := @XDScriptSteamAPP.OnCallback134;
  Keep[17] := @XDScriptSteamAPP.OnCallback143;
end.

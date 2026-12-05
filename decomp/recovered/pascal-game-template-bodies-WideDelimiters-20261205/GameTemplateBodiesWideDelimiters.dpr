library GameTemplateBodiesWideDelimiters;
uses
  OSWSpaceText, GB00847E88;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @OSWSpaceText.TOSWSpaceText.sub_0053F3DC;
  Keep[1] := @GB00847E88.sub_00847E88;
  Keep[2] := @OSWSpaceText.TFontManager.NotifyClients;
end.

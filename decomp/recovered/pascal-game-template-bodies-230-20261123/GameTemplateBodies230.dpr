library GameTemplateBodies230;
uses
  GB0056DA34_P7,
  GB008CD348_P7,
  GB008CD5F0_P7;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @GB0056DA34_P7.TOSWSMFMOD.sub_00516038;
  Keep[1] := @GB008CD348_P7.TFormDbgCtrl.TrackBarDbgFloatChange;
  Keep[2] := @GB008CD5F0_P7.TFormDbgCtrl.EditgDbgFloatChange;
end.

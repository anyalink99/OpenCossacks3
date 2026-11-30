library GameTemplateBodies300;
uses
  GB008EA4C0_O1,
  GB008DFDA0_OUT3,
  GB005F9DE8_IDX3,
  GB005A282C_OUT2,
  GB005A681C_X2;
var Keep: array[0..5] of Pointer;
begin
  Keep[0] := @GB008EA4C0_O1.TFormConfig.sub_008EA4C0;
  Keep[1] := @GB008DFDA0_OUT3.SWideYes;
  Keep[2] := @GB005F9DE8_IDX3.SendKeys;
  Keep[3] := @GB005A282C_OUT2.KeepUnit;
  Keep[4] := @GB005A681C_X2.TXCursorsCollection.Create;
  Keep[5] := Pointer(GB008EA4C0_O1.TC008DA7E8);
end.

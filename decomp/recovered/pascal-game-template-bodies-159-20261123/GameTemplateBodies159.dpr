library GameTemplateBodies159;
uses
  GB008EB1F0,
  GB008895B8,
  GB006F3370;
var Keep: array[0..10] of Pointer;
begin
  Keep[0] := @GB008EB1F0.TSettings.sub_008EB1F0;
  Keep[1] := @GB008895B8.TS.sub_008895B8;
  Keep[2] := @GB006F3370.sub_006F3370;
  Keep[3] := Pointer(GB008EB1F0.TC004871B4);
  Keep[4] := Pointer(GB008EB1F0.TC0047108C);
  Keep[5] := Pointer(GB008EB1F0.TC008DC13C);
  Keep[6] := Pointer(GB008EB1F0.TC0044171C);
  Keep[7] := Pointer(GB008EB1F0.TC008E581C);
  Keep[8] := Pointer(GB008EB1F0.TC008D99C8);
  Keep[9] := Pointer(GB008EB1F0.TC008DA7E8);
  Keep[10] := Pointer(GB008EB1F0.TC0044D7B4);
end.

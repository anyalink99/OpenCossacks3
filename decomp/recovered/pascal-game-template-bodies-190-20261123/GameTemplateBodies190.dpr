library GameTemplateBodies190;
uses
  GB00537844,
  GB008215C8,
  GB007C3004;
var Keep: array[0..3] of Pointer;
begin
  Keep[0] := @GB00537844.TX.sub_00537844;
  Keep[1] := @GB008215C8.TX.sub_008215C8;
  Keep[2] := @GB007C3004.TXGameObjectsGrid.Normalize;
  Keep[3] := Pointer(GB00537844.TC00517114);
end.

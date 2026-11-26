library GameTemplateBodies110;
uses
  GB0055F5B0,
  GB00740AB8,
  GB007D0CE0,
  GB00829FC0;
var Keep: array[0..8] of Pointer;
begin
  Keep[0] := @GB0055F5B0.TX.sub_0055F5B0;
  Keep[1] := @GB00740AB8.TS.sub_00740AB8;
  Keep[2] := @GB007D0CE0.TS.sub_007D0CE0;
  Keep[3] := @GB00829FC0.sub_00829FC0;
  Keep[4] := Pointer(GB0055F5B0.TC004C86F8);
  Keep[5] := Pointer(GB00740AB8.TC005A2184);
  Keep[6] := Pointer(GB00740AB8.TC007C3160);
  Keep[7] := Pointer(GB00740AB8.TC007AF5E8);
  Keep[8] := Pointer(GB00829FC0.TC00422354);
end.

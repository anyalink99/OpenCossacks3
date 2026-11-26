library GameTemplateBodies95;
uses
  GB00735F44,
  GB0073667C,
  GB0057091C,
  GB00736018,
  GB00736350;
var Keep: array[0..4] of Pointer;
begin
  Keep[0] := @GB00735F44.TX.sub_00735F44;
  Keep[1] := @GB0073667C.TX.sub_0073667C;
  Keep[2] := @GB0057091C.sub_0057091C;
  Keep[3] := @GB00736018.TX.sub_00736018;
  Keep[4] := @GB00736350.TX.sub_00736350;
end.

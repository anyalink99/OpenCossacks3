library GameTemplateBodies207;
uses
  GB006B882C,
  GB00706484;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @GB006B882C.sub_006B882C;
  Keep[1] := @GB00706484.TX.sub_00706484;
  Keep[2] := Pointer(GB00706484.TC004E8D80);
end.

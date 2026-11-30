library GameTemplateBodies323;
uses
  GB008ED038_O4;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @GB008ED038_O4.TFormConfig.LoadProfile;
  Keep[1] := Pointer(GB008ED038_O4.TC00894DBC);
  Keep[2] := Pointer(GB008ED038_O4.TC00894E68);
end.

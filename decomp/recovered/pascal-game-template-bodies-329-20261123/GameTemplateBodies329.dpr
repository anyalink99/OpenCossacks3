library GameTemplateBodies329;
uses
  GB004CAB18_W8A,
  GB004CC298_W8A,
  GB0053F6E0_W8A,
  GB0053F788_W8A;
var Keep: array[0..4] of Pointer;
begin
  Keep[0] := @GB004CAB18_W8A.TC004C6550.Assign;
  Keep[1] := @GB004CC298_W8A.TC004C6550.SetMatrix;
  Keep[2] := @GB0053F6E0_W8A.TOSWSpaceText.BuildList;
  Keep[3] := @GB0053F788_W8A.TOSWSpaceText.BuildList;
  Keep[4] := Pointer(GB004CAB18_W8A.TC004C6550);
end.

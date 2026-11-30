library GameTemplateBodies262;
uses
  GB0047AF38_V2,
  GB004839BC_V2,
  GB00484A18_V2,
  GB004047AC_V1,
  GB0040C6AC_V1,
  GB0040C85C_V1,
  GB0040E95C_V1,
  GB0040C778_G1;
var Keep: array[0..7] of Pointer;
begin
  Keep[0] := @GB0047AF38_V2.GetHintControl;
  Keep[1] := @GB004839BC_V2.TMenuItem.GetParentMenu;
  Keep[2] := @GB00484A18_V2.TMenu.IsShortCut;
  Keep[3] := @GB004047AC_V1.TObject.InheritsFrom;
  Keep[4] := @GB0040C6AC_V1.CvtInt;
  Keep[5] := @GB0040C85C_V1.CvtInt64;
  Keep[6] := @GB0040E95C_V1.TextToFloat;
  Keep[7] := @GB0040C778_G1.CvtInt64W;
end.

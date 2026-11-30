library GameTemplateBodies273;
uses
  GB008CB914_G3,
  GB008CBD1C_G3,
  GB008CC0EC_G3;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @GB008CB914_G3.TFormDWSDebugger.ListBoxWatchesDrawItem;
  Keep[1] := @GB008CBD1C_G3.TFormDWSDebugger.ListBoxStackDrawItem;
  Keep[2] := @GB008CC0EC_G3.TFormDWSDebugger.FormCreate;
end.

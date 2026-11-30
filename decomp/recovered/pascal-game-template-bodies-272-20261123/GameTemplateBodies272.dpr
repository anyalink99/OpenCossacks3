library GameTemplateBodies272;
uses
  GB0084FC68_G4,
  GB008A9310_G6;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @GB0084FC68_G4.TXCliffBlockSet.Create;
  Keep[1] := @GB008A9310_G6.TSynWordWrapPlugin.ReWrapLine;
end.

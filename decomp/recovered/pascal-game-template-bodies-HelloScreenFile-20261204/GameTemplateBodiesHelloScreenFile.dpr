library GameTemplateBodiesHelloScreenFile;
uses
  frmHelloScreen;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @frmHelloScreen.TFormHelloScreen.Create;
end.

library GameTemplateBodies358;
uses
  GB006BCEBC_P2,  { compile-order context: RotateLeft, the native image's last BASM routine before XDMScript }
  GB007059A8_X1,
  GB007059F0_X1;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @GB007059A8_X1.CallArgs;
  Keep[1] := @GB007059F0_X1.CallArgs0;
end.

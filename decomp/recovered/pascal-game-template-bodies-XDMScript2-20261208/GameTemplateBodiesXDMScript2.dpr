library GameTemplateBodiesXDMScript2;
uses
  XDMScript, dsBase, dsTypeArray;
var Keep: array[0..8] of Pointer;
begin
  Keep[0] := @XDMScript.TXDMScript.ParseIndexedName;
  Keep[1] := @XDMScript.TXDMScript.SerialBefore;
  Keep[2] := @XDMScript.TXDMScript.SerialAfter;
  Keep[3] := @XDMScript.TXDMScript.SerialFinal;
  Keep[4] := @XDMScript.TXDMScript.UnserialBefore;
  Keep[5] := @XDMScript.TXDMScript.UnserialAfter;
  Keep[6] := @XDMScript.TXDMScript.UnserialFinal;
  Keep[7] := @XDMScript.TXDMScript.InitializeValue;
  Keep[8] := @XDMScript.TXDMScript.FinalizeValue;
end.

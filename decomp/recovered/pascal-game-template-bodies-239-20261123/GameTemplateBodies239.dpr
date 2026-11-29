library GameTemplateBodies239;
uses
  GB0075F490_P12,
  GB0084FCE4_P12;
var Keep: array[0..10] of Pointer;
begin
  Keep[0] := @GB0075F490_P12.TXPFXItem.SetPFXType;
  Keep[1] := @GB0084FCE4_P12.TXCliffBlockSet.Init;
  Keep[2] := Pointer(GB0075F490_P12.TC0050BB9C);
  Keep[3] := Pointer(GB0075F490_P12.TC00884D4C);
  Keep[4] := Pointer(GB0075F490_P12.TC008816B0);
  Keep[5] := Pointer(GB0075F490_P12.TC0087DDD8);
  Keep[6] := Pointer(GB0075F490_P12.TC00879480);
  Keep[7] := Pointer(GB0075F490_P12.TC00801DBC);
  Keep[8] := Pointer(GB0075F490_P12.TC007FEA4C);
  Keep[9] := Pointer(GB0075F490_P12.TC007F8858);
  Keep[10] := Pointer(GB0075F490_P12.TC007EC8C4);
end.

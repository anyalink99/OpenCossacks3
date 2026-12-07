library GameTemplateBodiesSystemJITEnable;
uses
  GB00404A68_IDX1,
  GB00404B94_TOOLS;
var Keep: array[0..1] of Pointer;
var TlsWitness0, TlsWitness1: array[0..0] of Pointer;
begin
  Keep[0] := @GB00404A68_IDX1._HandleAnyException;
  Keep[1] := @GB00404B94_TOOLS._HandleOnException;
  TlsWitness0[0] := @GB00404A68_IDX1.dep_0090D000;
  TlsWitness1[0] := @GB00404B94_TOOLS.dep_0090D000;
end.

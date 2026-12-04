library GameTemplateBodies354;
uses
  GB00404D7C_W13,
  GB00404DD0_W13;
var Keep: array[0..1] of Pointer;
var TlsWitness0, TlsWitness1: array[0..0] of Pointer;
begin
  Keep[0] := @GB00404D7C_W13._RaiseAgain;
  Keep[1] := @GB00404DD0_W13._DoneExcept;
  TlsWitness0[0] := @GB00404D7C_W13.dep_0090D000;
  TlsWitness1[0] := @GB00404DD0_W13.dep_0090D000;
end.

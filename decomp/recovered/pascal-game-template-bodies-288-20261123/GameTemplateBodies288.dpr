library GameTemplateBodies288;
uses
  GB00402F84_U71,
  GB00402FA4_U71,
  GB00403070_V1,
  GB004030E4_U71;
var Keep: array[0..3] of Pointer;
var TlsWitness0, TlsWitness1, TlsWitness2, TlsWitness3: array[0..0] of Pointer;
begin
  Keep[0] := @GB00402F84_U71.ExceptObject;
  Keep[1] := @GB00402FA4_U71.ExceptAddr;
  Keep[2] := @GB00403070_V1.__IOTest;
  Keep[3] := @GB004030E4_U71.IOResult;
  TlsWitness0[0] := @GB00402F84_U71.RaiseListPtr;
  TlsWitness1[0] := @GB00402FA4_U71.dep_0090D000;
  TlsWitness2[0] := @GB00403070_V1.dep_0090D004;
  TlsWitness3[0] := @GB004030E4_U71.InOutRes;
end.

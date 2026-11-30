library GameTemplateBodies276;
uses
  GB004BFA1C_G4,
  GB004C04C8_R3,
  GB008E503C_R3,
  GB008E5684_R3,
  GCOSWContext_G4;
var Keep: array[0..3] of Pointer;
var TlsWitness0, TlsWitness1, TlsWitness2, TlsWitness3, TlsWitness4, TlsWitness5: array[0..0] of Pointer;
begin
  Keep[0] := @GB004BFA1C_G4.CurrentGLContext;
  Keep[1] := @GB004C04C8_R3.TOSWContext.Deactivate;
  Keep[2] := @GB008E503C_R3.sub_008E503C;
  Keep[3] := @GB008E5684_R3.sub_008E5684;
  TlsWitness0[0] := @GB008E503C_R3.dep_0090D018;
  TlsWitness1[0] := @GB008E503C_R3.dep_0090D01C;
  TlsWitness2[0] := @GB008E5684_R3.dep_0090D020;
  TlsWitness3[0] := @GB008E5684_R3.dep_0090D024;
  TlsWitness4[0] := @GB008E5684_R3.dep_0090D028;
  TlsWitness5[0] := @GCOSWContext_G4.vCurrentGLContext;
end.

library GameTemplateBodies275;
uses
  GB004C0464_G4,
  GCOSWContext_G4;
var Keep: array[0..0] of Pointer;
var TlsWitness0: array[0..0] of Pointer;
begin
  Keep[0] := @GB004C0464_G4.TOSWContext.Activate;
  TlsWitness0[0] := @GCOSWContext_G4.vCurrentGLContext;
end.

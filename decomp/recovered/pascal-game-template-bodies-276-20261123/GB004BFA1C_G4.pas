unit GB004BFA1C_G4;
//SYM CurrentGLContext
//EXTRA GCOSWContext_G4.pas
//BIND SysInit.@GetTls=407D4C
{ _Unit100 (OSW port of GLScene GLContext): CurrentGLContext. }
interface
uses GCOSWContext_G4;
function CurrentGLContext: TObject;
implementation
function CurrentGLContext: TObject;
begin
  Result := vCurrentGLContext;
end;
end.

unit GCTerrainBorderState;
interface
type
  TVector4 = array[0..3] of Single;
  TMipmapProc = procedure(Target: Cardinal); stdcall;
var
  DefaultWhite, MaterialColor: TVector4;
  MipmapSupported: Boolean;
  GenerateMipmap: TMipmapProc;
implementation
end.

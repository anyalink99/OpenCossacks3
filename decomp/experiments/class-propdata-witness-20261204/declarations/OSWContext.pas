unit OSWContext;

{ Enumerations of the native unit OSWContext (EnumUnitName of their TypeInfo, 0x4BF080..0x4BF160), declared by the
  PropData class witness route (class-propdata-witness-20261204) in their native order. Names and values are those
  of the game RTTI; the published properties of the scene viewer and buffer classes reference them. The classes of the
  unit (TOSWContext and its manager) are outside this description (see the OSWWin32Context revision's OSWContext). }

interface

type
  TOSWAntiAliasing = (aaDefault, aaNone, aa2x, aa2xHQ, aa4x, aa4xHQ);
  TVSyncMode = (vsmSync, vsmNoSync);
  TOSWRenderTextureTarget = (rttCubeMap, rtt1D, rtt2D);
  TOSWRenderTextureFormat = (rtfRGB, rtfRGBA);

implementation

end.

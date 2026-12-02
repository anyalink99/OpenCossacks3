unit OSWContext;
{$A4}
{ The OSW fork's TOSWContext (VMT 0x4BF1EC, size 0x44, parent TObject; GLScene's TGLContext under its fork name,
  owner decision B3), declared as the parent of TOSWWin32Context in the source revision of its three attribute
  clear routines. Only the field layout is declared; the methods stay native.
  Field evidence: the native constructor 0x4BFA64 (TList objects at 0x30 and 0x3C, FColorBits 32 at 4, zero at
  0x10/0x14/0x18, the option set at 0x1D, Boolean/enumeration bytes at 0x34..0x38 and 0x40), the installed C3
  declaration of the fork class (pascal-opengl/C3GLContext.pas: 0x04..0x30) and the accepted views of
  TOSWWin32Context's methods (rounds 146 and 235: the pbuffer flags at 0x34..0x38, FSharedContexts at 0x3C,
  FAcceleration at 0x40). FManager holds a TOSWContextManager (VMT 0x4BF89C, parent TObject), which this unit
  does not declare: typed as the nearest declarable ancestor TObject (owner decision B2). }

interface

uses
  Classes;

type
  TOSWRCOption = (rcoDoubleBuffered, rcoStereo);
  TOSWRCOptions = set of TOSWRCOption;
  TOSWContextAcceleration = (chaUnknown, chaHardware, chaSoftware);
  TOSWAntiAliasing = (aaDefault, aaNone, aa2x, aa2xHQ, aa4x, aa4xHQ);
  TOSWPBufferTextureFormat = (ptfRGB, ptfRGBA);
  TOSWPBufferTextureTarget = (pttCubeMap, ptt1D, ptt2D);

  TOSWContext = class(TObject)
  public
    FColorBits, FAlphaBits: Integer;                     { 04, 08 }
    FDepthBits: Integer;                                 { 0C }
    FStencilBits: Integer;                               { 10 }
    FAccumBits: Integer;                                 { 14 }
    FAuxBuffers: Integer;                                { 18 }
    FAntiAliasing: TOSWAntiAliasing;                     { 1C }
    FOptions: TOSWRCOptions;                             { 1D }
    FOnDestroyContext: TNotifyEvent;                     { 20 }
    FManager: TObject;                                   { 28 TOSWContextManager }
    FActivationCount: Integer;                           { 2C }
    FOwnedHandles: TList;                                { 30 }
    FPBufferRenderTexture: Boolean;                      { 34 }
    FPBufferDepthTexture: Boolean;                       { 35 }
    FPBufferMipmap: Boolean;                             { 36 }
    FPBufferTextureFormat: TOSWPBufferTextureFormat;     { 37 }
    FPBufferTextureTarget: TOSWPBufferTextureTarget;     { 38 }
    FSharedContexts: TList;                              { 3C }
    FAcceleration: TOSWContextAcceleration;              { 40 }
  end;

implementation

end.

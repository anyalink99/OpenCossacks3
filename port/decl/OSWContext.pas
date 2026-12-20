unit OSWContext;
{$I oc3.inc}

{ The OSW fork's context handle classes (GLScene GLContext under the fork's names, owner decision B3), declared by the
  fifteenth class witness route (class-metadata-witness-15). Unit OSWContext: the TypeInfo records of the native IDR
  segment _Unit100 (the OSWContext enumerations TOSWRCOption .. TOSWPBufferTextureTarget) name it (Q-META12-1), and
  TOSWContextHandle / TOSWTextureHandle carry it in their own detached class TypeInfo (Q-META10-1). Only the layout
  is described: the methods stay native (installed bodies of their code layers).
  Field evidence (installed code of the unit, declarations.json): TOSWContextHandle.Create 0x4C05A4, AllocateHandle
  0x4C06C0, ContextDestroying 0x4C06A4, DestroyHandle 0x4C0710; TOSWVirtualHandle.DoAllocateHandle 0x4C0808 and
  DoDestroyHandle 0x4C0828 (the two events, 8-aligned under $A8; FTag is layout-only, owner decision V5);
  TOSWOcclusionQueryHandle Begin/EndOcclusionQuery 0x4C08D0 / 0x4C08EC.
  FRenderingContext holds a TOSWContext (declared by the accepted OSWWin32Context revision's own OSWContext.pas, not
  by this group): typed as the nearest declarable ancestor TObject (owner decision B2).
  Seventeenth route (class-metadata-witness-17): the render / frame buffer object handles TOSWRBOHandle and
  TOSWFBOHandle and the enumeration TOSWAntiAliasing (its native TypeInfo names this unit). No build names the
  handles' fields: the names are descriptive, after the roles the installed code shows (the render buffer's
  FWidth / FHeight / FStorageValid after GLScene's TGLRenderbuffer, whose storage routine the fork folded into
  the handle); the evidence is the code of the classes' constructors and DoDestroyHandle overrides and of the
  unit's storage, bind and attach routines (declarations.json). }

interface

uses
  SysUtils, Classes;

type
  { the render texture format (native TypeInfo 0x4BF160, EnumUnitName OSWContext) }
  TOSWRenderTextureFormat = (rtfRGB, rtfRGBA);
  { the render texture target (native TypeInfo 0x4BF114, EnumUnitName OSWContext) }
  TOSWRenderTextureTarget = (rttCubeMap, rtt1D, rtt2D);
  TOSWAntiAliasing = (aaDefault, aaNone, aa2x, aa2xHQ, aa4x, aa4xHQ);
  { the rendering context option (declaration of the accepted OSWWin32Context revision; no native TypeInfo record of its own) }
  TOSWRCOption = (rcoDoubleBuffered, rcoStereo);
  TOSWRCOptions = set of TOSWRCOption;
  { the context acceleration (declaration of the accepted OSWWin32Context revision; no native TypeInfo record of its own) }
  TOSWContextAcceleration = (chaUnknown, chaHardware, chaSoftware);
  { the pbuffer texture format (declaration of the accepted OSWWin32Context revision; no native TypeInfo record of its own) }
  TOSWPBufferTextureFormat = (ptfRGB, ptfRGBA);
  { the pbuffer texture target (declaration of the accepted OSWWin32Context revision; no native TypeInfo record of its own) }
  TOSWPBufferTextureTarget = (pttCubeMap, ptt1D, ptt2D);

  { Thirty-fourth route (class-metadata-witness-34, CORE14): the context TOSWContext with the layout of the
    accepted OSWWin32Context revision (pascal-game-template-bodies-OSWWin32Context-20261202/OSWContext.pas, L1); FOnDestroyContext
    is named and typed by that revision only (no installed routine accesses it). }
  TOSWContext = class(TObject)
  private
    FColorBits: Integer;                         { 04 }
    FAlphaBits: Integer;                         { 08 }
    FDepthBits: Integer;                         { 0C }
    FStencilBits: Integer;                       { 10 }
    FAccumBits: Integer;                         { 14 }
    FAuxBuffers: Integer;                        { 18 }
    FAntiAliasing: TOSWAntiAliasing;             { 1C }
    FOptions: TOSWRCOptions;                     { 1D }
    FOnDestroyContext: TNotifyEvent;             { 20 }
    FManager: TObject;                           { 28 TOSWContextManager }
    FActivationCount: Integer;                   { 2C }
    FOwnedHandles: TList;                        { 30 }
    FPBufferRenderTexture: Boolean;              { 34 }
    FPBufferDepthTexture: Boolean;               { 35 }
    FPBufferMipmap: Boolean;                     { 36 }
    FPBufferTextureFormat: TOSWPBufferTextureFormat; { 37 }
    FPBufferTextureTarget: TOSWPBufferTextureTarget; { 38 }
    FSharedContexts: TList;                      { 3C }
    FAcceleration: TOSWContextAcceleration;      { 40 }
  end;

  TOSWContextHandle = class(TObject)
  private
    FRenderingContext: TOSWContext;          { 04 }
    FHandle: Integer;                        { 08 }
  end;

  TOSWVirtualHandle = class;
  TOSWVirtualHandleEvent = procedure(Sender: TOSWVirtualHandle; var Handle: Integer) of object;

  TOSWVirtualHandle = class(TOSWContextHandle)
  private
    FOnAllocate: TOSWVirtualHandleEvent;     { 10 }
    FOnDestroy: TOSWVirtualHandleEvent;      { 18 }
    FTag: Integer;                           { 20 }
  end;

  TOSWListHandle = class(TOSWContextHandle)
  end;

  TOSWTextureHandle = class(TOSWContextHandle)
  end;

  TOSWOcclusionQueryHandle = class(TOSWContextHandle)
  private
    FActive: Boolean;                        { 0C }
  end;

  TOSWRBOHandle = class(TOSWContextHandle)
  private
    FInternalFormat: Cardinal;               { 0C }
    FWidth: Integer;                         { 10 }
    FHeight: Integer;                        { 14 }
    FStorageValid: Boolean;                  { 18 }
    FAntiAliasing: TOSWAntiAliasing;         { 19 }
  end;

  TOSWFBOHandle = class(TOSWContextHandle)
  private
    FBound: Boolean;                         { 0C }
    FDepthBuffer: TOSWRBOHandle;             { 10 }
    FExternalDepthBuffer: Boolean;           { 14 }
    FDepthOnly: Boolean;                     { 15 }
  end;

  EOSWContext = class(Exception);
  EOSWShader = class(EOSWContext);

implementation

end.

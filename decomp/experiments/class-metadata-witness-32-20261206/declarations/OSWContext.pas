unit OSWContext;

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
  SysUtils;

type
  TOSWAntiAliasing = (aaDefault, aaNone, aa2x, aa2xHQ, aa4x, aa4xHQ);

  TOSWContextHandle = class(TObject)
  private
    FRenderingContext: TObject;              { 04 TOSWContext }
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

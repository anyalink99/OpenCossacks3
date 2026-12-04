unit OSWContext;

{ OSWSpaceText revision companion: the context handles of the OSW fork of GLScene's GLContext (unit name from the
  TypeInfo 0x4BF2A0 of TOSWContextHandle). TOSWContextHandle (VMT 0x4BF278, InstanceSize 0xC) and TOSWVirtualHandle
  (VMT 0x4BF318, InstanceSize 0x24) with the fields of GLScene's TGLContextHandle and TGLVirtualHandle of 2003-12-31
  (the rendering context, the handle; the two handle events, 8-byte aligned at 10/18, and the tag at 20: the accepted
  font routine 0x5406D8, round 165, sets the events and reads the handle). The rendering context's class TOSWContext
  is typed with its nearest declarable ancestor TObject (owner decision B2). DestroyHandle is a placeholder bound to
  the native body 0x4C0710 (owner decision V1); the other methods are outside this description. }

interface

type
  TOSWContextHandle = class(TObject)
  private
    FRenderingContext: TObject;
    FHandle: Integer;
  public
    procedure dep_004C0710;                  { DestroyHandle }
  end;

  TOSWVirtualHandle = class;
  TOSWVirtualHandleEvent = procedure(sender: TOSWVirtualHandle; var handle: Integer) of object;

  TOSWVirtualHandle = class(TOSWContextHandle)
  private
    FOnAllocate, FOnDestroy: TOSWVirtualHandleEvent;
    FTag: Integer;
  end;

implementation

procedure TOSWContextHandle.dep_004C0710; begin end;

end.

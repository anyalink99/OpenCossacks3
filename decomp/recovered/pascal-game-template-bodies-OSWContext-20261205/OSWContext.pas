unit OSWContext;

{ Source revision of TGLContextManager.DestroyingContextBy (0x4C1E34, 176 B, accepted in the pascal-opengl layer as
  C3GLContext.TGLContextManager.DestroyingContextBy, opengl-loader-57) in the real unit OSWContext (the fork of
  GLScene's GLContext; RTTI unit name of the context handle classes 0x4BF2A0 and of the anonymous `.91` 0x4BF830),
  as TOSWContextManager.DestroyingContextBy. The body is the accepted C3GLContext source unchanged except for the
  fork names (owner decision B3).

  Anonymous TypeInfo: Delphi 7 numbers a unit's anonymous types in declaration order, every class declaration takes
  one number before its fields (forward declarations, class-of types, named enumerations, sets and records take
  none). The accepted C3GLContext source declares fifteen classes before the manager (TGLContext,
  TGLScreenControlingContext, TGLContextHandle, TGLVirtualHandle, TGLListHandle, TGLTextureHandle,
  TGLOcclusionQueryHandle, TGLVBOHandle, TGLVBOArrayBufferHandle, TGLVBOElementArrayHandle, TGLSLHandle,
  TGLShaderHandle, TGLVertexShaderHandle, TGLFragmentShaderHandle, TGLProgramHandle), so its compile (pascal-opengl)
  numbers the manager 16 and its notification array `.71` (17). The fork's unit has two more classes with VMTs between
  the program handle and the manager: TOSWRBOHandle (VMT 0x4BF7A0, size 0x1C) and TOSWFBOHandle (VMT 0x4BF80C, size
  0x18), both parents TOSWContextHandle; the native array is `.91` (19), emitted before the manager's VMT (0x4BF89C,
  InitTable `.91` at 0C) exactly as the C3 compile emits `.71` before its manager. The classes with native VMTs keep
  their native names and order (0x4BF1EC TOSWContext .. 0x4BF80C TOSWFBOHandle); the four classes of the C3 source
  that are not linked in the game (no VMT, as in the C3 compile) keep their C3 places under the fork's naming
  (TOSW<name>; the names do not reach the image). All classes except the manager are type stubs here (owner decision
  Q-META6-1 A); their members stay with the accepted C3GLContext source and the native image.

  Layout of TOSWContextManager (VMT 0x4BF89C, size 0x14, parent TObject; C3GLContext's TGLContextManager): FList 04
  (TThreadList), FTerminated 08, FNotifications 0C (`.91`, 16-byte records: obj, then the event at 8),
  FCreatedRCCount 10. Lock (0x4C1C4C) and UnLock (0x4C1C58) are the accepted C3 bodies, bound by name
  (targets.json). }

interface

uses
  Classes, SysUtils;

type
  TOSWContext = class(TObject)
  end;

  TOSWScreenControlingContext = class(TOSWContext)
  end;

  TOSWContextHandle = class(TObject)
  end;

  TOSWVirtualHandle = class(TOSWContextHandle)
  end;

  TOSWListHandle = class(TOSWContextHandle)
  end;

  TOSWTextureHandle = class(TOSWContextHandle)
  end;

  TOSWOcclusionQueryHandle = class(TOSWContextHandle)
  end;

  TOSWVBOHandle = class(TOSWContextHandle)
  end;

  TOSWVBOArrayBufferHandle = class(TOSWVBOHandle)
  end;

  TOSWVBOElementArrayHandle = class(TOSWVBOHandle)
  end;

  TOSWGLSLHandle = class(TOSWContextHandle)
  end;

  TOSWShaderHandle = class(TOSWGLSLHandle)
  end;

  TOSWVertexShaderHandle = class(TOSWShaderHandle)
  end;

  TOSWFragmentShaderHandle = class(TOSWShaderHandle)
  end;

  TOSWProgramHandle = class(TOSWGLSLHandle)
  end;

  TOSWRBOHandle = class(TOSWContextHandle)
  end;

  TOSWFBOHandle = class(TOSWContextHandle)
  end;

  // TOSWContextNotification
  //
  TOSWContextNotification = record
     obj : TObject;
     event : TNotifyEvent;
  end;

  // TOSWContextManager
  //
  {: Stores and manages all the TOSWContext objects.<p> }
  TOSWContextManager = class
     public
        { public Declarations }
        FList : TThreadList;
        FTerminated : Boolean;
        FNotifications : array of TOSWContextNotification;
        FCreatedRCCount : Integer;

     public
        { public Declarations }
        procedure Lock;
        procedure UnLock;

        procedure DestroyingContextBy(aContext : TOSWContext);
  end;

implementation

// Lock
//
procedure TOSWContextManager.Lock;
begin
end;

// UnLock
//
procedure TOSWContextManager.UnLock;
begin
end;

// DestroyingContextBy
//
procedure TOSWContextManager.DestroyingContextBy(aContext : TOSWContext);
var
   cn : TOSWContextNotification;
begin
   Lock;
   try
      Dec(FCreatedRCCount);
      if FCreatedRCCount=0 then begin
         // yes, slow and bulky, but allows for the triggered event to
         // cascade-remove notifications safely
         while Length(FNotifications)>0 do begin
            cn:=FNotifications[High(FNotifications)];
            SetLength(FNotifications, Length(FNotifications)-1);
            cn.event(cn.obj);
         end;
      end;
   finally
      UnLock;
   end;
end;

end.

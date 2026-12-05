# Real unit OSWContext for one accepted body (source revision, no byte credit)

`OSWContext.pas` declares the fork's GLContext unit (RTTI unit name OSWContext) with its classes in native order up
to the context manager and implements one accepted body: TGLContextManager.DestroyingContextBy (0x4C1E34, 176 B, the
pascal-opengl layer of opengl-loader-57) as TOSWContextManager.DestroyingContextBy, its C3GLContext source unchanged
except for the fork names (owner decision B3). Lab check (DCC32 7.0, layer flags): 66 instructions, 0 differences.

Anonymous TypeInfo: one number per class declaration, in declaration order. The accepted C3GLContext source has
fifteen classes before the manager and its compile numbers the notification array `.71` (17). The fork adds two
classes with VMTs between the program handle and the manager, TOSWRBOHandle (VMT 0x4BF7A0) and TOSWFBOHandle
(0x4BF80C), and the native array is `.91` (19), emitted before the manager's VMT 0x4BF89C as in the C3 compile.
The thirteen classes with native VMTs (TOSWContext 0x4BF1EC .. TOSWFBOHandle) keep their native names and order; the
four C3 classes that the game does not link (TGLScreenControlingContext and the three VBO handles; no VMT in the game
or in the C3 compile) keep their C3 places under the fork's naming (question Q-ANONL-2, COORDINATOR). Measured: the
compile emits `.91`, unit OSWContext, element size 16, no element type, as the native record 0x4BF830.

All classes except the manager are type stubs (owner decision Q-META6-1 A); their members stay with the accepted
C3GLContext source (pascal-opengl) and the native image. TOSWContextManager (size 0x14) has its complete field layout
(FList, FTerminated, FNotifications, FCreatedRCCount, as C3GLContext). Boundaries (targets.json): Lock 0x4C1C4C and
UnLock 0x4C1C58 (accepted C3 bodies). The body's SetLength references `.91` (bound by d7-typeinfo-objects-v3); a
compiled-typeinfo-tails batch then owns the record.

Eliminated dependencies: none (the body moves from the C3 unit name to the real one). Remaining: the unit's other
routines stay in pascal-opengl under C3GLContext. Behavior and source-edit tests: pending.

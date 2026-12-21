unit TestGLResources;
{ GL resource audit (display lists, textures, buffers) against the native code.
  - TSkinnedMeshObject renderers 0x4FD314 / 0x4FE168 / 0x501420 / 0x5022EC / 0x5034D8 / 0x504308: the display list
    the shader-skinned mesh is compiled into is a TOSWListHandle (the game loads the class 0x4BF33C before
    0x4C05A4 Create). The port created a TOSWVirtualHandle without an allocator: its name stayed 0, glNewList(0)
    failed (GL_INVALID_VALUE) and the glEndList that follows had no list open (GL_INVALID_OPERATION). }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, OSWContext, OSWVectorFileObjects;

type
  TTestGLResources = class(TTestCase)
  published
    procedure TestSkinListHandleIsDisplayList;
    procedure TestSkinListHandleNoContextNoName;
  end;

implementation

procedure TTestGLResources.TestSkinListHandleIsDisplayList;
var
  H: TObject;
begin
  H := PortNewSkinListHandle;
  try
    AssertTrue('a display list handle', H is TOSWListHandle);
    AssertFalse('not a virtual handle', H is TOSWVirtualHandle);
  finally
    H.Free;
  end;
end;

procedure TTestGLResources.TestSkinListHandleNoContextNoName;
var
  H: TOSWContextHandle;
begin
  { without a current context the allocation is skipped (0x4C06C0) and the destruction (0x4C0710) does nothing }
  H := TOSWContextHandle(PortNewSkinListHandle);
  try
    H.Sub_004C06C0;
    AssertEquals('no name without a context', 0, Integer(H.Handle));
  finally
    H.Free;
  end;
end;

initialization
  RegisterTest(TTestGLResources);
end.

unit SceneBufferClear;

interface

uses GLMisc, GLScene;

type
  { Borrowed view of a live native scene buffer. The native buffer owns
    its context, and the caller makes that context current. }
  TSceneBufferClearView = class(TGLUpdateAbleObject)
  private
    FBeforeContextOptions: array[0..266] of Byte;
    FContextOptions: TContextOptions;
    FAfterContextOptions: array[0..134] of Byte;
  public
    procedure ClearBuffers;
  published
    property ContextOptions: TContextOptions read FContextOptions;
  end;

implementation

uses OpenGL1x;

procedure TSceneBufferClearView.ClearBuffers;
var
   bufferBits : TGLBitfield;
begin
   bufferBits:=GL_DEPTH_BUFFER_BIT;
   if ContextOptions*[roNoColorBuffer, roNoColorBufferClear]=[] then
      bufferBits:=bufferBits or GL_COLOR_BUFFER_BIT;
   if roStencilBuffer in ContextOptions then
      bufferBits:=bufferBits or GL_STENCIL_BUFFER_BIT;
   glClear(BufferBits);
end;

end.
